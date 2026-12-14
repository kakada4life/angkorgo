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
  final DateTime? finishedAt; // traveler tapped "Finish trip"
  final DateTime createdAt;
  // Filled when fetched together with the place:
  final String? placeName;
  final String? placePhotoUrl;
  final double? latitude;
  final double? longitude;
  final String? hostPhone; // places.contact_phone
  final num? price; // per person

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
    this.finishedAt,
    this.placeName,
    this.placePhotoUrl,
    this.latitude,
    this.longitude,
    this.hostPhone,
    this.price,
  });

  /// The booking date is before today.
  bool get isPast {
    final now = DateTime.now();
    return date.isBefore(DateTime(now.year, now.month, now.day));
  }

  /// The booking date is today.
  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// The traveler marked this trip as finished.
  bool get isFinished => finishedAt != null;

  /// A confirmed trip that is over: the traveler tapped "Finish trip",
  /// or the date has passed. Counts as earned money for the host.
  bool get isCompleted => status == 'accepted' && (isFinished || isPast);

  bool get isPending => status == 'pending';
  bool get canCancel =>
      (status == 'pending' || status == 'accepted') &&
      !date.isBefore(
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
      );

  factory Booking.fromMap(Map<String, dynamic> m) {
    final place = m['places'] as Map<String, dynamic>?;
    return Booking(
      id: m['booking_id'] as int,
      placeId: m['place_id'] as int,
      userId: m['user_id'] as String,
      hostId: m['host_id'] as String?,
      date: DateTime.parse(m['booking_date'] as String),
      people: m['people'] as int,
      message: m['message'] as String?,
      status: m['status'] as String,
      declineReason: m['decline_reason'] as String?,
      finishedAt: m['finished_at'] == null
          ? null
          : DateTime.parse(m['finished_at'] as String),
      createdAt: DateTime.parse(m['created_at'] as String),
      placeName: place?['place_name'] as String?,
      placePhotoUrl: place?['place_photo_url'] as String?,
      latitude: (place?['latitude'] as num?)?.toDouble(),
      longitude: (place?['longitude'] as num?)?.toDouble(),
      hostPhone: place?['contact_phone'] as String?,
      price: place?['price'] as num?,
    );
  }
}
