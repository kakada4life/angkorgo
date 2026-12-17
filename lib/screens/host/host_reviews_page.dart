import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/reports_repository.dart';
import '../../data/reviews_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/review.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Reviews on all my listings (Figma "Review"). Hosts can reply (publicly)
/// and report a review to the admin. Hosts can't change the stars.
class HostReviewsPage extends StatefulWidget {
  const HostReviewsPage({super.key});

  @override
  State<HostReviewsPage> createState() => _HostReviewsPageState();
}

class _HostReviewsPageState extends State<HostReviewsPage> {
  late Future<List<Review>> _future;
  bool _onlyUnanswered = false;
  int? _stars; // null = all

  @override
  void initState() {
    super.initState();
    _future = ReviewsRepository.forMyPlaces();
  }

  void _reload() => setState(() {
    _future = ReviewsRepository.forMyPlaces();
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(title: l.hostReviews, subtitle: l.hostReviewsSubtitle),
        FutureBuilder<List<Review>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(60),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snap.hasError) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.cloud_off,
                  title: l.hostCouldNotLoadReviews,
                  message: '${snap.error}',
                ),
              );
            }
            final all = snap.data!;
            if (all.isEmpty) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.rate_review_outlined,
                  title: l.hostNoReviewsYet,
                  message: l.hostNoReviewsYetMessage,
                ),
              );
            }
            final list = all
                .where((r) => !_onlyUnanswered || r.hostReply == null)
                .where((r) => _stars == null || r.rating == _stars)
                .toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Summary(reviews: all),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: Text(
                        l.hostNeedsReply(
                          all.where((r) => r.hostReply == null).length,
                        ),
                      ),
                      selected: _onlyUnanswered,
                      selectedColor: AppColors.saffron100,
                      onSelected: (v) => setState(() => _onlyUnanswered = v),
                    ),
                    for (var s = 5; s >= 1; s--)
                      ChoiceChip(
                        label: Text('$s ★'),
                        selected: _stars == s,
                        selectedColor: AppColors.saffron100,
                        onSelected: (v) =>
                            setState(() => _stars = v ? s : null),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                if (list.isEmpty)
                  DashCard(
                    child: DashEmpty(
                      icon: Icons.filter_alt_off,
                      title: l.hostNoReviewsMatch,
                    ),
                  )
                else
                  DashCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < list.length; i++) ...[
                          if (i > 0)
                            const Divider(height: 1, color: AppColors.line),
                          ReviewTile(review: list[i], onChanged: _reload),
                        ],
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Average + bars for 5★…1★.
class _Summary extends StatelessWidget {
  final List<Review> reviews;
  const _Summary({required this.reviews});

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    final avg =
        reviews.map((r) => r.rating).reduce((a, b) => a + b) / reviews.length;
    final counts = List.generate(
      5,
      (i) => reviews.where((r) => r.rating == 5 - i).length,
    );
    final verified = reviews.where((r) => r.verified).length;
    final l = AppLocalizations.of(context);

    final score = Column(
      children: [
        Text(
          avg.toStringAsFixed(1),
          style: GoogleFonts.fraunces(
            fontSize: 44,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
        _Stars(rating: avg.round(), size: 16),
        const SizedBox(height: 4),
        Text(
          '${l.reviewCount(reviews.length)} · ${l.hostVerifiedCount(verified)}',
          style: GoogleFonts.workSans(
            fontSize: 12,
            color: ink.withValues(alpha: 0.7),
          ),
        ),
      ],
    );

    final bars = Column(
      children: [
        for (var i = 0; i < 5; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                SizedBox(width: 28, child: Text('${5 - i} ★')),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: counts[i] / reviews.length,
                      minHeight: 9,
                      color: AppColors.saffron400,
                      backgroundColor: AppColors.saffron400.withValues(
                        alpha: 0.2,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 36,
                  child: Text('${counts[i]}', textAlign: TextAlign.right),
                ),
              ],
            ),
          ),
      ],
    );

    return DashCard(
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth < 520
            ? Column(children: [score, const SizedBox(height: 16), bars])
            : Row(
                children: [
                  SizedBox(width: 200, child: score),
                  const SizedBox(width: 24),
                  Expanded(child: bars),
                ],
              ),
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  final int rating;
  final double size;
  const _Stars({required this.rating, this.size = 14});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 1; i <= 5; i++)
        Icon(
          i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
          size: size,
          color: AppColors.star,
        ),
    ],
  );
}

/// One review with Reply / Edit reply / Report. Also used on the host home.
class ReviewTile extends StatefulWidget {
  final Review review;
  final VoidCallback onChanged;
  final bool compact; // home page: no buttons, shorter text
  const ReviewTile({
    super.key,
    required this.review,
    required this.onChanged,
    this.compact = false,
  });

  @override
  State<ReviewTile> createState() => _ReviewTileState();
}

class _ReviewTileState extends State<ReviewTile> {
  bool _replying = false;
  bool _busy = false;
  late final _replyCtrl = TextEditingController(
    text: widget.review.hostReply ?? '',
  );

  @override
  void dispose() {
    _replyCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveReply({bool remove = false}) async {
    setState(() => _busy = true);
    try {
      await ReviewsRepository.reply(
        widget.review.id,
        remove ? null : _replyCtrl.text,
      );
      if (!mounted) return;
      final l = AppLocalizations.of(context);
      showDashMessage(context, remove ? l.hostReplyRemoved : l.hostReplyPosted);
      setState(() => _replying = false);
      widget.onChanged();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _report() async {
    var reason = reportReasons.keys.first;
    final details = TextEditingController();
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialog) => AlertDialog(
          title: Text(l.hostReportReview),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.hostReportReviewInfo),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: reason,
                  decoration: InputDecoration(labelText: l.reason),
                  items: [
                    for (final key in reportReasons.keys)
                      DropdownMenuItem(
                        value: key,
                        child: Text(reportReasonLabel(l, key)),
                      ),
                  ],
                  onChanged: (v) => setDialog(() => reason = v ?? reason),
                ),
                const SizedBox(height: 12),
                DashField(
                  controller: details,
                  label: l.hostExplainWrong,
                  helper: l.hostAtLeast20,
                  maxLines: 4,
                  onChanged: (_) => setDialog(() {}),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.cancel),
            ),
            TextButton(
              // Friendly hint only — the database checks the 20 characters.
              onPressed: details.text.trim().length < 20
                  ? null
                  : () => Navigator.pop(context, true),
              child: Text(l.hostSendReport),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;
    try {
      await ReportsRepository.reportReview(
        widget.review.id,
        reason,
        details.text,
      );
      if (mounted) showDashMessage(context, l.hostReportSent);
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.review;
    final l = AppLocalizations.of(context);
    final ink = dashInk(context);
    final muted = ink.withValues(alpha: 0.65);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.saffron400,
                child: Text(
                  r.displayName[0].toUpperCase(),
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
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          r.displayName,
                          style: GoogleFonts.workSans(
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),
                        _Stars(rating: r.rating),
                        if (r.verified)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.successBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              l.hostVerifiedVisit,
                              style: GoogleFonts.workSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.successDark,
                              ),
                            ),
                          ),
                      ],
                    ),
                    Text(
                      '${r.placeName ?? l.hostListingFallback} · ${dashDate(r.createdAt.toLocal())}',
                      style: GoogleFonts.workSans(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if ((r.comment ?? '').isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              r.comment!,
              maxLines: widget.compact ? 3 : null,
              overflow: widget.compact ? TextOverflow.ellipsis : null,
              style: GoogleFonts.workSans(
                fontSize: 14,
                color: ink,
                height: 1.4,
              ),
            ),
          ],
          if (r.hostReply != null && !_replying) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.saffron50,
                borderRadius: BorderRadius.circular(8),
                border: const Border(
                  left: BorderSide(color: AppColors.saffron400, width: 3),
                ),
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${l.hostYourReply}  ',
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.w600,
                        color: AppColors.saffron500,
                      ),
                    ),
                    TextSpan(
                      text: r.hostReply,
                      style: GoogleFonts.workSans(color: AppColors.ink),
                    ),
                  ],
                ),
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ],
          if (_replying) ...[
            const SizedBox(height: 10),
            DashField(
              controller: _replyCtrl,
              label: l.hostYourPublicReply,
              hint: l.hostReplyHint,
              maxLines: 4,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                DashButton(
                  label: l.hostPostReply,
                  busy: _busy,
                  onPressed: () => _saveReply(),
                ),
                DashButton(
                  label: l.cancel,
                  outlined: true,
                  onPressed: () => setState(() => _replying = false),
                ),
                if (r.hostReply != null)
                  TextButton(
                    onPressed: _busy ? null : () => _saveReply(remove: true),
                    child: Text(l.hostRemoveReply),
                  ),
              ],
            ),
          ],
          if (!widget.compact && !_replying)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Wrap(
                spacing: 4,
                children: [
                  TextButton.icon(
                    onPressed: () => setState(() => _replying = true),
                    icon: Icon(
                      r.hostReply == null ? Icons.reply : Icons.edit_outlined,
                      size: 18,
                    ),
                    label: Text(
                      r.hostReply == null ? l.hostReply : l.hostEditReply,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _report,
                    style: TextButton.styleFrom(foregroundColor: muted),
                    icon: const Icon(Icons.flag_outlined, size: 18),
                    label: Text(l.hostReport),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
