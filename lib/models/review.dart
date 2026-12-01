/// Mirrors the `reviews` table in Supabase.
class Review {
  final int id;
  final int placeId;
  final String userId;
  final String? userEmail;
  final String? reviewerName;
  final int rating; // 1 to 5
  final String? comment;
  final bool verified; // true = reviewer had an accepted booking here
  final String? hostReply;
  final DateTime? hostReplyAt;
  final DateTime createdAt;
  final String? placeName; // filled for the host's review list

  const Review({
    required this.id,
    required this.placeId,
    required this.userId,
    required this.rating,
    required this.createdAt,
    this.userEmail,
    this.reviewerName,
    this.comment,
    this.verified = false,
    this.hostReply,
    this.hostReplyAt,
    this.placeName,
  });

  factory Review.fromMap(Map<String, dynamic> map) {
    return Review(
      id: map['review_id'] as int,
      placeId: map['place_id'] as int,
      userId: map['user_id'] as String,
      userEmail: map['user_email'] as String?,
      reviewerName: map['reviewer_name'] as String?,
      rating: map['rating'] as int,
      comment: map['comment'] as String?,
      verified: (map['verified'] as bool?) ?? false,
      hostReply: map['host_reply'] as String?,
      hostReplyAt: map['host_reply_at'] == null
          ? null
          : DateTime.parse(map['host_reply_at'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      placeName:
          (map['places'] as Map<String, dynamic>?)?['place_name'] as String?,
    );
  }

  /// Name shown on the review card.
  String get displayName {
    if (reviewerName != null && reviewerName!.isNotEmpty) return reviewerName!;
    final email = userEmail;
    if (email == null || !email.contains('@')) return 'Traveler';
    return email.split('@').first;
  }
}
