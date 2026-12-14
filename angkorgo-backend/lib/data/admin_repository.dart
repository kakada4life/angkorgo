import 'package:supabase_flutter/supabase_flutter.dart';

/// Admin dashboard. Every decision goes through a database function that
/// checks you are admin and writes to the admin_actions log.
class AdminRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  // ---------- lists ----------
  static Future<List<Map<String, dynamic>>> hostApplications({String status = 'pending'}) async =>
      await _client.from('host_applications').select().eq('status', status).order('created_at');

  /// Places by status: 'pending' | 'approved' | 'rejected' | 'suspended'
  static Future<List<Map<String, dynamic>>> places({String status = 'pending'}) async =>
      await _client.from('places').select('*, place_photos(*)').eq('status', status).order('created_at');

  static Future<List<Map<String, dynamic>>> users({String? role}) async {
    var q = _client.from('profiles').select();
    if (role != null) q = q.eq('role', role);
    return await q.order('created_at', ascending: false);
  }

  /// Open reports, oldest first. target_type tells you if it's a review or place.
  static Future<List<Map<String, dynamic>>> openReports() async =>
      await _client.from('reports').select().eq('status', 'open').order('created_at');

  static Future<Map<String, dynamic>?> review(int reviewId) async =>
      await _client.from('reviews').select().eq('review_id', reviewId).maybeSingle();

  static Future<List<Map<String, dynamic>>> actionLog() async =>
      await _client.from('admin_actions').select().order('created_at', ascending: false).limit(200);

  // ---------- decisions ----------
  static Future<void> decideHostApplication(int id, {required bool approve, String? reason}) =>
      _client.rpc('admin_decide_host_application',
          params: {'p_id': id, 'p_approve': approve, 'p_reason': reason});

  /// status: 'approved' | 'rejected' | 'suspended' (reason required for the last two)
  static Future<void> setPlaceStatus(int placeId, String status, {String? reason}) =>
      _client.rpc('admin_set_place_status',
          params: {'p_place_id': placeId, 'p_status': status, 'p_reason': reason});

  /// Uphold a review report = the review is deleted.
  static Future<void> decideReport(int reportId, {required bool uphold, String? note}) =>
      _client.rpc('admin_decide_report',
          params: {'p_report_id': reportId, 'p_uphold': uphold, 'p_note': note});

  static Future<void> setSuspended(String userId, bool suspended, {String? reason}) =>
      _client.rpc('admin_set_suspended',
          params: {'p_user_id': userId, 'p_suspended': suspended, 'p_reason': reason});

  /// Reporter track record: {sent, upheld, rejected, open}
  static Future<Map<String, dynamic>> reporterStats(String userId) async {
    final rows = await _client.rpc('admin_reporter_stats', params: {'p_user_id': userId});
    return (rows as List).first as Map<String, dynamic>;
  }
}
