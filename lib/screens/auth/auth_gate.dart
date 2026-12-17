import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../../data/auth_repository.dart';
import '../../data/profile_repository.dart';
import '../../models/profile.dart';
import '../../theme/app_colors.dart';
import '../traveler/app_shell.dart';
import 'auth_screen.dart';
import '../admin/admin_shell.dart';
import '../host/host_shell.dart';

/// Shows the login screen, or the right app for the logged-in user's role:
/// traveler → phone app, host → host dashboard, admin → admin dashboard.
/// The website is only for hosts and admins: a traveler who signs in there
/// is signed out again right away (see [_WebTravelerSignOut].
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: AuthRepository.changes,
      builder: (context, snapshot) {
        // Before the first auth event fires, show a branded splash instead
        // of a blank/white flash.
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _SplashScreen();
        }
        final uid = AuthRepository.currentUserId;
        if (uid == null) return const AuthScreen();
        // Keyed by user, so switching accounts loads the new role.
        return _RoleRouter(key: ValueKey(uid));
      },
    );
  }
}

class _RoleRouter extends StatefulWidget {
  const _RoleRouter({super.key});

  @override
  State<_RoleRouter> createState() => _RoleRouterState();
}

class _RoleRouterState extends State<_RoleRouter> {
  late final Future<Profile> _me = ProfileRepository.me();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Profile>(
      future: _me,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const _SplashScreen();
        }
        // No profile yet (database not set up) → traveler app.
        final role = snap.data?.role ?? 'traveler';
        // Web = admin/host only. Anyone else never gets a page on the web.
        if (kIsWeb && role != 'host' && role != 'admin') {
          return const _WebTravelerSignOut();
        }
        return switch (role) {
          'host' => const HostShell(),
          'admin' => const AdminShell(),
          _ => const AppShell(),
        };
      },
    );
  }
}

/// Web only: signs a traveler out and sends them back to the login screen
/// with a message. Shows the splash while signing out, so no traveler page
/// is ever built on the web.
class _WebTravelerSignOut extends StatefulWidget {
  const _WebTravelerSignOut();

  @override
  State<_WebTravelerSignOut> createState() => _WebTravelerSignOutState();
}

class _WebTravelerSignOutState extends State<_WebTravelerSignOut> {
  @override
  void initState() {
    super.initState();
    _signOut();
  }

  /// Picks the message for the login screen, then signs out.
  Future<void> _signOut() async {
    var message = 'Traveler accounts can only sign in through the mobile app.';
    try {
      final application = await ProfileRepository.myApplication();
      if (application?.status == 'pending') {
        message =
            'Your host application is waiting for admin approval. '
            'You can log in here once it is approved.';
      } else if (application?.status == 'rejected') {
        final reason = application!.rejectReason;
        message =
            'Your host application was not approved'
            '${reason == null || reason.isEmpty ? '.' : ': $reason'}';
      }
    } catch (_) {
      // Could not check the application: show the traveler message.
    }
    AuthScreen.notice = message;
    await ProfileRepository.signOut();
  }

  @override
  Widget build(BuildContext context) => const _SplashScreen();
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.cream,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.temple_hindu, color: AppColors.saffron400, size: 48),
            SizedBox(height: 12),
            Text(
              'AngkorGo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.4),
            ),
          ],
        ),
      ),
    );
  }
}
