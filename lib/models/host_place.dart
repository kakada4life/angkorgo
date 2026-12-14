/// One of the host's own listings — a `places` row with the host-only
/// columns (status, price, …) and its `place_photos`.
class HostPlace {
  final int id;
  final String name;
  final String? description;
  final String category; // 'see' | 'eat' | 'do'
  final String? mood; // 'city' | 'mountain' | 'sea' | 'countryside'
  final String? coverUrl; // place_photo_url
  final num? price;
  final String? openingHours;
  final String? contactPhone;
  final String? contactEmail;
  final bool bookable;
  final int maxPeople;
  final double? latitude;
  final double? longitude;
  final String status; // 'pending' | 'approved' | 'rejected' | 'suspended'
  final String? rejectReason;
  final DateTime? createdAt;
  final List<PlacePhoto> photos;
  final String? hostName; // filled for the admin lists

  const HostPlace({
    required this.id,
    required this.name,
    required this.category,
    required this.status,
    required this.bookable,
    required this.maxPeople,
    this.description,
    this.mood,
    this.coverUrl,
    this.price,
    this.openingHours,
    this.contactPhone,
    this.contactEmail,
    this.latitude,
    this.longitude,
    this.rejectReason,
    this.createdAt,
    this.photos = const [],
    this.hostName,
  });

  factory HostPlace.fromMap(Map<String, dynamic> m) {
    final photos =
        ((m['place_photos'] as List?) ?? [])
            .map((p) => PlacePhoto.fromMap(p as Map<String, dynamic>))
            .toList()
          ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return HostPlace(
      id: m['place_id'] as int,
      name: (m['place_name'] as String?) ?? 'Untitled place',
      description: m['place_desc'] as String?,
      category: (m['place_cats'] as String?) ?? '',
      mood: m['place_mood'] as String?,
      coverUrl: m['place_photo_url'] as String?,
      price: m['price'] as num?,
      openingHours: m['opening_hours'] as String?,
      contactPhone: m['contact_phone'] as String?,
      contactEmail: m['contact_email'] as String?,
      bookable: (m['bookable'] as bool?) ?? false,
      maxPeople: (m['max_people'] as int?) ?? 20,
      latitude: (m['latitude'] as num?)?.toDouble(),
      longitude: (m['longitude'] as num?)?.toDouble(),
      status: (m['status'] as String?) ?? 'pending',
      rejectReason: m['reject_reason'] as String?,
      createdAt: m['created_at'] == null
          ? null
          : DateTime.parse(m['created_at'] as String),
      photos: photos,
      hostName:
          (m['profiles'] as Map<String, dynamic>?)?['full_name'] as String?,
    );
  }

  /// Cover photo, or the first uploaded photo.
  String? get imageUrl => (coverUrl?.isNotEmpty ?? false)
      ? coverUrl
      : (photos.isEmpty ? null : photos.first.url);

  bool get isLive => status == 'approved';
}

/// Mirrors the `place_photos` table.
class PlacePhoto {
  final int id;
  final String url;
  final int sortOrder;

  const PlacePhoto({required this.id, required this.url, this.sortOrder = 0});

  factory PlacePhoto.fromMap(Map<String, dynamic> m) => PlacePhoto(
    id: m['id'] as int,
    url: m['url'] as String,
    sortOrder: (m['sort_order'] as int?) ?? 0,
  );
}
