import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import 'home_screen.dart';
import 'category_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'my_trip_screen.dart';
import 'settings_screen.dart';

/// The single Scaffold that owns the bottom nav bar. Every tab's content
/// is just a body Widget (no Scaffold of its own) so the nav bar stays
/// fixed while the content underneath swaps.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  int _tripRefreshKey = 0;

  // Home is the only one wrapped specially since it already has its own
  // background/padding logic; the category screens are full Scaffolds
  // themselves for simplicity, swapped in directly.
  Widget _bodyFor(int i) {
    final l = AppLocalizations.of(context);
    switch (i) {
      case 0:
        return const Scaffold(body: HomeScreen());
      case 1:
        return CategoryScreen(title: l.navSee, category: 'see');
      case 2:
        return CategoryScreen(title: l.navEat, category: 'eat');
      case 3:
        return CategoryScreen(title: l.navDo, category: 'do');
      case 4:
        // Rebuilt each time the tab is tapped so new bookings show up.
        return MyTripScreen(key: ValueKey(_tripRefreshKey));
      default:
        // Settings tab (far right) — no back arrow inside a tab.
        return const SettingsScreen(showBack: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: List.generate(6, (i) => _bodyFor(i)),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) {
          if (i == 4) _tripRefreshKey++;
          setState(() => _index = i);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.saffron400,
        unselectedItemColor: const Color(0xFFA8998A),
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            label: l.navHome,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.temple_hindu_outlined),
            label: l.navSee,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.restaurant_outlined),
            label: l.navEat,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.hiking_outlined),
            label: l.navDo,
          ),
          BottomNavigationBarItem(
            icon: const _TripIcon(color: Color(0xFFA8998A)),
            activeIcon: const _TripIcon(color: AppColors.saffron400),
            label: l.navMyTrip,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings_outlined),
            activeIcon: const Icon(Icons.settings),
            label: l.settings,
          ),
        ],
      ),
    );
  }
}

/// The "My trip" icon from Figma (two pins joined by a route).
class _TripIcon extends StatelessWidget {
  final Color color;
  const _TripIcon({required this.color});

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/icons/trip.svg',
    width: 20,
    height: 20,
    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
  );
}
