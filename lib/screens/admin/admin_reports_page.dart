import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/admin_models.dart';
import '../../models/host_place.dart';
import '../../models/profile.dart';
import '../../models/review.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Reports on reviews and places (Figma "reported review").
/// Upholding a review report deletes the review (database rule).
class AdminReportsPage extends StatefulWidget {
  final VoidCallback onChanged;
  const AdminReportsPage({super.key, required this.onChanged});

  @override
  State<AdminReportsPage> createState() => _AdminReportsPageState();
}

class _AdminReportsPageState extends State<AdminReportsPage> {
  String _status = 'open';
  late Future<(List<AdminReport>, Map<String, Profile>)> _future = _load();

  Future<(List<AdminReport>, Map<String, Profile>)> _load() async {
    final r = await Future.wait([
      AdminRepository.reports(status: _status),
      AdminRepository.users(),
    ]);
    final users = r[1] as List<Profile>;
    return (r[0] as List<AdminReport>, {for (final u in users) u.userId: u});
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(title: l.adminReports, subtitle: l.adminReportsSubtitle),
        DashTabs<String>(
          tabs: {
            'open': l.adminTabOpen,
            'upheld': l.adminTabUpheld,
            'rejected': l.adminTabRejected,
          },
          selected: _status,
          onChanged: (s) => setState(() {
            _status = s;
            _future = _load();
          }),
        ),
        const SizedBox(height: 16),
        DashFuture(
          future: _future,
          onRetry: _reload,
          builder: (data) {
            final (reports, users) = data;
            if (reports.isEmpty) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.verified_user_outlined,
                  title: _status == 'open'
                      ? l.adminNoOpenReports
                      : l.adminNothingHere,
                  message: _status == 'open' ? l.adminCommunityGood : null,
                ),
              );
            }
            return Column(
              children: [
                for (final r in reports) ...[
                  _ReportCard(
                    key: ValueKey(r.id),
                    report: r,
                    reporter: users[r.reporterId],
                    onDecided: _reload,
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

class _ReportCard extends StatefulWidget {
  final AdminReport report;
  final Profile? reporter;
  final VoidCallback onDecided;
  const _ReportCard({
    super.key,
    required this.report,
    required this.reporter,
    required this.onDecided,
  });

  @override
  State<_ReportCard> createState() => _ReportCardState();
}

class _ReportCardState extends State<_ReportCard> {
  late final Future<ReporterStats> _stats = AdminRepository.reporterStats(
    widget.report.reporterId,
  );
  late final Future<Object?> _target = widget.report.isReview
      ? AdminRepository.review(widget.report.targetId)
      : AdminRepository.place(widget.report.targetId);

  Future<void> _decide(bool uphold) async {
    final r = widget.report;
    final l = AppLocalizations.of(context);
    final note = await askDashReason(
      context,
      title: uphold
          ? (r.isReview ? l.adminUpholdDeleteQuestion : l.adminUpholdQuestion)
          : l.adminRejectReportQuestion,
      message: uphold && r.isReview
          ? l.adminUpholdReviewMessage
          : uphold
          ? l.adminUpholdPlaceMessage
          : l.adminRejectReportMessage,
      confirmLabel: uphold ? l.adminUphold : l.adminRejectReport,
      required: false,
      danger: uphold,
    );
    if (note == null) return;
    try {
      await AdminRepository.decideReport(r.id, uphold: uphold, note: note);
      if (!mounted) return;
      showDashMessage(
        context,
        uphold ? l.adminReportUpheld : l.adminReportRejected,
      );
      widget.onDecided();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  Future<void> _suspendPlace() async {
    final l = AppLocalizations.of(context);
    final reason = await askDashReason(
      context,
      title: l.adminSuspendListingQuestion,
      message: l.adminHiddenRightAway,
      confirmLabel: l.adminSuspend,
      danger: true,
    );
    if (reason == null) return;
    try {
      await AdminRepository.setPlaceStatus(
        widget.report.targetId,
        'suspended',
        reason: reason,
      );
      if (mounted) showDashMessage(context, l.adminListingSuspended);
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.report;
    final l = AppLocalizations.of(context);
    final ink = dashInk(context);
    final muted = ink.withValues(alpha: 0.7);

    final header = Wrap(
      spacing: 10,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Icon(
          r.isReview ? Icons.rate_review_outlined : Icons.storefront_outlined,
          color: AppColors.saffron500,
        ),
        Text(
          reportReasonLabel(l, r.reason),
          style: GoogleFonts.fraunces(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
        StatusChip(switch (r.status) {
          'open' => 'pending',
          'upheld' => 'approved',
          _ => 'rejected',
        }),
        Text(
          l.adminOnTarget(
            targetTypeLabel(l, r.targetType),
            dashDate(r.createdAt.toLocal()),
          ),
          style: GoogleFonts.workSans(fontSize: 12, color: muted),
        ),
      ],
    );

    final reporterBox = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.adminReportedBy(
              widget.reporter?.fullName ?? l.adminAUser,
              widget.reporter == null
                  ? '?'
                  : roleLabel(l, widget.reporter!.role),
            ),
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w600,
              color: ink,
            ),
          ),
          FutureBuilder<ReporterStats>(
            future: _stats,
            builder: (context, s) {
              if (!s.hasData) {
                return Text(
                  l.adminLoadingTrackRecord,
                  style: TextStyle(color: muted),
                );
              }
              final st = s.data!;
              final decided = st.upheld + st.rejected;
              final rate = decided == 0
                  ? null
                  : (st.upheld / decided * 100).round();
              return Text(
                l.adminTrackRecord(st.sent, st.upheld, st.rejected) +
                    (rate == null ? '' : ' · ${l.adminRightRate(rate)}'),
                style: GoogleFonts.workSans(fontSize: 12, color: muted),
              );
            },
          ),
          if ((r.details ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              '“${r.details}”',
              style: GoogleFonts.workSans(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: ink,
              ),
            ),
          ],
          if (r.adminNote != null && r.adminNote!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              l.adminNoteLine(r.adminNote!),
              style: GoogleFonts.workSans(fontSize: 12, color: muted),
            ),
          ],
        ],
      ),
    );

    final target = FutureBuilder<Object?>(
      future: _target,
      builder: (context, s) {
        if (s.connectionState == ConnectionState.waiting) {
          return const LinearProgressIndicator(minHeight: 2);
        }
        final t = s.data;
        if (t == null) {
          return Text(
            r.isReview ? l.adminReviewGone : l.adminListingGone,
            style: TextStyle(color: muted),
          );
        }
        if (r.isReview) {
          final review = t as Review;
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${review.displayName} · ${'★' * review.rating}'
                  '${'☆' * (5 - review.rating)}',
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
                Text(
                  l.adminOnPlace(review.placeName ?? l.adminAListing) +
                      (review.verified ? ' · ${l.adminVerifiedVisitTag}' : ''),
                  style: GoogleFonts.workSans(fontSize: 12, color: muted),
                ),
                const SizedBox(height: 6),
                Text(
                  review.comment ?? l.adminNoText,
                  style: GoogleFonts.workSans(fontSize: 14, color: ink),
                ),
              ],
            ),
          );
        }
        final place = t as HostPlace;
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.w600,
                        color: ink,
                      ),
                    ),
                    Text(
                      l.adminHostLine(place.hostName ?? l.adminNone),
                      style: GoogleFonts.workSans(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
              StatusChip(place.status),
              if (place.status == 'approved') ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: _suspendPlace,
                  child: Text(l.adminSuspendListing),
                ),
              ],
            ],
          ),
        );
      },
    );

    return DashCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          header,
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) => c.maxWidth < 720
                ? Column(
                    children: [reporterBox, const SizedBox(height: 10), target],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: reporterBox),
                      const SizedBox(width: 12),
                      Expanded(child: target),
                    ],
                  ),
          ),
          if (r.status == 'open') ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                DashButton(
                  label: l.adminRejectReport,
                  outlined: true,
                  onPressed: () => _decide(false),
                ),
                DashButton(
                  label: r.isReview ? l.adminUpholdDelete : l.adminUphold,
                  icon: Icons.gavel,
                  danger: true,
                  onPressed: () => _decide(true),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
