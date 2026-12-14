// Edge Function: ai-recommend
// The app sends the traveler's question. This function:
//   1. checks the caller is logged in (so strangers can't use up our free AI quota)
//   2. reads the approved places from the database
//   3. asks Groq to pick the places that match the question
//   4. returns { reply, place_ids }
//
// The Groq key lives ONLY here, as a Supabase secret named GROQ_API_KEY.
// It is never in the Flutter app.

import { createClient } from "jsr:@supabase/supabase-js@2";

const GROQ_URL = "https://api.groq.com/openai/v1/chat/completions";
// Change the model without touching code: set a secret named GROQ_MODEL.
const MODEL = Deno.env.get("GROQ_MODEL") ?? "openai/gpt-oss-120b";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...cors, "Content-Type": "application/json" },
  });
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });

  // 1. Only logged-in users.
  const authHeader = req.headers.get("Authorization") ?? "";
  const supabase = createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_ANON_KEY")!,
    { global: { headers: { Authorization: authHeader } } },
  );
  const token = authHeader.replace("Bearer ", "");
  const { data: { user } } = await supabase.auth.getUser(token);
  if (!user) return json({ error: "Please log in to use AI search." }, 401);

  // The question, trimmed and kept short.
  let request = "";
  try {
    request = String((await req.json()).request ?? "").trim().slice(0, 500);
  } catch (_) { /* bad body -> empty request */ }
  if (!request) return json({ error: "Please type what you're looking for." }, 400);

  // 2. Approved places only (RLS also applies, because we use the user's login).
  const { data: rows, error } = await supabase
    .from("places")
    .select("place_id, place_name, place_desc, place_cats, place_mood")
    .eq("status", "approved");
  if (error) return json({ error: "Couldn't load places. Try again." }, 500);

  const places = (rows ?? []).map((p) => ({
    id: p.place_id,
    name: p.place_name,
    description: p.place_desc ?? "",
    category: p.place_cats,
    mood: p.place_mood ?? "",
  }));

  // 3. Ask Groq.
  const key = Deno.env.get("GROQ_API_KEY");
  if (!key) return json({ error: "AI is not set up yet." }, 500);

  const prompt = `You are a friendly Cambodia travel assistant inside an app. A user described
what they're looking for. Below is the ONLY list of real places you're
allowed to recommend. Never invent a place that isn't in this list.

User request: "${request}"

Available places (JSON): ${JSON.stringify(places)}

Reply with ONLY valid JSON, no markdown, in this exact shape:
{"reply": "a short, warm 1-2 sentence response to the user", "place_ids": [matching place id numbers, empty array if none fit]}`;

  const groq = await fetch(GROQ_URL, {
    method: "POST",
    headers: {
      "Authorization": `Bearer ${key}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      model: MODEL,
      messages: [{ role: "user", content: prompt }],
      temperature: 0.3,
    }),
  });

  if (!groq.ok) {
    console.error("Groq error", groq.status, await groq.text());
    const msg = groq.status === 429
      ? "The AI is busy right now. Please try again in a minute."
      : "Sorry, I couldn't reach the AI right now.";
    return json({ error: msg }, 502);
  }

  // 4. Pull the JSON out of the answer, and keep only ids that really exist.
  try {
    const text: string = (await groq.json()).choices[0].message.content;
    const start = text.indexOf("{");
    const end = text.lastIndexOf("}");
    const parsed = JSON.parse(text.slice(start, end + 1));
    const realIds = new Set(places.map((p) => p.id));
    const ids = (parsed.place_ids ?? [])
      .map(Number)
      .filter((id: number) => realIds.has(id));
    return json({ reply: parsed.reply ?? "Here's what I found.", place_ids: ids });
  } catch (e) {
    console.error("Bad AI answer", e);
    return json({ error: "Sorry, the AI gave a confusing answer. Try again." }, 502);
  }
});
