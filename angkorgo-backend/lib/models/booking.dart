/// Mirrors the `bookings` table. Date only, no time.
class Booking {
  final int id;
  final int placeId;
  final String userId;
  final String? hostId;
  final DateTime date;
  final int people;
  final String? message;
  final String status; // 'pending' | 'accepted' | 'declined' | 'cancelled'
  final String? declineReason;
  final DateTime createdAt;
  final String? placeName; // filled when fetched with the place

  const Booking({
    required this.id,
    required this.placeId,
    required this.userId,
    required this.date,
    required this.people,
    required this.status,
    required this.createdAt,
    this.hostId,
    this.message,
    this.declineReason,
    this.placeName,
  });

  bool get isPending => status == 'pending';
  bool get canCancel =>
      (status == 'pending' || status == 'accepted') &&
      !date.isBefore(DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day));

  factory Booking.fromMap(Map<String, dynamic> m) => Booking(
        id: m['booking_id'] as int,
        placeId: m['place_id'] as int,
        userId: m['user_id'] as String,
        hostId: m['host_id'] as String?,
        date: DateTime.parse(m['booking_date'] as String),
        people: m['people'] as int,
        message: m['message'] as String?,
        status: m['status'] as String,
        declineReason: m['decline_reason'] as String?,
        createdAt: DateTime.parse(m['created_at'] as String),
        placeName: (m['places'] as Map<String, dynamic>?)?['place_name'] as String?,
      );
}
