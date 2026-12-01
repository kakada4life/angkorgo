import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/review.dart';

/// All review data goes through here. Screens never call Supabase directly.
/// The database enforces the rules (1 review per place, 5 per day,
/// 24-hour-old accounts, Verified badge) — show the error message to the user.
class ReviewsRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  /// All reviews for one place, newest first.
  static Future<List<Review>> fetchForPlace(int placeId) async {
    final rows = await _client
        .from('reviews')
        .select()
        .eq('place_id', placeId)
        .order('created_at', ascending: false);
    return rows.map(Review.fromMap).toList();
  }

  /// My review for this place, or null if I haven't written one.
  static Future<Review?> myReview(int placeId) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return null;
    final row = await _client
        .from('reviews')
        .select()
        .eq('place_id', placeId)
        .eq('user_id', uid)
        .maybeSingle();
    return row == null ? null : Review.fromMap(row);
  }

  /// Traveler: write a review.
  static Future<void> add({
    required int placeId,
    required int rating,
    String? comment,
  }) async {
    await _client.from('reviews').insert({
      'place_id': placeId,
      'user_email': _client.auth.currentUser!.email,
      'rating': rating,
      'comment': _clean(comment),
    });
  }

  /// Traveler: edit my review.
  static Future<void> edit(
    int reviewId, {
    required int rating,
    String? comment,
  }) async {
    await _client
        .from('reviews')
        .update({'rating': rating, 'comment': _clean(comment)})
        .eq('review_id', reviewId);
  }

  /// Traveler: delete my review.
  static Future<void> delete(int reviewId) async {
    await _client.from('reviews').delete().eq('review_id', reviewId);
  }

  /// Host: reply to a review on my place (null removes the reply).
  static Future<void> reply(int reviewId, String? text) async {
    await _client
        .from('reviews')
        .update({'host_reply': _clean(text)})
        .eq('review_id', reviewId);
  }

  /// Host: all reviews on all my places, newest first.
  static Future<List<Review>> forMyPlaces() async {
    final uid = _client.auth.currentUser!.id;
    final rows = await _client
        .from('reviews')
        .select('*, places!inner(host_id, place_name)')
        .eq('places.host_id', uid)
        .order('created_at', ascending: false);
    return rows.map(Review.fromMap).toList();
  }

  static String? _clean(String? s) {
    final t = s?.trim() ?? '';
    return t.isEmpty ? null : t;
  }
}
