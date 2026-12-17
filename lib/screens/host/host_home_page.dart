import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/bookings_repository.dart';
import '../../data/host_repository.dart';
import '../../data/reviews_repository.dart';
import '../../models/booking.dart';
import '../../models/host_place.dart';
import '../../models/review.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';
import 'host_bookings_page.dart';
import 'host_reviews_page.dart';
import 'host_shell.dart';

/// Host home (Figma "home-host"): numbers at a glance, new booking
/// requests and the latest reviews.
class HostHomePage extends StatefulWidget {
  final void Function(HostPage page, {HostPlace? editing}) onGo;
  const HostHomePage({super.key, required this.onGo});

  @override
  State<HostHomePage> createState() => _HostHomePageState();
}

class _Data {
  final List<HostPlace> places;
  final List<Booking> bookings;
  final List<Review> reviews;
  const _Data(this.places, this.bookings, this.reviews);
}

class _HostHomePageState extends State<HostHomePage> {
  late Future<_Data> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_Data> _load() async {
    final results = await Future.wait([
      HostRepository.myPlaces(),
      BookingsRepository.forMyPlaces(),
      ReviewsRepository.forMyPlaces(),
    ]);
    return _Data(
      results[0] as List<HostPlace>,
      results[1] as List<Booking>,
      results[2] as List<Review>,
    );
  }

  void _reload() => setState(() {
    _future = _load();
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? l.hostGoodMorning
        : hour < 18
        ? l.hostGoodAfternoon
        : l.hostGoodEvening;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(
          title: greeting,
          subtitle: l.hostHomeSubtitle,
          actions: [
            DashButton(
              label: l.hostNewListing,
              icon: Icons.add,
              onPressed: () => widget.onGo(HostPage.newListing),
            ),
          ],
        ),
        FutureBuilder<_Data>(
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
                  title: l.hostCouldNotLoadDashboard,
                  message: '${snap.error}',
                  action: DashButton(label: l.tryAgain, onPressed: _reload),
                ),
              );
            }
            return _body(snap.data!);
          },
        ),
      ],
    );
  }

  Widget _body(_Data d) {
    final l = AppLocalizations.of(context);
    final live = d.places.where((p) => p.isLive).length;
    final waiting = d.places.where((p) => p.status == 'pending').length;
    final needFix = d.places.where((p) => p.status == 'rejected').toList();
    final pending = d.bookings.where((b) => b.isPending && !b.isPast).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    final avg = d.reviews.isEmpty
        ? null
        : d.reviews.map((r) => r.rating).reduce((a, b) => a + b) /
              d.reviews.length;
    final earnings = d.bookings
        .where((b) => b.isCompleted)
        .fold<num>(0, (sum, b) => sum + (b.price ?? 0) * b.people);

    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 1000
            ? 4
            : c.maxWidth >= 560
            ? 2
            : 1;
        const gap = 16.0;
        final tileW = (c.maxWidth - gap * (cols - 1)) / cols;
        final twoColumns = c.maxWidth >= 900;

        final stats = [
          StatTile(
            label: l.hostLiveListings,
            value: '$live',
            hint: waiting > 0 ? l.hostWaitingApproval(waiting) : null,
            icon: Icons.storefront_outlined,
            color: AppColors.success,
            onTap: () => widget.onGo(HostPage.listings),
          ),
          StatTile(
            label: l.hostNewBookingRequests,
            value: '${pending.length}',
            icon: Icons.inbox_outlined,
            onTap: () => widget.onGo(HostPage.bookings),
          ),
          StatTile(
            label: l.hostAverageRating,
            value: avg == null ? '–' : avg.toStringAsFixed(1),
            hint: l.reviewCount(d.reviews.length),
            icon: Icons.star_outline,
            color: AppColors.star,
            onTap: () => widget.onGo(HostPage.reviews),
          ),
          StatTile(
            label: l.hostEstimatedEarnings,
            value: dashMoney(earnings),
            hint: l.hostFromFinishedTrips,
            icon: Icons.payments_outlined,
            color: AppColors.seaside,
            onTap: () => widget.onGo(HostPage.earnings),
          ),
        ];

        final requestsCard = DashCard(
          title: l.hostNewBookingRequests,
          trailing: TextButton(
            onPressed: () => widget.onGo(HostPage.bookings),
            child: Text(l.seeAll),
          ),
          child: pending.isEmpty
              ? DashEmpty(
                  icon: Icons.inbox_outlined,
                  title: l.hostNoNewRequests,
                  message: l.hostAllCaughtUp,
                )
              : Column(
                  children: [
                    for (final b in pending.take(4))
                      BookingRequestTile(booking: b, onChanged: _reload),
                  ],
                ),
        );

        final reviewsCard = DashCard(
          title: l.hostLatestReviews,
          trailing: TextButton(
            onPressed: () => widget.onGo(HostPage.reviews),
            child: Text(l.seeAll),
          ),
          child: d.reviews.isEmpty
              ? DashEmpty(
                  icon: Icons.rate_review_outlined,
                  title: l.hostNoReviewsYet,
                  message: l.hostReviewsWillShow,
                )
              : Column(
                  children: [
                    for (final r in d.reviews.take(3))
                      ReviewTile(review: r, compact: true, onChanged: _reload),
                  ],
                ),
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final s in stats) SizedBox(width: tileW, child: s),
              ],
            ),
            if (needFix.isNotEmpty) ...[
              const SizedBox(height: gap),
              _AttentionBanner(
                places: needFix,
                onFix: (p) => widget.onGo(HostPage.newListing, editing: p),
              ),
            ],
            const SizedBox(height: 24),
            if (twoColumns)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: requestsCard),
                  const SizedBox(width: gap),
                  Expanded(flex: 2, child: reviewsCard),
                ],
              )
            else ...[
              requestsCard,
              const SizedBox(height: gap),
              reviewsCard,
            ],
          ],
        );
      },
    );
  }
}

/// Rejected listings that the host should fix and send again.
class _AttentionBanner extends StatelessWidget {
  final List<HostPlace> places;
  final ValueChanged<HostPlace> onFix;
  const _AttentionBanner({required this.places, required this.onFix});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0x14C0392B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x55C0392B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline, color: Color(0xFFC0392B)),
              const SizedBox(width: 8),
              Text(
                l.hostNeedsAttention,
                style: GoogleFonts.workSans(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF9B2C20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final p in places)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Text(
                    p.rejectReason == null
                        ? l.hostListingNotApproved(p.name)
                        : l.hostListingNotApprovedReason(
                            p.name,
                            p.rejectReason!,
                          ),
                    style: GoogleFonts.workSans(fontSize: 13),
                  ),
                  TextButton(
                    onPressed: () => onFix(p),
                    child: Text(l.hostFixAndResend),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
