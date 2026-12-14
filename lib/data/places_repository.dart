import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/place.dart';

/// Every screen goes through here to get place data — nothing else in the
/// app should call Supabase directly. Keeps the database swap-able later
/// without touching UI code.
class PlacesRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  static Future<List<Place>> fetchAll() async {
    final rows = await _client.from('places').select();
    return (rows as List)
        .map((row) => Place.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  /// One place by id (null if it's hidden or gone).
  static Future<Place?> fetchById(int id) async {
    final row = await _client
        .from('places')
        .select()
        .eq('place_id', id)
        .maybeSingle();
    return row == null ? null : Place.fromMap(row);
  }

  /// category should be 'see', 'eat', or 'do' — matching the values you
  /// type into the `place_cats` column when adding rows in Supabase.
  static Future<List<Place>> fetchByCategory(String category) async {
    final rows = await _client
        .from('places')
        .select()
        .eq('place_cats', category);
    return (rows as List)
        .map((row) => Place.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  /// mood should be 'city', 'mountain', 'sea', or 'countryside' — matching
  /// the values in the place_mood column in Supabase.
  static Future<List<Place>> fetchByMood(String mood) async {
    final rows = await _client.from('places').select().eq('place_mood', mood);
    return (rows as List)
        .map((row) => Place.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  /// Case-insensitive partial match on the place name, e.g. searching
  /// "wat" finds "Angkor Wat" and "Wat Phnom" both.
  static Future<List<Place>> search(String query) async {
    final rows = await _client
        .from('places')
        .select()
        .ilike('place_name', '%$query%');
    return (rows as List)
        .map((row) => Place.fromMap(row as Map<String, dynamic>))
        .toList();
  }
}
