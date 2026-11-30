import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/place.dart';

class SavedPlacesRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  static String get _uid => _client.auth.currentUser!.id;

  static Future<bool> isSaved(int placeId) async {
    final row = await _client
        .from('saved_places')
        .select()
        .eq('user_id', _uid)
        .eq('place_id', placeId)
        .maybeSingle();
    return row != null;
  }

  static Future<void> save(int placeId) async {
    await _client.from('saved_places').insert({
      'user_id': _uid,
      'place_id': placeId,
    });
  }

  static Future<void> unsave(int placeId) async {
    await _client
        .from('saved_places')
        .delete()
        .eq('user_id', _uid)
        .eq('place_id', placeId);
  }

  /// Fetches full place details for everything the current user saved,
  /// via a join through the place_id foreign key.
  static Future<List<Place>> fetchSaved() async {
    final rows = await _client
        .from('saved_places')
        .select('place_id, places(*)')
        .eq('user_id', _uid);

    return (rows as List)
        .where((row) => row['places'] != null)
        .map((row) => Place.fromMap(row['places'] as Map<String, dynamic>))
        .toList();
  }
}
