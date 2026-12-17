import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/profile.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Hosts (Figma "all host"): host applications to approve or reject,
/// plus the list of current hosts.
class AdminHostsPage extends StatefulWidget {
  final VoidCallback onChanged;
  const AdminHostsPage({super.key, required this.onChanged});

  @override
  State<AdminHostsPage> createState() => _AdminHostsPageState();
}

enum _Tab { pending, approved, rejected, hosts }

class _AdminHostsPageState extends State<AdminHostsPage> {
  _Tab _tab = _Tab.pending;
  late Future<(List<HostApplication>, Map<String, Profile>)> _future = _load();

  Future<(List<HostApplication>, Map<String, Profile>)> _load() async {
    final users = await AdminRepository.users();
    final byId = {for (final u in users) u.userId: u};
    if (_tab == _Tab.hosts) return (<HostApplication>[], byId);
    final apps = await AdminRepository.hostApplications(status: _tab.name);
    return (apps, byId);
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
    widget.onChanged();
  }

  Future<void> _decide(HostApplication a, bool approve) async {
    final l = AppLocalizations.of(context);
    String? reason;
    if (!approve) {
      reason = await askDashReason(
        context,
        title: l.adminRejectQuestion(a.businessName),
        message: l.adminRejectApplicationMessage,
        hint: l.adminRejectApplicationHint,
        confirmLabel: l.adminReject,
        danger: true,
      );
      if (reason == null) return;
    }
    try {
      await AdminRepository.decideHostApplication(
        a.id,
        approve: approve,
        reason: reason,
      );
      if (!mounted) return;
      showDashMessage(
        context,
        approve ? l.adminNowHost(a.businessName) : l.adminApplicationRejected,
      );
      _reload();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  Future<void> _toggleSuspend(Profile u) async {
    final l = AppLocalizations.of(context);
    String? reason;
    if (!u.suspended) {
      reason = await askDashReason(
        context,
        title: l.adminSuspendQuestion(u.fullName ?? l.adminThisHost),
        message: l.adminSuspendHostMessage,
        confirmLabel: l.adminSuspend,
        danger: true,
      );
      if (reason == null) return;
    }
    try {
      await AdminRepository.setSuspended(
        u.userId,
        !u.suspended,
        reason: reason,
      );
      if (!mounted) return;
      showDashMessage(
        context,
        u.suspended ? l.adminHostRestored : l.adminHostSuspended,
      );
      _reload();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(title: l.adminHosts, subtitle: l.adminHostsSubtitle),
        DashTabs<_Tab>(
          tabs: {
            _Tab.pending: l.adminTabWaiting,
            _Tab.approved: l.adminTabApproved,
            _Tab.rejected: l.adminTabRejected,
            _Tab.hosts: l.adminTabAllHosts,
          },
          selected: _tab,
          onChanged: (t) => setState(() {
            _tab = t;
            _future = _load();
          }),
        ),
        const SizedBox(height: 16),
        DashFuture(
          future: _future,
          onRetry: _reload,
          builder: (data) {
            final (apps, users) = data;
            if (_tab == _Tab.hosts) return _hostsList(users.values);
            if (apps.isEmpty) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.how_to_reg_outlined,
                  title: _tab == _Tab.pending
                      ? l.adminNoApplications
                      : l.hostNothingHereYet,
                ),
              );
            }
            return LayoutBuilder(
              builder: (context, c) {
                const gap = 16.0;
                final cols = c.maxWidth >= 900 ? 2 : 1;
                final w = (c.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final a in apps)
                      SizedBox(
                        width: w,
                        child: _ApplicationCard(
                          app: a,
                          applicant: users[a.userId],
                          onApprove: () => _decide(a, true),
                          onReject: () => _decide(a, false),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _hostsList(Iterable<Profile> all) {
    final l = AppLocalizations.of(context);
    final hosts = all.where((u) => u.isHost).toList();
    if (hosts.isEmpty) {
      return DashCard(
        child: DashEmpty(
          icon: Icons.storefront_outlined,
          title: l.adminNoHosts,
        ),
      );
    }
    return DashCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        children: [
          for (var i = 0; i < hosts.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.line),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 6),
              leading: CircleAvatar(
                backgroundColor: AppColors.saffron400,
                child: Text(
                  (hosts[i].fullName ?? '?')[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(hosts[i].fullName ?? l.roleHost),
              subtitle: Text(
                [
                  if (hosts[i].phone != null) hosts[i].phone!,
                  l.adminJoined(dashDate(hosts[i].createdAt.toLocal())),
                ].join(' · '),
              ),
              trailing: Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (hosts[i].suspended) const StatusChip('suspended'),
                  TextButton(
                    onPressed: () => _toggleSuspend(hosts[i]),
                    child: Text(
                      hosts[i].suspended ? l.adminRestore : l.adminSuspend,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final HostApplication app;
  final Profile? applicant;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  const _ApplicationCard({
    required this.app,
    required this.applicant,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ink = dashInk(context);
    return DashCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  app.businessName,
                  style: GoogleFonts.fraunces(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
              ),
              StatusChip(app.status),
            ],
          ),
          const SizedBox(height: 6),
          DashInfoLine(
            Icons.person_outline,
            l.adminApplicant(applicant?.fullName ?? l.adminUnknown) +
                (applicant?.suspended == true ? ' ${l.adminSuspendedTag}' : ''),
          ),
          DashInfoLine(Icons.mail_outline, app.email),
          DashInfoLine(Icons.phone_outlined, app.phone),
          DashInfoLine(
            Icons.event_outlined,
            l.adminApplied(dashDate(app.createdAt.toLocal())),
          ),
          if ((app.description ?? '').isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                app.description!,
                style: GoogleFonts.workSans(fontSize: 13, color: ink),
              ),
            ),
          ],
          if (app.status == 'rejected' && app.rejectReason != null)
            DashInfoLine(Icons.block, l.adminReasonLine(app.rejectReason!)),
          if (app.status == 'pending') ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                DashButton(
                  label: l.adminReject,
                  outlined: true,
                  danger: true,
                  onPressed: onReject,
                ),
                DashButton(
                  label: l.adminApprove,
                  icon: Icons.check,
                  onPressed: onApprove,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
