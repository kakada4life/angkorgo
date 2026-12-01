import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/place.dart';

/// One place in My Trip.
class TripItem {
  final int id;
  final Place place;
  final DateTime? visitDate;
  final String? note;

  const TripItem({required this.id, required this.place, this.visitDate, this.note});

  factory TripItem.fromMap(Map<String, dynamic> m) => TripItem(
        id: m['id'] as int,
        place: Place.fromMap(m['places'] as Map<String, dynamic>),
        visitDate: m['visit_date'] == null ? null : DateTime.parse(m['visit_date'] as String),
        note: m['note'] as String?,
      );
}

/// My Trip: a private list of places the traveler plans to visit.
class TripRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  static Future<List<TripItem>> fetch() async {
    final uid = _client.auth.currentUser!.id;
    final rows = await _client
        .from('trip_items')
        .select('*, places(*)')
        .eq('user_id', uid)
        .order('visit_date', nullsFirst: false);
    return rows.map(TripItem.fromMap).toList();
  }

  static Future<void> add(int placeId, {DateTime? visitDate, String? note}) async {
    await _client.from('trip_items').insert({
      'place_id': placeId,
      'visit_date': visitDate?.toIso8601String().substring(0, 10),
      'note': note,
    });
  }

  static Future<void> remove(int itemId) async {
    await _client.from('trip_items').delete().eq('id', itemId);
  }
}
