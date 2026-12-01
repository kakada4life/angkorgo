import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/admin_models.dart';
import '../models/host_place.dart';
import '../models/profile.dart';
import '../models/review.dart';

/// Admin dashboard. Every decision goes through a database function that
/// checks you are admin and writes to the admin_actions log.
class AdminRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  // ---------- lists ----------

  /// status: 'pending' | 'approved' | 'rejected'
  static Future<List<HostApplication>> hostApplications({
    String status = 'pending',
  }) async {
    final rows = await _client
        .from('host_applications')
        .select()
        .eq('status', status)
        .order('created_at', ascending: status == 'pending');
    return rows.map(HostApplication.fromMap).toList();
  }

  /// Places by status: 'pending' | 'approved' | 'rejected' | 'suspended'.
  /// Includes photos and the host's name.
  static Future<List<HostPlace>> places({String status = 'pending'}) async {
    final rows = await _client
        .from('places')
        .select('*, place_photos(*), profiles(full_name)')
        .eq('status', status)
        .order('created_at', ascending: status == 'pending');
    return rows.map(HostPlace.fromMap).toList();
  }

  static Future<HostPlace?> place(int placeId) async {
    final row = await _client
        .from('places')
        .select('*, place_photos(*), profiles(full_name)')
        .eq('place_id', placeId)
        .maybeSingle();
    return row == null ? null : HostPlace.fromMap(row);
  }

  static Future<List<Profile>> users({String? role}) async {
    var q = _client.from('profiles').select();
    if (role != null) q = q.eq('role', role);
    final rows = await q.order('created_at', ascending: false);
    return rows.map(Profile.fromMap).toList();
  }

  /// Reports, oldest first for open ones (first in, first out).
  static Future<List<AdminReport>> reports({String status = 'open'}) async {
    final rows = await _client
        .from('reports')
        .select()
        .eq('status', status)
        .order('created_at', ascending: status == 'open')
        .limit(200);
    return rows.map(AdminReport.fromMap).toList();
  }

  static Future<Review?> review(int reviewId) async {
    final row = await _client
        .from('reviews')
        .select('*, places(place_name)')
        .eq('review_id', reviewId)
        .maybeSingle();
    return row == null ? null : Review.fromMap(row);
  }

  static Future<List<AdminAction>> actionLog() async {
    final rows = await _client
        .from('admin_actions')
        .select()
        .order('created_at', ascending: false)
        .limit(200);
    return rows.map(AdminAction.fromMap).toList();
  }

  // ---------- decisions ----------

  static Future<void> decideHostApplication(
    int id, {
    required bool approve,
    String? reason,
  }) => _client.rpc(
    'admin_decide_host_application',
    params: {'p_id': id, 'p_approve': approve, 'p_reason': reason},
  );

  /// status: 'approved' | 'rejected' | 'suspended' (reason required for the last two)
  static Future<void> setPlaceStatus(
    int placeId,
    String status, {
    String? reason,
  }) => _client.rpc(
    'admin_set_place_status',
    params: {'p_place_id': placeId, 'p_status': status, 'p_reason': reason},
  );

  /// Uphold a review report = the review is deleted.
  static Future<void> decideReport(
    int reportId, {
    required bool uphold,
    String? note,
  }) => _client.rpc(
    'admin_decide_report',
    params: {'p_report_id': reportId, 'p_uphold': uphold, 'p_note': note},
  );

  static Future<void> setSuspended(
    String userId,
    bool suspended, {
    String? reason,
  }) => _client.rpc(
    'admin_set_suspended',
    params: {'p_user_id': userId, 'p_suspended': suspended, 'p_reason': reason},
  );

  /// Reporter track record: sent, upheld, rejected, open.
  static Future<ReporterStats> reporterStats(String userId) async {
    final rows = await _client.rpc(
      'admin_reporter_stats',
      params: {'p_user_id': userId},
    );
    return ReporterStats.fromMap((rows as List).first as Map<String, dynamic>);
  }
}
