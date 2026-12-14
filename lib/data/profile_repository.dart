import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';

/// The logged-in user's profile, role and host application.
class ProfileRepository {
  static SupabaseClient get _client => Supabase.instance.client;

  /// My profile. Use `role` after login to open the right app:
  /// traveler -> phone app, host -> host dashboard, admin -> admin dashboard.
  static Future<Profile> me() async {
    final uid = _client.auth.currentUser!.id;
    final row = await _client
        .from('profiles')
        .select()
        .eq('user_id', uid)
        .single();
    return Profile.fromMap(row);
  }

  /// Change my name / phone / avatar (role cannot be changed here).
  static Future<void> update({
    String? fullName,
    String? phone,
    String? avatarUrl,
  }) async {
    final uid = _client.auth.currentUser!.id;
    await _client
        .from('profiles')
        .update({
          if (fullName != null) 'full_name': fullName.trim(),
          if (phone != null) 'phone': phone.trim(),
          if (avatarUrl != null) 'avatar_url': avatarUrl,
        })
        .eq('user_id', uid);
  }

  static Future<void> changePassword(String newPassword) async {
    await _client.auth.updateUser(UserAttributes(password: newPassword));
  }

  static Future<void> signOut() => _client.auth.signOut();

  /// Permanently delete my account. A logged-in user cannot delete their own
  /// login from the app, so this calls the Supabase Edge Function
  /// `delete-account` (backend team: create it with the service role key).
  static Future<void> deleteAccount() async {
    await _client.functions.invoke('delete-account');
    await _client.auth.signOut();
  }

  /// Traveler: ask to become a host. Only one pending application at a time.
  static Future<void> applyAsHost({
    required String businessName,
    required String phone,
    required String email,
    String? description,
  }) async {
    await _client.from('host_applications').insert({
      'business_name': businessName.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'description': description?.trim(),
    });
  }

  /// My latest host application, or null if I never applied.
  static Future<HostApplication?> myApplication() async {
    final uid = _client.auth.currentUser!.id;
    final row = await _client
        .from('host_applications')
        .select()
        .eq('user_id', uid)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    return row == null ? null : HostApplication.fromMap(row);
  }
}
