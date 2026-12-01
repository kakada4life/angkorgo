import 'package:supabase_flutter/supabase_flutter.dart';

/// Log in, sign up and password reset. Screens call this instead of
/// Supabase directly. Errors come back as [AuthException] with a message
/// that is fine to show to the user.
class AuthRepository {
  static GoTrueClient get _auth => Supabase.instance.client.auth;

  static String? get currentEmail => _auth.currentUser?.email;

  static bool get hasSession => _auth.currentSession != null;

  static String? get currentUserId => _auth.currentUser?.id;

  /// Fires on login, logout and token refresh.
  static Stream<AuthState> get changes => _auth.onAuthStateChange;

  static Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithPassword(email: email.trim(), password: password);
  }

  /// New accounts are travelers. The name is saved into the profile by the
  /// database trigger (handle_new_user reads `full_name`).
  static Future<void> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    final name = fullName?.trim() ?? '';
    await _auth.signUp(
      email: email.trim(),
      password: password,
      data: name.isEmpty ? null : {'full_name': name},
    );
  }

  static Future<void> resetPassword(String email) async {
    await _auth.resetPasswordForEmail(email.trim());
  }
}
