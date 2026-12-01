import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'home_screen.dart';
import 'category_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'my_trip_screen.dart';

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
    switch (i) {
      case 0:
        return const Scaffold(body: HomeScreen());
      case 1:
        return const CategoryScreen(title: 'See', category: 'see');
      case 2:
        return const CategoryScreen(title: 'Eat', category: 'eat');
      case 3:
        return const CategoryScreen(title: 'Do', category: 'do');
      default:
        // Rebuilt each time the tab is tapped so new bookings show up.
        return MyTripScreen(key: ValueKey(_tripRefreshKey));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: List.generate(5, (i) => _bodyFor(i)),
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
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.temple_hindu_outlined),
            label: 'See',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_outlined),
            label: 'Eat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.hiking_outlined),
            label: 'Do',
          ),
          BottomNavigationBarItem(
            icon: _TripIcon(color: Color(0xFFA8998A)),
            activeIcon: _TripIcon(color: AppColors.saffron400),
            label: 'My trip',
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
