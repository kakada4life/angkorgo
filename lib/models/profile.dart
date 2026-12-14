/// Mirrors the `profiles` table. One per login account.
class Profile {
  final String userId;
  final String? fullName;
  final String? phone;
  final String? avatarUrl;
  final String role; // 'traveler' | 'host' | 'admin'
  final bool suspended;
  final String? suspendReason; // why an admin suspended them
  final DateTime createdAt;

  const Profile({
    required this.userId,
    required this.role,
    required this.suspended,
    required this.createdAt,
    this.fullName,
    this.phone,
    this.avatarUrl,
    this.suspendReason,
  });

  bool get isAdmin => role == 'admin';
  bool get isHost => role == 'host';
  bool get isTraveler => role == 'traveler';

  factory Profile.fromMap(Map<String, dynamic> m) => Profile(
    userId: m['user_id'] as String,
    fullName: m['full_name'] as String?,
    phone: m['phone'] as String?,
    avatarUrl: m['avatar_url'] as String?,
    role: m['role'] as String,
    suspended: m['suspended'] as bool,
    suspendReason: m['suspend_reason'] as String?,
    createdAt: DateTime.parse(m['created_at'] as String),
  );
}

/// Mirrors the `host_applications` table.
class HostApplication {
  final int id;
  final String userId;
  final String businessName;
  final String phone;
  final String email;
  final String? description;
  final String status; // 'pending' | 'approved' | 'rejected'
  final String? rejectReason;
  final DateTime createdAt;

  const HostApplication({
    required this.id,
    required this.userId,
    required this.businessName,
    required this.phone,
    required this.email,
    required this.status,
    required this.createdAt,
    this.description,
    this.rejectReason,
  });

  factory HostApplication.fromMap(Map<String, dynamic> m) => HostApplication(
    id: m['id'] as int,
    userId: m['user_id'] as String,
    businessName: m['business_name'] as String,
    phone: m['phone'] as String,
    email: m['email'] as String,
    description: m['description'] as String?,
    status: m['status'] as String,
    rejectReason: m['reject_reason'] as String?,
    createdAt: DateTime.parse(m['created_at'] as String),
  );
}
