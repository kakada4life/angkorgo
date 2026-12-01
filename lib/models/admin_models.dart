/// Mirrors the `reports` table.
class AdminReport {
  final int id;
  final String reporterId;
  final String targetType; // 'review' | 'place'
  final int targetId;
  final String reason; // key of reportReasons
  final String? details;
  final String status; // 'open' | 'upheld' | 'rejected'
  final String? adminNote;
  final DateTime createdAt;

  const AdminReport({
    required this.id,
    required this.reporterId,
    required this.targetType,
    required this.targetId,
    required this.reason,
    required this.status,
    required this.createdAt,
    this.details,
    this.adminNote,
  });

  bool get isReview => targetType == 'review';

  factory AdminReport.fromMap(Map<String, dynamic> m) => AdminReport(
    id: m['report_id'] as int,
    reporterId: m['reporter_id'] as String,
    targetType: m['target_type'] as String,
    targetId: m['target_id'] as int,
    reason: m['reason'] as String,
    details: m['details'] as String?,
    status: m['status'] as String,
    adminNote: m['admin_note'] as String?,
    createdAt: DateTime.parse(m['created_at'] as String),
  );
}

/// Mirrors the `admin_actions` log table.
class AdminAction {
  final int id;
  final String adminId;
  final String action; // e.g. 'approve_host', 'place_rejected', 'suspend_user'
  final String targetType;
  final String targetId;
  final String? reason;
  final DateTime createdAt;

  const AdminAction({
    required this.id,
    required this.adminId,
    required this.action,
    required this.targetType,
    required this.targetId,
    required this.createdAt,
    this.reason,
  });

  factory AdminAction.fromMap(Map<String, dynamic> m) => AdminAction(
    id: m['id'] as int,
    adminId: m['admin_id'] as String,
    action: m['action'] as String,
    targetType: m['target_type'] as String,
    targetId: '${m['target_id']}',
    reason: m['reason'] as String?,
    createdAt: DateTime.parse(m['created_at'] as String),
  );

  /// "approve_host" → "Approve host"
  String get label {
    final t = action.replaceAll('_', ' ');
    return t[0].toUpperCase() + t.substring(1);
  }
}

/// Reporter track record from admin_reporter_stats.
class ReporterStats {
  final int sent;
  final int upheld;
  final int rejected;
  final int open;
  const ReporterStats(this.sent, this.upheld, this.rejected, this.open);

  factory ReporterStats.fromMap(Map<String, dynamic> m) => ReporterStats(
    (m['sent'] as num).toInt(),
    (m['upheld'] as num).toInt(),
    (m['rejected'] as num).toInt(),
    (m['open'] as num).toInt(),
  );
}
