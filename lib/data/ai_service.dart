import 'package:supabase_flutter/supabase_flutter.dart';

/// AI search: "describe a place, get a suggestion".
///
/// The app does NOT talk to the AI directly. It calls our Supabase Edge
/// Function `ai-recommend` (angkorgo-backend/supabase/functions/ai-recommend),
/// which reads the approved places from the database and asks Groq which
/// ones fit. The Groq key stays on the server.
class AiService {
  /// Returns (reply text, list of matching place IDs).
  static Future<(String, List<int>)> recommend(String userRequest) async {
    try {
      final res = await Supabase.instance.client.functions.invoke(
        'ai-recommend',
        body: {'request': userRequest},
      );
      final data = res.data as Map<String, dynamic>;
      final reply = data['reply'] as String? ?? "Here's what I found.";
      final ids =
          (data['place_ids'] as List?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          [];
      return (reply, ids);
    } on FunctionException catch (e) {
      // The function sends back a user-friendly {"error": "..."} message.
      final details = e.details;
      final message = details is Map && details['error'] is String
          ? details['error'] as String
          : "Sorry, I couldn't reach the AI right now.";
      throw Exception(message);
    }
  }
}
