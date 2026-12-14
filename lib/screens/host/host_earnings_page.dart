import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/bookings_repository.dart';
import '../../models/booking.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Earnings estimate (Figma "payout"). Version 1 has NO payments or bank
/// accounts: travelers pay the host directly. This page only adds up
/// price × people so hosts can see how they're doing. A booking counts as
/// earned once the trip is finished (traveler tapped "Finish trip", or the
/// date has passed); accepted trips still to come are shown separately.
class HostEarningsPage extends StatefulWidget {
  const HostEarningsPage({super.key});

  @override
  State<HostEarningsPage> createState() => _HostEarningsPageState();
}

class _HostEarningsPageState extends State<HostEarningsPage> {
  late final Future<List<Booking>> _future = BookingsRepository.forMyPlaces(
    status: 'accepted',
  );

  num _value(Booking b) => (b.price ?? 0) * b.people;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DashPageHeader(
          title: 'Earnings',
          subtitle: 'An estimate from your finished trips.',
        ),
        const _InfoBanner(),
        const SizedBox(height: 16),
        FutureBuilder<List<Booking>>(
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
                  title: "Couldn't load earnings",
                  message: '${snap.error}',
                ),
              );
            }
            return _body(snap.data!);
          },
        ),
      ],
    );
  }

  Widget _body(List<Booking> accepted) {
    final now = DateTime.now();
    final completed = accepted.where((b) => b.isCompleted).toList();
    final upcoming = accepted.where((b) => !b.isCompleted).toList();
    num sum(Iterable<Booking> list) =>
        list.fold<num>(0, (s, b) => s + _value(b));
    final thisMonth = completed.where(
      (b) => b.date.year == now.year && b.date.month == now.month,
    );

    // Last 6 months, oldest first.
    final months = List.generate(
      6,
      (i) => DateTime(now.year, now.month - 5 + i),
    );
    final perMonth = [
      for (final m in months)
        sum(
          completed.where(
            (b) => b.date.year == m.year && b.date.month == m.month,
          ),
        ),
    ];

    // Per listing.
    final perPlace = <String, (num, int)>{};
    for (final b in completed) {
      final key = b.placeName ?? 'Listing';
      final (total, count) = perPlace[key] ?? (0, 0);
      perPlace[key] = (total + _value(b), count + 1);
    }
    final placeRows = perPlace.entries.toList()
      ..sort((a, b) => b.value.$1.compareTo(a.value.$1));

    // Every accepted booking, newest trip first, for the money list.
    final allTrips = [...accepted]..sort((a, b) => b.date.compareTo(a.date));
    final noPrice = accepted.where((b) => b.price == null).length;

    return LayoutBuilder(
      builder: (context, c) {
        const gap = 16.0;
        final cols = c.maxWidth >= 1000 ? 4 : (c.maxWidth >= 560 ? 2 : 1);
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        final tiles = [
          StatTile(
            label: 'Earned so far',
            value: dashMoney(sum(completed)),
            hint: '${completed.length} finished trips',
            icon: Icons.savings_outlined,
            color: AppColors.success,
          ),
          StatTile(
            label: 'Coming up',
            value: dashMoney(sum(upcoming)),
            hint: '${upcoming.length} accepted, not finished yet',
            icon: Icons.event_available_outlined,
          ),
          StatTile(
            label: 'This month',
            value: dashMoney(sum(thisMonth)),
            hint: dashMonth(now),
            icon: Icons.calendar_month_outlined,
            color: AppColors.seaside,
          ),
          StatTile(
            label: 'Guests hosted',
            value: '${completed.fold<int>(0, (s, b) => s + b.people)}',
            icon: Icons.groups_outlined,
            color: AppColors.cityNeon,
          ),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (noPrice > 0) ...[
              _NoPriceBanner(count: noPrice),
              const SizedBox(height: gap),
            ],
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [for (final t in tiles) SizedBox(width: w, child: t)],
            ),
            const SizedBox(height: 24),
            DashCard(
              title: 'Last 6 months',
              child: _BarChart(
                labels: [for (final m in months) dashMonth(m).substring(0, 3)],
                values: perMonth,
              ),
            ),
            const SizedBox(height: 16),
            DashCard(
              title: 'By listing',
              child: placeRows.isEmpty
                  ? const DashEmpty(
                      icon: Icons.payments_outlined,
                      title: 'No finished trips yet',
                      message: 'Earnings show here once a trip is finished.',
                    )
                  : Column(
                      children: [
                        for (final e in placeRows)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(
                              Icons.storefront_outlined,
                              color: AppColors.saffron400,
                            ),
                            title: Text(e.key),
                            subtitle: Text(
                              '${e.value.$2} booking${e.value.$2 == 1 ? '' : 's'}',
                            ),
                            trailing: Text(
                              dashMoney(e.value.$1),
                              style: GoogleFonts.workSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
            const SizedBox(height: 16),
            DashCard(
              title: 'Money per booking',
              child: allTrips.isEmpty
                  ? const DashEmpty(
                      icon: Icons.receipt_long_outlined,
                      title: 'No accepted bookings yet',
                      message: 'Accept a booking request and it shows up here.',
                    )
                  : Column(
                      children: [for (final b in allTrips) _BookingMoneyRow(b)],
                    ),
            ),
          ],
        );
      },
    );
  }
}

/// One accepted booking: where, when, how many people, and how much.
/// "Earned" once the traveler taps Finish trip (or the date has passed).
class _BookingMoneyRow extends StatelessWidget {
  final Booking b;
  const _BookingMoneyRow(this.b);

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    final people = '${b.people} ${b.people == 1 ? 'person' : 'people'}';
    final detail = b.price == null
        ? '${dashDate(b.date)} · $people · no price set'
        : '${dashDate(b.date)} · $people × ${dashMoney(b.price!)}';
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        b.isCompleted ? Icons.check_circle_outline : Icons.schedule,
        color: b.isCompleted ? AppColors.success : AppColors.saffron400,
      ),
      title: Text(b.placeName ?? 'Listing'),
      subtitle: Text(detail),
      trailing: Wrap(
        spacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusChip(b.isCompleted ? 'earned' : 'upcoming'),
          Text(
            b.price == null ? '—' : dashMoney(b.price! * b.people),
            style: GoogleFonts.workSans(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: b.isCompleted ? ink : ink.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// Warns when bookings count as \$0 because the listing has no price.
class _NoPriceBanner extends StatelessWidget {
  final int count;
  const _NoPriceBanner({required this.count});

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFC0392B);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: red.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: red.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: red),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$count booking${count == 1 ? '' : 's'} count as \$0 because the '
              'listing has no price. Open Listings → Edit and fill in '
              '"Price per person" (the listing goes back to admin review).',
              style: GoogleFonts.workSans(fontSize: 13, color: red),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.saffron50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.saffron200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: AppColors.saffron600),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Travelers pay you directly — AngkorGo does not handle money '
              'yet, so there are no payouts and we never ask for bank '
              'details. In-app payouts are planned for version 2.',
              style: GoogleFonts.workSans(fontSize: 13, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simple bar chart made from containers (no chart package needed).
class _BarChart extends StatelessWidget {
  final List<String> labels;
  final List<num> values;
  const _BarChart({required this.labels, required this.values});

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    final max = values.fold<num>(0, (m, v) => v > m ? v : m);
    const chartHeight = 160.0;
    return SizedBox(
      height: chartHeight + 44,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < values.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      values[i] == 0 ? '' : dashMoney(values[i]),
                      style: GoogleFonts.workSans(fontSize: 11, color: ink),
                    ),
                    const SizedBox(height: 4),
                    Tooltip(
                      message: '${labels[i]}: ${dashMoney(values[i])}',
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: max == 0
                            ? 4
                            : (values[i] / max * chartHeight)
                                  .clamp(4, chartHeight)
                                  .toDouble(),
                        constraints: const BoxConstraints(maxWidth: 56),
                        decoration: BoxDecoration(
                          color: i == values.length - 1
                              ? AppColors.saffron400
                              : AppColors.saffron200,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      labels[i],
                      style: GoogleFonts.workSans(
                        fontSize: 12,
                        color: ink.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
