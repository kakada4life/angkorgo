import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/bookings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/booking.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Booking inbox: accept or decline requests. No in-app chat in v1 —
/// the traveler's name and phone are in their message.
class HostBookingsPage extends StatefulWidget {
  final VoidCallback? onChanged; // e.g. refresh the sidebar badge
  const HostBookingsPage({super.key, this.onChanged});

  @override
  State<HostBookingsPage> createState() => _HostBookingsPageState();
}

enum _Filter { pending, upcoming, past }

class _HostBookingsPageState extends State<HostBookingsPage> {
  late Future<List<Booking>> _future;
  _Filter _filter = _Filter.pending;

  @override
  void initState() {
    super.initState();
    _future = BookingsRepository.forMyPlaces();
  }

  void _reload() {
    setState(() {
      _future = BookingsRepository.forMyPlaces();
    });
    widget.onChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(
          title: l.hostBookingRequests,
          subtitle: l.hostBookingsSubtitle,
          actions: [
            DashButton(
              label: l.refresh,
              icon: Icons.refresh,
              outlined: true,
              onPressed: _reload,
            ),
          ],
        ),
        SegmentedButton<_Filter>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(value: _Filter.pending, label: Text(l.hostFilterNew)),
            ButtonSegment(
              value: _Filter.upcoming,
              label: Text(l.hostFilterUpcoming),
            ),
            ButtonSegment(value: _Filter.past, label: Text(l.hostFilterPast)),
          ],
          selected: {_filter},
          onSelectionChanged: (s) => setState(() => _filter = s.first),
          style: SegmentedButton.styleFrom(
            selectedBackgroundColor: AppColors.saffron400,
            selectedForegroundColor: Colors.white,
            side: const BorderSide(color: AppColors.saffron400),
          ),
        ),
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
                  title: l.hostCouldNotLoadBookings,
                  message: '${snap.error}',
                ),
              );
            }
            final all = snap.data!;
            final list = switch (_filter) {
              _Filter.pending =>
                all.where((b) => b.isPending && !b.isPast).toList(),
              _Filter.upcoming =>
                all.where((b) => b.status == 'accepted' && !b.isPast).toList(),
              _Filter.past =>
                all
                    .where(
                      (b) =>
                          b.isPast ||
                          b.status == 'declined' ||
                          b.status == 'cancelled',
                    )
                    .toList()
                    .reversed
                    .toList(),
            };
            if (list.isEmpty) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.inbox_outlined,
                  title: switch (_filter) {
                    _Filter.pending => l.hostNoNewRequests,
                    _Filter.upcoming => l.hostNoUpcomingBookings,
                    _Filter.past => l.hostNothingHereYet,
                  },
                ),
              );
            }
            return DashCard(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                children: [
                  for (var i = 0; i < list.length; i++) ...[
                    if (i > 0) const Divider(height: 1, color: AppColors.line),
                    BookingRequestTile(booking: list[i], onChanged: _reload),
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

/// One booking with Accept / Decline buttons (when still pending).
/// Also used on the host home page.
class BookingRequestTile extends StatefulWidget {
  final Booking booking;
  final VoidCallback onChanged;
  const BookingRequestTile({
    super.key,
    required this.booking,
    required this.onChanged,
  });

  @override
  State<BookingRequestTile> createState() => _BookingRequestTileState();
}

class _BookingRequestTileState extends State<BookingRequestTile> {
  bool _busy = false;

  Future<void> _accept() async {
    setState(() => _busy = true);
    try {
      await BookingsRepository.accept(widget.booking.id);
      if (!mounted) return;
      showDashMessage(
        context,
        AppLocalizations.of(context).hostBookingAccepted,
      );
      widget.onChanged();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _decline() async {
    final reason = TextEditingController();
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.hostDeclineQuestion),
        content: SizedBox(
          width: 420,
          child: DashField(
            controller: reason,
            label: l.hostDeclineReasonLabel,
            hint: l.hostDeclineReasonHint,
            maxLines: 3,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.back),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.hostDecline),
          ),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _busy = true);
    try {
      await BookingsRepository.decline(widget.booking.id, reason.text);
      if (!mounted) return;
      showDashMessage(context, l.hostRequestDeclined);
      widget.onChanged();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final l = AppLocalizations.of(context);
    final ink = dashInk(context);
    final status = b.status == 'accepted' && b.isPast ? 'completed' : b.status;
    final total = b.price == null ? null : b.price! * b.people;
    final canAnswer = b.isPending && !b.isPast;

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: [
            Text(
              b.placeName ?? l.hostListingFallback,
              style: GoogleFonts.workSans(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: ink,
              ),
            ),
            StatusChip(status),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          [
            dashDate(b.date),
            l.peopleCount(b.people),
            if (total != null) dashMoney(total),
          ].join('  ·  '),
          style: GoogleFonts.workSans(
            fontSize: 13,
            color: ink.withValues(alpha: 0.75),
          ),
        ),
        if ((b.message ?? '').isNotEmpty) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SelectableText(
              b.message!,
              style: GoogleFonts.workSans(fontSize: 13, color: ink),
            ),
          ),
        ],
        if (b.status == 'declined' && (b.declineReason ?? '').isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              l.hostYourReason(b.declineReason!),
              style: GoogleFonts.workSans(
                fontSize: 12,
                color: ink.withValues(alpha: 0.6),
              ),
            ),
          ),
      ],
    );

    final buttons = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        DashButton(
          label: l.hostDecline,
          outlined: true,
          danger: true,
          onPressed: _busy ? null : _decline,
        ),
        DashButton(
          label: l.hostAccept,
          icon: Icons.check,
          busy: _busy,
          onPressed: _accept,
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: LayoutBuilder(
        builder: (context, c) {
          // Buttons on the right when there is room, below when narrow.
          if (!canAnswer) return info;
          if (c.maxWidth < 560) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [info, const SizedBox(height: 10), buttons],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: info),
              const SizedBox(width: 16),
              buttons,
            ],
          );
        },
      ),
    );
  }
}
