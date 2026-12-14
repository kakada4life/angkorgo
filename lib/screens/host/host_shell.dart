import 'package:flutter/material.dart';
import '../../data/bookings_repository.dart';
import '../../data/profile_repository.dart';
import '../../models/host_place.dart';
import '../../widgets/host/dash_shell.dart';
import 'host_bookings_page.dart';
import 'host_earnings_page.dart';
import 'host_home_page.dart';
import 'host_listing_form_page.dart';
import 'host_listings_page.dart';
import 'host_reviews_page.dart';
import 'host_settings_page.dart';

/// The pages of the host dashboard (Figma: home-host, My List, new list,
/// Review, payout, Setting). Order = sidebar order.
enum HostPage {
  home,
  listings,
  newListing,
  bookings,
  reviews,
  earnings,
  settings,
}

/// Host web dashboard.
class HostShell extends StatefulWidget {
  const HostShell({super.key});

  @override
  State<HostShell> createState() => _HostShellState();
}

class _HostShellState extends State<HostShell> {
  HostPage _page = HostPage.home;
  HostPlace? _editing; // listing open in the form (null = new listing)
  int _pendingRequests = 0;
  String _name = '';

  @override
  void initState() {
    super.initState();
    _refreshBadge();
    ProfileRepository.me()
        .then((p) {
          if (mounted) setState(() => _name = p.fullName ?? '');
        })
        .catchError((_) {});
  }

  Future<void> _refreshBadge() async {
    try {
      final pending = await BookingsRepository.forMyPlaces(status: 'pending');
      if (mounted) {
        setState(
          () => _pendingRequests = pending.where((b) => !b.isPast).length,
        );
      }
    } catch (_) {}
  }

  /// Pages call this to move around, e.g. "Edit" on a listing.
  void go(HostPage page, {HostPlace? editing}) {
    setState(() {
      _page = page;
      _editing = page == HostPage.newListing ? editing : null;
    });
    _refreshBadge();
  }

  Widget _content() {
    return switch (_page) {
      HostPage.home => HostHomePage(onGo: go),
      HostPage.listings => HostListingsPage(onGo: go),
      HostPage.newListing => HostListingFormPage(
        key: ValueKey(_editing?.id ?? 'new'),
        place: _editing,
        onDone: () => go(HostPage.listings),
      ),
      HostPage.bookings => HostBookingsPage(onChanged: _refreshBadge),
      HostPage.reviews => const HostReviewsPage(),
      HostPage.earnings => const HostEarningsPage(),
      HostPage.settings => const HostSettingsPage(),
    };
  }

  @override
  Widget build(BuildContext context) {
    return DashShell(
      subtitle: 'Host dashboard',
      userName: _name,
      selected: _page.index,
      onSelect: (i) => go(HostPage.values[i]),
      pageKey: '${_page.name}-${_editing?.id}',
      items: [
        const DashNavItem(Icons.space_dashboard_outlined, 'Home'),
        const DashNavItem(Icons.list_alt, 'My listings'),
        DashNavItem(
          Icons.add_box_outlined,
          _editing == null ? 'New listing' : 'Edit listing',
        ),
        DashNavItem(
          Icons.inbox_outlined,
          'Booking requests',
          badge: _pendingRequests,
        ),
        const DashNavItem(Icons.star_outline, 'Reviews'),
        const DashNavItem(Icons.payments_outlined, 'Earnings'),
        const DashNavItem(Icons.settings_outlined, 'Settings'),
      ],
      child: _content(),
    );
  }
}
