import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
import '../../models/admin_models.dart';
import '../../models/host_place.dart';
import '../../models/profile.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';
import 'admin_shell.dart';

/// Admin home (Figma "admin"): what needs a decision, and recent activity.
class AdminOverviewPage extends StatefulWidget {
  final ValueChanged<AdminPage> onGo;
  const AdminOverviewPage({super.key, required this.onGo});

  @override
  State<AdminOverviewPage> createState() => _AdminOverviewPageState();
}

class _Data {
  final List<HostApplication> applications;
  final List<HostPlace> pendingPlaces;
  final List<AdminReport> reports;
  final List<Profile> users;
  final List<AdminAction> log;
  const _Data(
    this.applications,
    this.pendingPlaces,
    this.reports,
    this.users,
    this.log,
  );
}

class _AdminOverviewPageState extends State<AdminOverviewPage> {
  late Future<_Data> _future = _load();

  Future<_Data> _load() async {
    final r = await Future.wait([
      AdminRepository.hostApplications(),
      AdminRepository.places(),
      AdminRepository.reports(),
      AdminRepository.users(),
      AdminRepository.actionLog(),
    ]);
    return _Data(
      r[0] as List<HostApplication>,
      r[1] as List<HostPlace>,
      r[2] as List<AdminReport>,
      r[3] as List<Profile>,
      r[4] as List<AdminAction>,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(
          title: 'Overview',
          subtitle: 'Keep AngkorGo safe and up to date.',
          actions: [
            DashButton(
              label: 'Refresh',
              icon: Icons.refresh,
              outlined: true,
              onPressed: () => setState(() {
                _future = _load();
              }),
            ),
          ],
        ),
        DashFuture<_Data>(
          future: _future,
          onRetry: () => setState(() {
            _future = _load();
          }),
          builder: _body,
        ),
      ],
    );
  }

  Widget _body(_Data d) {
    final names = {for (final u in d.users) u.userId: u.fullName ?? 'User'};
    int role(String r) => d.users.where((u) => u.role == r).length;
    final suspended = d.users.where((u) => u.suspended).length;
    final todo =
        d.applications.length + d.pendingPlaces.length + d.reports.length;

    return LayoutBuilder(
      builder: (context, c) {
        const gap = 16.0;
        final cols = c.maxWidth >= 1000 ? 4 : (c.maxWidth >= 560 ? 2 : 1);
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        final tiles = [
          StatTile(
            label: 'Host applications',
            value: '${d.applications.length}',
            hint: 'waiting for a decision',
            icon: Icons.how_to_reg_outlined,
            onTap: () => widget.onGo(AdminPage.hosts),
          ),
          StatTile(
            label: 'Listings to review',
            value: '${d.pendingPlaces.length}',
            hint: 'new or edited',
            icon: Icons.storefront_outlined,
            color: AppColors.seaside,
            onTap: () => widget.onGo(AdminPage.listings),
          ),
          StatTile(
            label: 'Open reports',
            value: '${d.reports.length}',
            hint: 'reviews and places',
            icon: Icons.flag_outlined,
            color: const Color(0xFFC0392B),
            onTap: () => widget.onGo(AdminPage.reports),
          ),
          StatTile(
            label: 'Users',
            value: '${d.users.length}',
            hint:
                '${role('traveler')} travelers · ${role('host')} hosts'
                '${suspended > 0 ? ' · $suspended suspended' : ''}',
            icon: Icons.people_outline,
            color: AppColors.success,
            onTap: () => widget.onGo(AdminPage.users),
          ),
        ];

        final todoCard = DashCard(
          title: 'To do',
          child: todo == 0
              ? const DashEmpty(
                  icon: Icons.task_alt,
                  title: 'All clear!',
                  message: 'Nothing is waiting for a decision.',
                )
              : Column(
                  children: [
                    for (final a in d.applications.take(3))
                      _TodoRow(
                        icon: Icons.how_to_reg_outlined,
                        title: 'Host application: ${a.businessName}',
                        subtitle: 'Applied ${dashDate(a.createdAt.toLocal())}',
                        onTap: () => widget.onGo(AdminPage.hosts),
                      ),
                    for (final p in d.pendingPlaces.take(3))
                      _TodoRow(
                        icon: Icons.storefront_outlined,
                        title: 'Listing: ${p.name}',
                        subtitle: 'by ${p.hostName ?? 'unknown host'}',
                        onTap: () => widget.onGo(AdminPage.listings),
                      ),
                    for (final r in d.reports.take(3))
                      _TodoRow(
                        icon: Icons.flag_outlined,
                        title:
                            'Report on a ${r.targetType}: ${r.reason.replaceAll('_', ' ')}',
                        subtitle: 'from ${names[r.reporterId] ?? 'a user'}',
                        onTap: () => widget.onGo(AdminPage.reports),
                      ),
                  ],
                ),
        );

        final logCard = DashCard(
          title: 'Recent decisions',
          trailing: TextButton(
            onPressed: () => widget.onGo(AdminPage.log),
            child: const Text('Full log'),
          ),
          child: d.log.isEmpty
              ? const DashEmpty(icon: Icons.history, title: 'No decisions yet')
              : Column(
                  children: [
                    for (final a in d.log.take(6))
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        leading: const Icon(
                          Icons.circle,
                          size: 10,
                          color: AppColors.saffron400,
                        ),
                        title: Text(a.label),
                        subtitle: Text(
                          '${names[a.adminId] ?? 'Admin'} · '
                          '${dashDate(a.createdAt.toLocal())}',
                        ),
                      ),
                  ],
                ),
        );

        return Column(
          children: [
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [for (final t in tiles) SizedBox(width: w, child: t)],
            ),
            const SizedBox(height: 24),
            if (c.maxWidth >= 900)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: todoCard),
                  const SizedBox(width: gap),
                  Expanded(flex: 2, child: logCard),
                ],
              )
            else ...[
              todoCard,
              const SizedBox(height: gap),
              logCard,
            ],
          ],
        );
      },
    );
  }
}

class _TodoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _TodoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: AppColors.saffron50,
        child: Icon(icon, color: AppColors.saffron500, size: 20),
      ),
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.workSans(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
