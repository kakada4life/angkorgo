import 'package:flutter/material.dart';
import '../../data/admin_repository.dart';
import '../../data/profile_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/host/dash_shell.dart';
import '../host/host_settings_page.dart';
import 'admin_hosts_page.dart';
import 'admin_listings_page.dart';
import 'admin_log_page.dart';
import 'admin_overview_page.dart';
import 'admin_reports_page.dart';
import 'admin_users_page.dart';

/// Pages of the admin dashboard (Figma: admin, all host, all listings,
/// reported review, setting_admin). Order = sidebar order.
enum AdminPage { overview, hosts, listings, reports, users, log, settings }

/// Admin web dashboard — same frame as the host dashboard.
class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  AdminPage _page = AdminPage.overview;
  String _name = '';
  int _pendingHosts = 0;
  int _pendingPlaces = 0;
  int _openReports = 0;

  @override
  void initState() {
    super.initState();
    refreshCounts();
    ProfileRepository.me()
        .then((p) {
          if (mounted) setState(() => _name = p.fullName ?? '');
        })
        .catchError((_) {});
  }

  /// Numbers on the sidebar. Pages call this after each decision.
  Future<void> refreshCounts() async {
    try {
      final r = await Future.wait([
        AdminRepository.hostApplications(),
        AdminRepository.places(),
        AdminRepository.reports(),
      ]);
      if (!mounted) return;
      setState(() {
        _pendingHosts = r[0].length;
        _pendingPlaces = r[1].length;
        _openReports = r[2].length;
      });
    } catch (_) {}
  }

  void go(AdminPage page) {
    setState(() => _page = page);
    refreshCounts();
  }

  @override
  Widget build(BuildContext context) {
    final content = switch (_page) {
      AdminPage.overview => AdminOverviewPage(onGo: go),
      AdminPage.hosts => AdminHostsPage(onChanged: refreshCounts),
      AdminPage.listings => AdminListingsPage(onChanged: refreshCounts),
      AdminPage.reports => AdminReportsPage(onChanged: refreshCounts),
      AdminPage.users => const AdminUsersPage(),
      AdminPage.log => const AdminLogPage(),
      AdminPage.settings => const HostSettingsPage(showDeleteAccount: false),
    };

    final l = AppLocalizations.of(context);
    return DashShell(
      subtitle: l.adminConsole,
      userName: _name,
      selected: _page.index,
      onSelect: (i) => go(AdminPage.values[i]),
      pageKey: _page.name,
      items: [
        DashNavItem(Icons.space_dashboard_outlined, l.adminOverview),
        DashNavItem(
          Icons.how_to_reg_outlined,
          l.adminHosts,
          badge: _pendingHosts,
        ),
        DashNavItem(
          Icons.storefront_outlined,
          l.adminAllListings,
          badge: _pendingPlaces,
        ),
        DashNavItem(Icons.flag_outlined, l.adminReports, badge: _openReports),
        DashNavItem(Icons.people_outline, l.adminUsers),
        DashNavItem(Icons.history, l.adminActionLog),
        DashNavItem(Icons.settings_outlined, l.settings),
      ],
      child: content,
    );
  }
}
