import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/place.dart';

/// Talks to Gemini for the "describe a place, get a suggestion" AI agent.
/// Given the user's free-text request plus the real places already in
/// Supabase, asks Gemini to pick which ones actually fit — so recommendations
/// are always real places from your database, never hallucinated ones.
class AiService {
  // Replace with your own key from aistudio.google.com — free tier, no card.
  static const String _apiKey =
      'AQ.Ab8RN6K_gXtm6Lo-uatd1PQtIKPPBWkjoFFtbbliwWBIvT4IZg';

  static const String _endpoint =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-3.6-flash:generateContent';

  /// Returns (reply text, list of matching place IDs).
  static Future<(String, List<int>)> recommend(
    String userRequest,
    List<Place> places,
  ) async {
    final placesJson = places
        .map(
          (p) => {
            'id': p.id,
            'name': p.name,
            'description': p.description ?? '',
            'category': p.category,
            'mood': p.mood ?? '',
          },
        )
        .toList();

    final prompt =
        '''
You are a friendly Cambodia travel assistant inside an app. A user described
what they're looking for. Below is the ONLY list of real places you're
allowed to recommend — never invent a place that isn't in this list.

User request: "$userRequest"

Available places (JSON): ${jsonEncode(placesJson)}

Reply with ONLY valid JSON, no markdown, no code fences, in this exact shape:
{"reply": "a short, warm 1-2 sentence response to the user", "place_ids": [list of matching place id numbers, empty array if none fit]}
''';

    final response = await http.post(
      Uri.parse('$_endpoint?key=$_apiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt},
            ],
          },
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Gemini error (${response.statusCode}): ${response.body}',
      );
    }

    final data = jsonDecode(response.body);
    final rawText =
        data['candidates'][0]['content']['parts'][0]['text'] as String;

    // Gemini sometimes wraps JSON in ```json fences despite instructions —
    // strip those defensively before parsing.
    final cleaned = rawText
        .replaceAll('```json', '')
        .replaceAll('```', '')
        .trim();
    final parsed = jsonDecode(cleaned);

    final reply = parsed['reply'] as String? ?? "Here's what I found.";
    final ids =
        (parsed['place_ids'] as List?)?.map((e) => e as int).toList() ?? [];

    return (reply, ids);
  }
}
