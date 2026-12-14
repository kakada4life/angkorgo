/// Mirrors the `places` table in Supabase.
class Place {
  final int id;
  final String name;
  final String? description;
  final String category; // 'see' | 'eat' | 'do'
  final String? mood; // 'city' | 'mountain' | 'sea' | 'countryside'
  final String? photoUrl;
  final double? latitude;
  final double? longitude;
  final num? price; // USD per person; null = host hasn't set one

  const Place({
    required this.id,
    required this.name,
    required this.category,
    this.mood,
    this.description,
    this.photoUrl,
    this.latitude,
    this.longitude,
    this.price,
  });

  factory Place.fromMap(Map<String, dynamic> map) {
    final rawId = map['place_id'];
    if (rawId == null) {
      throw FormatException(
        'Row missing place_id — check that column has Identity enabled in Supabase: $map',
      );
    }
    return Place(
      id: rawId as int,
      name: (map['place_name'] as String?) ?? 'Untitled place',
      category: (map['place_cats'] as String?) ?? '',
      mood: map['place_mood'] as String?,
      description: map['place_desc'] as String?,
      photoUrl: map['place_photo_url'] as String?,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      price: map['price'] as num?,
    );
  }

  /// "see" -> "See" — used as the badge label on place cards.
  String get badgeLabel =>
      category.isEmpty ? '' : category[0].toUpperCase() + category.substring(1);
}
