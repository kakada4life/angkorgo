import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/admin_repository.dart';
import '../../data/reports_repository.dart';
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DashPageHeader(
          title: 'Reports',
          subtitle:
              'Check what travelers and hosts flagged. Look at the '
              "reporter's track record before deciding.",
        ),
        DashTabs<String>(
          tabs: const {
            'open': 'Open',
            'upheld': 'Upheld',
            'rejected': 'Rejected',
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
                  title: _status == 'open' ? 'No open reports' : 'Nothing here',
                  message: _status == 'open'
                      ? 'The community is behaving!'
                      : null,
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
    final note = await askDashReason(
      context,
      title: uphold
          ? (r.isReview
                ? 'Uphold and delete the review?'
                : 'Uphold this report?')
          : 'Reject this report?',
      message: uphold && r.isReview
          ? 'The review is deleted and every other open report on it is closed.'
          : uphold
          ? 'After this, suspend the listing or its host if needed.'
          : 'Nothing changes for the reported content.',
      confirmLabel: uphold ? 'Uphold' : 'Reject report',
      required: false,
      danger: uphold,
    );
    if (note == null) return;
    try {
      await AdminRepository.decideReport(r.id, uphold: uphold, note: note);
      if (!mounted) return;
      showDashMessage(context, uphold ? 'Report upheld.' : 'Report rejected.');
      widget.onDecided();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  Future<void> _suspendPlace() async {
    final reason = await askDashReason(
      context,
      title: 'Suspend this listing?',
      message: 'It is hidden from travelers right away.',
      confirmLabel: 'Suspend',
      danger: true,
    );
    if (reason == null) return;
    try {
      await AdminRepository.setPlaceStatus(
        widget.report.targetId,
        'suspended',
        reason: reason,
      );
      if (mounted) showDashMessage(context, 'Listing suspended.');
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.report;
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
          reportReasons[r.reason] ?? r.reason,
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
          'on a ${r.targetType} · ${dashDate(r.createdAt.toLocal())}',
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
            'Reported by ${widget.reporter?.fullName ?? 'a user'}'
            ' (${widget.reporter?.role ?? '?'})',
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
                  'Loading track record…',
                  style: TextStyle(color: muted),
                );
              }
              final st = s.data!;
              final decided = st.upheld + st.rejected;
              final rate = decided == 0
                  ? null
                  : (st.upheld / decided * 100).round();
              return Text(
                '${st.sent} reports sent · ${st.upheld} upheld · '
                '${st.rejected} rejected'
                '${rate == null ? '' : ' · $rate% were right'}',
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
              'Admin note: ${r.adminNote}',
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
            r.isReview
                ? 'This review no longer exists (deleted).'
                : 'This listing no longer exists.',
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
                  'on ${review.placeName ?? 'a listing'}'
                  '${review.verified ? ' · verified visit' : ''}',
                  style: GoogleFonts.workSans(fontSize: 12, color: muted),
                ),
                const SizedBox(height: 6),
                Text(
                  review.comment ?? '(no text)',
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
                      'Host: ${place.hostName ?? 'none'}',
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
                  child: const Text('Suspend listing'),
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
                  label: 'Reject report',
                  outlined: true,
                  onPressed: () => _decide(false),
                ),
                DashButton(
                  label: r.isReview ? 'Uphold & delete review' : 'Uphold',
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
