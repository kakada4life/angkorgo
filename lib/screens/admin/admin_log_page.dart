import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/admin_models.dart';
import '../../models/profile.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Every admin decision (the database writes these automatically).
class AdminLogPage extends StatefulWidget {
  const AdminLogPage({super.key});

  @override
  State<AdminLogPage> createState() => _AdminLogPageState();
}

class _AdminLogPageState extends State<AdminLogPage> {
  late Future<(List<AdminAction>, Map<String, Profile>)> _future = _load();
  String? _type; // null = all target types

  Future<(List<AdminAction>, Map<String, Profile>)> _load() async {
    final r = await Future.wait([
      AdminRepository.actionLog(),
      AdminRepository.users(),
    ]);
    final users = r[1] as List<Profile>;
    return (r[0] as List<AdminAction>, {for (final u in users) u.userId: u});
  }

  static IconData _icon(String action) {
    if (action.contains('host')) return Icons.how_to_reg_outlined;
    if (action.startsWith('place')) return Icons.storefront_outlined;
    if (action.contains('report')) return Icons.flag_outlined;
    if (action.contains('suspend')) return Icons.block;
    return Icons.history;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(
          title: l.adminActionLog,
          subtitle: l.adminLogSubtitle,
          actions: [
            DashButton(
              label: l.refresh,
              icon: Icons.refresh,
              outlined: true,
              onPressed: () => setState(() {
                _future = _load();
              }),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (value, label) in [
              (null, l.adminFilterAll),
              ('host_application', l.adminHosts),
              ('place', l.adminLogFilterListings),
              ('review', l.adminLogFilterReviewReports),
              ('user', l.adminUsers),
            ])
              ChoiceChip(
                label: Text(label),
                selected: _type == value,
                selectedColor: AppColors.saffron100,
                onSelected: (_) => setState(() => _type = value),
              ),
          ],
        ),
        const SizedBox(height: 16),
        DashFuture(
          future: _future,
          onRetry: () => setState(() {
            _future = _load();
          }),
          builder: (data) {
            final (log, users) = data;
            final list = log
                .where((a) => _type == null || a.targetType == _type)
                .toList();
            if (list.isEmpty) {
              return DashCard(
                child: DashEmpty(icon: Icons.history, title: l.adminNoActions),
              );
            }
            final ink = dashInk(context);
            return DashCard(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                children: [
                  for (var i = 0; i < list.length; i++) ...[
                    if (i > 0) const Divider(height: 1, color: AppColors.line),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 4),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.saffron50,
                        child: Icon(
                          _icon(list[i].action),
                          color: AppColors.saffron500,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        '${adminActionLabel(l, list[i].action)} · '
                        '${targetTypeLabel(l, list[i].targetType)} '
                        '#${_short(list[i].targetId)}',
                        style: GoogleFonts.workSans(
                          fontWeight: FontWeight.w600,
                          color: ink,
                        ),
                      ),
                      subtitle: Text(
                        [
                          l.adminByHost(
                            users[list[i].adminId]?.fullName ??
                                l.adminDefaultName,
                          ),
                          dashDate(list[i].createdAt.toLocal()),
                          if ((list[i].reason ?? '').isNotEmpty)
                            '“${list[i].reason}”',
                        ].join(' · '),
                      ),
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

  /// User ids are long UUIDs — show only the start.
  static String _short(String id) => id.length > 8 ? id.substring(0, 8) : id;
}
