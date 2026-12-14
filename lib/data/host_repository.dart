import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/host_place.dart';

/// Host dashboard: my listings, photos, earnings.
/// New or edited places go to status 'pending' until an admin approves them.
class HostRepository {
  static SupabaseClient get _client => Supabase.instance.client;
  static String get _uid => _client.auth.currentUser!.id;

  /// All my places (any status), newest first, with their photos.
  static Future<List<HostPlace>> myPlaces() async {
    final rows = await _client
        .from('places')
        .select('*, place_photos(*)')
        .eq('host_id', _uid)
        .order('created_at', ascending: false);
    return rows.map(HostPlace.fromMap).toList();
  }

  /// Create a listing. `fields` uses the database column names, e.g.
  /// {'place_name': 'Boat trip', 'place_cats': 'do', 'place_mood': 'sea',
  ///  'place_desc': '...', 'price': 15, 'latitude': 10.6, 'longitude': 104.1,
  ///  'opening_hours': '8:00-17:00', 'contact_phone': '012...', 'bookable': true,
  ///  'max_people': 10}
  static Future<HostPlace> addPlace(Map<String, dynamic> fields) async {
    final row = await _client.from('places').insert(fields).select().single();
    return HostPlace.fromMap(row);
  }

  static Future<void> updatePlace(
    int placeId,
    Map<String, dynamic> fields,
  ) async {
    await _client.from('places').update(fields).eq('place_id', placeId);
  }

  static Future<void> deletePlace(int placeId) async {
    await _client.from('places').delete().eq('place_id', placeId);
  }

  /// Upload one photo (max 5 MB, jpg/png/webp) and attach it to a place.
  /// Get `bytes` from image_picker / file_picker (works on Flutter web).
  static Future<String> uploadPhoto(
    int placeId,
    Uint8List bytes,
    String fileName,
  ) async {
    final ext = fileName.split('.').last.toLowerCase();
    final type = ext == 'png'
        ? 'image/png'
        : ext == 'webp'
        ? 'image/webp'
        : 'image/jpeg';
    final path = '$_uid/$placeId/${DateTime.now().millisecondsSinceEpoch}.$ext';
    await _client.storage
        .from('place-photos')
        .uploadBinary(path, bytes, fileOptions: FileOptions(contentType: type));
    final url = _client.storage.from('place-photos').getPublicUrl(path);
    await _client.from('place_photos').insert({
      'place_id': placeId,
      'url': url,
    });
    return url;
  }

  static Future<void> deletePhoto(int photoId) async {
    await _client.from('place_photos').delete().eq('id', photoId);
  }

  /// Earnings (display only, no payments in v1):
  /// sum of price x people over accepted bookings.
  static Future<double> estimatedEarnings() async {
    final rows = await _client
        .from('bookings')
        .select('people, places(price)')
        .eq('host_id', _uid)
        .eq('status', 'accepted');
    double total = 0;
    for (final r in rows) {
      final price = ((r['places'] as Map?)?['price'] as num?) ?? 0;
      total += price * (r['people'] as int);
    }
    return total;
  }
}
