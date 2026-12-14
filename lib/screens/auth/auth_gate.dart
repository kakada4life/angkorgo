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
        return switch (role) {
          'host' => const HostShell(),
          'admin' => const AdminShell(),
          _ => const AppShell(),
        };
      },
    );
  }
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
