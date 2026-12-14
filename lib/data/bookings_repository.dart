import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/booking.dart';

/// Booking requests. The database checks: place is approved and bookable,
/// date not in the past, people <= max_people, who may change the status.
class BookingsRepository {
  static SupabaseClient get _client => Supabase.instance.client;
  static const _withPlace =
      '*, places(place_name, place_photo_url, latitude, longitude, contact_phone, price)';

  static String _day(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Traveler: send a booking request.
  static Future<void> request({
    required int placeId,
    required DateTime date,
    required int people,
    String? message,
  }) async {
    await _client.from('bookings').insert({
      'place_id': placeId,
      'booking_date': _day(date),
      'people': people,
      'message': message?.trim(),
    });
  }

  /// Traveler: my bookings, newest first.
  static Future<List<Booking>> mine() async {
    final uid = _client.auth.currentUser!.id;
    final rows = await _client
        .from('bookings')
        .select(_withPlace)
        .eq('user_id', uid)
        .order('booking_date', ascending: false);
    return rows.map(Booking.fromMap).toList();
  }

  /// Traveler: cancel a pending or accepted booking.
  static Future<void> cancel(int bookingId) async {
    await _client
        .from('bookings')
        .update({'status': 'cancelled'})
        .eq('booking_id', bookingId);
  }

  /// Traveler: mark a confirmed trip as finished (on or after the trip day).
  /// The database sets the real time and checks the rules.
  static Future<void> finishTrip(int bookingId) async {
    await _client
        .from('bookings')
        .update({'finished_at': DateTime.now().toUtc().toIso8601String()})
        .eq('booking_id', bookingId);
  }

  /// Host: requests for my places. Pass status: 'pending' for the inbox.
  static Future<List<Booking>> forMyPlaces({String? status}) async {
    final uid = _client.auth.currentUser!.id;
    var q = _client.from('bookings').select(_withPlace).eq('host_id', uid);
    if (status != null) q = q.eq('status', status);
    final rows = await q.order('booking_date');
    return rows.map(Booking.fromMap).toList();
  }

  /// Host: accept a pending request.
  static Future<void> accept(int bookingId) async {
    await _client
        .from('bookings')
        .update({'status': 'accepted'})
        .eq('booking_id', bookingId);
  }

  /// Host: decline a pending request (reason is shown to the traveler).
  static Future<void> decline(int bookingId, String? reason) async {
    await _client
        .from('bookings')
        .update({'status': 'declined', 'decline_reason': reason?.trim()})
        .eq('booking_id', bookingId);
  }
}
