import 'package:supabase_flutter/supabase_flutter.dart';

/// Report reasons the database accepts. Show these in a dropdown.
const reportReasons = {
  'fake': 'Fake or untrue',
  'offensive': 'Offensive',
  'spam': 'Spam',
  'scam': 'Scam',
  'unsafe': 'Unsafe',
  'wrong_info': 'Wrong information',
  'bad_treatment': 'Bad treatment by host',
  'other': 'Other',
};

/// Report a review or a place to the admin.
/// Limits (enforced by the database): 5 reports a day, one report per review;
/// hosts: max 3 open review reports and an explanation of 20+ characters.
class ReportsRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  static Future<void> reportReview(
    int reviewId,
    String reason,
    String? details,
  ) => _send('review', reviewId, reason, details);

  static Future<void> reportPlace(
    int placeId,
    String reason,
    String? details,
  ) => _send('place', placeId, reason, details);

  static Future<void> _send(
    String type,
    int id,
    String reason,
    String? details,
  ) async {
    await _client.from('reports').insert({
      'target_type': type,
      'target_id': id,
      'reason': reason,
      'details': details?.trim(),
    });
  }

  /// Reports I sent, with their status (open / upheld / rejected).
  static Future<List<Map<String, dynamic>>> mine() async {
    final uid = _client.auth.currentUser!.id;
    return await _client
        .from('reports')
        .select()
        .eq('reporter_id', uid)
        .order('created_at', ascending: false);
  }
}
