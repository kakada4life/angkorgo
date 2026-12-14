import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
import '../../data/auth_repository.dart';
import '../../models/profile.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Every account: search, filter by role, suspend or restore.
/// Roles change only through host applications (no role editing here).
class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  late Future<List<Profile>> _future = AdminRepository.users();
  String? _role; // null = all
  bool _onlySuspended = false;
  String _query = '';

  void _reload() => setState(() {
    _future = AdminRepository.users();
  });

  Future<void> _toggle(Profile u) async {
    String? reason;
    if (!u.suspended) {
      reason = await askDashReason(
        context,
        title: 'Suspend ${u.fullName ?? 'this user'}?',
        message:
            'They can no longer book, review or report. If they are a host, '
            'their listings are hidden.',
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
        u.suspended ? 'User restored.' : 'User suspended.',
      );
      _reload();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = AuthRepository.currentUserId;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DashPageHeader(
          title: 'Users',
          subtitle: 'Everyone with an AngkorGo account.',
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 260,
              child: TextField(
                onChanged: (v) => setState(() => _query = v.toLowerCase()),
                decoration: InputDecoration(
                  hintText: 'Search name or phone',
                  prefixIcon: const Icon(Icons.search),
                  isDense: true,
                  filled: true,
                  fillColor: dashCard(context),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                ),
              ),
            ),
            for (final (value, label) in const [
              (null, 'All'),
              ('traveler', 'Travelers'),
              ('host', 'Hosts'),
              ('admin', 'Admins'),
            ])
              ChoiceChip(
                label: Text(label),
                selected: _role == value,
                selectedColor: AppColors.saffron100,
                onSelected: (_) => setState(() => _role = value),
              ),
            FilterChip(
              label: const Text('Suspended only'),
              selected: _onlySuspended,
              selectedColor: AppColors.saffron100,
              onSelected: (v) => setState(() => _onlySuspended = v),
            ),
          ],
        ),
        const SizedBox(height: 16),
        DashFuture<List<Profile>>(
          future: _future,
          onRetry: _reload,
          builder: (all) {
            final list = all
                .where((u) => _role == null || u.role == _role)
                .where((u) => !_onlySuspended || u.suspended)
                .where(
                  (u) =>
                      (u.fullName ?? '').toLowerCase().contains(_query) ||
                      (u.phone ?? '').contains(_query),
                )
                .toList();
            if (list.isEmpty) {
              return const DashCard(
                child: DashEmpty(
                  icon: Icons.person_search,
                  title: 'No users match',
                ),
              );
            }
            return DashCard(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                children: [
                  for (var i = 0; i < list.length; i++) ...[
                    if (i > 0) const Divider(height: 1, color: AppColors.line),
                    _UserRow(
                      user: list[i],
                      isMe: list[i].userId == me,
                      onToggle: () => _toggle(list[i]),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _UserRow extends StatelessWidget {
  final Profile user;
  final bool isMe;
  final VoidCallback onToggle;
  const _UserRow({
    required this.user,
    required this.isMe,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    final name = user.fullName ?? 'No name';
    final roleColor = switch (user.role) {
      'admin' => AppColors.cityNeon,
      'host' => AppColors.seaside,
      _ => AppColors.inkSoft,
    };

    final info = Row(
      children: [
        CircleAvatar(
          backgroundColor: user.suspended ? Colors.grey : AppColors.saffron400,
          child: Text(
            name[0].toUpperCase(),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    isMe ? '$name (you)' : name,
                    style: GoogleFonts.workSans(
                      fontWeight: FontWeight.w600,
                      color: ink,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: roleColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      user.role,
                      style: GoogleFonts.workSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: roleColor,
                      ),
                    ),
                  ),
                  if (user.suspended) const StatusChip('suspended'),
                ],
              ),
              Text(
                [
                  if (user.phone != null && user.phone!.isNotEmpty) user.phone!,
                  'Joined ${dashDate(user.createdAt.toLocal())}',
                ].join(' · '),
                style: GoogleFonts.workSans(
                  fontSize: 12,
                  color: ink.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final action = isMe
        ? const SizedBox.shrink()
        : TextButton.icon(
            onPressed: onToggle,
            style: TextButton.styleFrom(
              foregroundColor: user.suspended
                  ? AppColors.success
                  : const Color(0xFFC0392B),
            ),
            icon: Icon(
              user.suspended ? Icons.lock_open : Icons.block,
              size: 18,
            ),
            label: Text(user.suspended ? 'Restore' : 'Suspend'),
          );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth < 480
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [info, action],
              )
            : Row(
                children: [
                  Expanded(child: info),
                  action,
                ],
              ),
      ),
    );
  }
}
