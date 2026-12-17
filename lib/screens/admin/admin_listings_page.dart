import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/admin_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/host_place.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// All listings (Figma "all listings"): approve, reject or suspend places.
class AdminListingsPage extends StatefulWidget {
  final VoidCallback onChanged;
  const AdminListingsPage({super.key, required this.onChanged});

  @override
  State<AdminListingsPage> createState() => _AdminListingsPageState();
}

class _AdminListingsPageState extends State<AdminListingsPage> {
  String _status = 'pending';
  String _query = '';
  late Future<List<HostPlace>> _future = AdminRepository.places(
    status: _status,
  );

  void _reload() {
    setState(() {
      _future = AdminRepository.places(status: _status);
    });
    widget.onChanged();
  }

  Future<void> _set(HostPlace p, String status) async {
    final l = AppLocalizations.of(context);
    String? reason;
    if (status == 'rejected' || status == 'suspended') {
      reason = await askDashReason(
        context,
        title: status == 'rejected'
            ? l.adminRejectQuestion('“${p.name}”')
            : l.adminSuspendQuestion('“${p.name}”'),
        message: status == 'rejected'
            ? l.adminRejectListingMessage
            : l.adminSuspendListingMessage,
        hint: status == 'rejected'
            ? l.adminRejectListingHint
            : l.adminSuspendListingHint,
        confirmLabel: status == 'rejected' ? l.adminReject : l.adminSuspend,
        danger: true,
      );
      if (reason == null) return;
    }
    try {
      await AdminRepository.setPlaceStatus(p.id, status, reason: reason);
      if (!mounted) return;
      showDashMessage(context, switch (status) {
        'approved' => l.adminListingLive(p.name),
        'rejected' => l.adminListingRejected,
        _ => l.adminListingSuspended,
      });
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
        DashPageHeader(
          title: l.adminAllListings,
          subtitle: l.adminListingsSubtitle,
        ),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            DashTabs<String>(
              tabs: {
                'pending': l.adminTabToReview,
                'approved': l.statusLive,
                'rejected': l.statusRejected,
                'suspended': l.statusSuspended,
              },
              selected: _status,
              onChanged: (s) => setState(() {
                _status = s;
                _future = AdminRepository.places(status: s);
              }),
            ),
            SizedBox(
              width: 260,
              child: TextField(
                onChanged: (v) => setState(() => _query = v.toLowerCase()),
                decoration: InputDecoration(
                  hintText: l.adminSearchNameOrHost,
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
          ],
        ),
        const SizedBox(height: 16),
        DashFuture<List<HostPlace>>(
          future: _future,
          onRetry: _reload,
          builder: (all) {
            final list = all
                .where(
                  (p) =>
                      p.name.toLowerCase().contains(_query) ||
                      (p.hostName ?? '').toLowerCase().contains(_query),
                )
                .toList();
            if (list.isEmpty) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.storefront_outlined,
                  title: _status == 'pending'
                      ? l.adminNothingToReview
                      : l.adminNoListingsHere,
                  message: _status == 'pending' ? l.adminNiceWork : null,
                ),
              );
            }
            return Column(
              children: [
                for (final p in list) ...[
                  _PlaceReviewCard(
                    place: p,
                    onApprove: () => _set(p, 'approved'),
                    onReject: () => _set(p, 'rejected'),
                    onSuspend: () => _set(p, 'suspended'),
                  ),
                  const SizedBox(height: 16),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Everything the admin needs to judge a listing, with the buttons that
/// make sense for its current status.
class _PlaceReviewCard extends StatelessWidget {
  final HostPlace place;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onSuspend;
  const _PlaceReviewCard({
    required this.place,
    required this.onApprove,
    required this.onReject,
    required this.onSuspend,
  });

  @override
  Widget build(BuildContext context) {
    final p = place;
    final l = AppLocalizations.of(context);
    final ink = dashInk(context);
    final images = [
      if (p.coverUrl?.isNotEmpty ?? false) p.coverUrl!,
      ...p.photos.map((ph) => ph.url).where((u) => u != p.coverUrl),
    ];
    final cat = switch (p.category) {
      'see' => l.navSee,
      'eat' => l.navEat,
      'do' => l.navDo,
      '' => '—',
      _ => p.category,
    };

    final buttons = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: switch (p.status) {
        'pending' => [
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
        'approved' => [
          DashButton(
            label: l.adminSuspend,
            icon: Icons.block,
            outlined: true,
            danger: true,
            onPressed: onSuspend,
          ),
        ],
        _ => [
          DashButton(
            label: l.adminApproveNow,
            icon: Icons.check,
            onPressed: onApprove,
          ),
        ],
      },
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              p.name,
              style: GoogleFonts.fraunces(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: ink,
              ),
            ),
            StatusChip(p.status),
          ],
        ),
        const SizedBox(height: 4),
        DashInfoLine(
          Icons.person_outline,
          l.adminHostLine(p.hostName ?? l.adminNone),
        ),
        DashInfoLine(
          Icons.category_outlined,
          [
            cat,
            if (p.mood != null) moodLabel(l, p.mood!),
            p.price == null
                ? l.hostNoPrice
                : l.hostPerPerson(dashMoney(p.price!)),
            p.bookable ? l.adminBookableMax(p.maxPeople) : l.hostNotBookable,
          ].join(' · '),
        ),
        if (p.openingHours != null)
          DashInfoLine(Icons.schedule, p.openingHours!),
        if (p.contactPhone != null || p.contactEmail != null)
          DashInfoLine(
            Icons.contact_phone_outlined,
            [p.contactPhone, p.contactEmail].whereType<String>().join(' · '),
          ),
        if (p.latitude != null && p.longitude != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => launchUrl(
                Uri.parse(
                  'https://www.google.com/maps/search/?api=1&query=${p.latitude},${p.longitude}',
                ),
              ),
              icon: const Icon(Icons.map_outlined, size: 18),
              label: Text(l.adminCheckMaps),
            ),
          ),
        if ((p.description ?? '').isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            p.description!,
            style: GoogleFonts.workSans(fontSize: 14, color: ink, height: 1.4),
          ),
        ],
        if (p.rejectReason != null && p.status != 'approved') ...[
          const SizedBox(height: 8),
          DashInfoLine(Icons.info_outline, l.adminLastReason(p.rejectReason!)),
        ],
        const SizedBox(height: 14),
        buttons,
      ],
    );

    final gallery = images.isEmpty
        ? Container(
            height: 160,
            decoration: BoxDecoration(
              color: AppColors.saffron50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                l.adminNoPhotos,
                style: const TextStyle(color: AppColors.saffron600),
              ),
            ),
          )
        : Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Image.network(images.first, fit: BoxFit.cover),
                ),
              ),
              if (images.length > 1) ...[
                const SizedBox(height: 8),
                SizedBox(
                  height: 56,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: images.length - 1,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) => ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        images[i + 1],
                        width: 72,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );

    return DashCard(
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth < 700
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [gallery, const SizedBox(height: 14), details],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 300, child: gallery),
                  const SizedBox(width: 20),
                  Expanded(child: details),
                ],
              ),
      ),
    );
  }
}
