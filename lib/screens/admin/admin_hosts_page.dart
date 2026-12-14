import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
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
    String? reason;
    if (!approve) {
      reason = await askDashReason(
        context,
        title: 'Reject ${a.businessName}?',
        message: 'The applicant will see this reason and can apply again.',
        hint: 'e.g. Please add a real phone number',
        confirmLabel: 'Reject',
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
        approve ? '${a.businessName} is now a host.' : 'Application rejected.',
      );
      _reload();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  Future<void> _toggleSuspend(Profile u) async {
    String? reason;
    if (!u.suspended) {
      reason = await askDashReason(
        context,
        title: 'Suspend ${u.fullName ?? 'this host'}?',
        message:
            'Their listings are hidden from travelers and they can no '
            'longer book, review or report.',
        confirmLabel: 'Suspend',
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
        u.suspended ? 'Host restored.' : 'Host suspended.',
      );
      _reload();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DashPageHeader(
          title: 'Hosts',
          subtitle:
              'Travelers apply to become hosts. Approving one lets them '
              'create listings.',
        ),
        DashTabs<_Tab>(
          tabs: const {
            _Tab.pending: 'Waiting',
            _Tab.approved: 'Approved',
            _Tab.rejected: 'Rejected',
            _Tab.hosts: 'All hosts',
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
                      ? 'No applications waiting'
                      : 'Nothing here yet',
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
    final hosts = all.where((u) => u.isHost).toList();
    if (hosts.isEmpty) {
      return const DashCard(
        child: DashEmpty(
          icon: Icons.storefront_outlined,
          title: 'No hosts yet',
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
              title: Text(hosts[i].fullName ?? 'Host'),
              subtitle: Text(
                [
                  if (hosts[i].phone != null) hosts[i].phone!,
                  'Joined ${dashDate(hosts[i].createdAt.toLocal())}',
                ].join(' · '),
              ),
              trailing: Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (hosts[i].suspended) const StatusChip('suspended'),
                  TextButton(
                    onPressed: () => _toggleSuspend(hosts[i]),
                    child: Text(hosts[i].suspended ? 'Restore' : 'Suspend'),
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
            'Applicant: ${applicant?.fullName ?? 'unknown'}'
            '${applicant?.suspended == true ? ' (suspended)' : ''}',
          ),
          DashInfoLine(Icons.mail_outline, app.email),
          DashInfoLine(Icons.phone_outlined, app.phone),
          DashInfoLine(
            Icons.event_outlined,
            'Applied ${dashDate(app.createdAt.toLocal())}',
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
            DashInfoLine(Icons.block, 'Reason: ${app.rejectReason}'),
          if (app.status == 'pending') ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                DashButton(
                  label: 'Reject',
                  outlined: true,
                  danger: true,
                  onPressed: onReject,
                ),
                DashButton(
                  label: 'Approve',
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
