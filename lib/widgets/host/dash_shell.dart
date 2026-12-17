import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/auth_repository.dart';
import '../../data/profile_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import 'dash_widgets.dart';

/// One menu entry in the dashboard sidebar.
class DashNavItem {
  final IconData icon;
  final String label;
  final int badge; // red number, 0 = hidden
  const DashNavItem(this.icon, this.label, {this.badge = 0});
}

/// The frame shared by the host and admin web dashboards. Responsive:
/// - wide (desktop):  full sidebar with labels
/// - medium (tablet): slim icon sidebar
/// - narrow (phone):  top bar with a menu button (drawer)
class DashShell extends StatelessWidget {
  final String subtitle; // e.g. "Host dashboard"
  final List<DashNavItem> items;
  final int selected;
  final ValueChanged<int> onSelect;
  final String userName;
  final Widget child;
  final Object pageKey; // new key = scroll back to the top

  const DashShell({
    super.key,
    required this.subtitle,
    required this.items,
    required this.selected,
    required this.onSelect,
    required this.userName,
    required this.child,
    required this.pageKey,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isPhone = width < Breakpoints.phone;
    final isWide = width >= Breakpoints.wide;

    // Content starts at the top-left, next to the sidebar (not centered).
    final body = Align(
      alignment: Alignment.topLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          key: ValueKey(pageKey),
          padding: EdgeInsets.all(isPhone ? 16 : 32),
          child: child,
        ),
      ),
    );

    if (isPhone) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.ink,
          foregroundColor: AppColors.cream,
          title: Text(
            'AngkorGo · ${items[selected].label}',
            style: GoogleFonts.fraunces(fontWeight: FontWeight.w600),
          ),
        ),
        drawer: Drawer(
          backgroundColor: AppColors.ink,
          child: Builder(
            builder: (drawerContext) => _Sidebar(
              expanded: true,
              subtitle: subtitle,
              items: items,
              selected: selected,
              userName: userName,
              onSelect: (i) {
                Navigator.of(drawerContext).pop();
                onSelect(i);
              },
            ),
          ),
        ),
        body: body,
      );
    }

    return Scaffold(
      body: Row(
        children: [
          _Sidebar(
            expanded: isWide,
            subtitle: subtitle,
            items: items,
            selected: selected,
            userName: userName,
            onSelect: onSelect,
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final bool expanded;
  final String subtitle;
  final List<DashNavItem> items;
  final int selected;
  final String userName;
  final ValueChanged<int> onSelect;

  const _Sidebar({
    required this.expanded,
    required this.subtitle,
    required this.items,
    required this.selected,
    required this.userName,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final email = AuthRepository.currentEmail ?? '';
    final display = userName.isNotEmpty ? userName : email.split('@').first;
    final signOut = IconButton(
      tooltip: AppLocalizations.of(context).signOut,
      onPressed: ProfileRepository.signOut,
      icon: const Icon(Icons.logout, color: Colors.white70),
    );

    return Container(
      width: expanded ? 248 : 80,
      color: AppColors.ink,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---- Logo ----
            Padding(
              padding: EdgeInsets.fromLTRB(expanded ? 20 : 0, 24, 12, 28),
              child: Row(
                mainAxisAlignment: expanded
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.saffron400,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.temple_hindu,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  if (expanded) ...[
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AngkorGo',
                          style: GoogleFonts.fraunces(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.cream,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: GoogleFonts.workSans(
                            fontSize: 12,
                            color: AppColors.saffron200,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            // ---- Menu ----
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: expanded ? 12 : 10),
                children: [
                  for (var i = 0; i < items.length; i++)
                    _NavButton(
                      item: items[i],
                      active: i == selected,
                      expanded: expanded,
                      onTap: () => onSelect(i),
                    ),
                ],
              ),
            ),

            // ---- Who is logged in + sign out ----
            const Divider(color: Colors.white12, height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: !expanded
                  ? signOut
                  : Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.saffron400,
                          child: Text(
                            display.isEmpty ? '?' : display[0].toUpperCase(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                display,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.workSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cream,
                                ),
                              ),
                              Text(
                                email,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.workSans(
                                  fontSize: 11,
                                  color: Colors.white54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        signOut,
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final DashNavItem item;
  final bool active;
  final bool expanded;
  final VoidCallback onTap;

  const _NavButton({
    required this.item,
    required this.active,
    required this.expanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = active ? Colors.white : Colors.white70;
    Widget icon = Icon(item.icon, color: fg, size: 22);
    if (item.badge > 0) {
      icon = Badge(
        label: Text('${item.badge}'),
        backgroundColor: AppColors.saffron300,
        child: icon,
      );
    }
    final button = Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: active ? AppColors.saffron400 : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          hoverColor: Colors.white10,
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: expanded ? 14 : 0,
              vertical: 12,
            ),
            child: Row(
              mainAxisAlignment: expanded
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                icon,
                if (expanded) ...[
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      item.label,
                      style: GoogleFonts.workSans(
                        fontSize: 14,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      selected: active,
      label: item.label,
      child: expanded ? button : Tooltip(message: item.label, child: button),
    );
  }
}
