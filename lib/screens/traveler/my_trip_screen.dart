import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/bookings_repository.dart';
import '../../models/booking.dart';
import '../../theme/app_colors.dart';
import 'write_review_screen.dart';

/// "My trips" tab — the traveler's booking requests (Figma "my trip").
///
/// Upcoming: waiting for host (with progress steps + cancel) or confirmed
/// (directions + call host; on the trip day also "Finish trip").
/// Past: completed or finished trips get "Write a review".
class MyTripScreen extends StatefulWidget {
  const MyTripScreen({super.key});

  @override
  State<MyTripScreen> createState() => _MyTripScreenState();
}

class _MyTripScreenState extends State<MyTripScreen> {
  static const double _side = 20;
  static const double _gap = 12;

  late Future<List<Booking>> _future;
  bool _showPast = false;

  @override
  void initState() {
    super.initState();
    _future = BookingsRepository.mine();
  }

  Future<void> _reload() async {
    final f = BookingsRepository.mine();
    setState(() {
      _future = f;
    });
    await f;
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _cancel(Booking b) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel this request?'),
        content: Text('${b.placeName ?? 'This place'} · ${_dateLabel(b.date)}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancel request'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await BookingsRepository.cancel(b.id);
      if (!mounted) return;
      _showMessage('Request cancelled.');
      _reload();
    } on PostgrestException catch (e) {
      if (mounted) _showMessage(e.message);
    }
  }

  Future<void> _directions(Booking b) async {
    if (b.latitude == null || b.longitude == null) {
      _showMessage('No location set for this place yet.');
      return;
    }
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${b.latitude},${b.longitude}',
    );
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) &&
        mounted) {
      _showMessage('Could not open Google Maps.');
    }
  }

  Future<void> _callHost(Booking b) async {
    final phone = b.hostPhone?.replaceAll(' ', '');
    if (phone == null || phone.isEmpty) {
      _showMessage("The host hasn't added a phone number yet.");
      return;
    }
    if (!await launchUrl(Uri.parse('tel:$phone')) && mounted) {
      _showMessage('Could not open the phone app.');
    }
  }

  Future<void> _finishTrip(Booking b) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Finish this trip?'),
        content: Text(
          '${b.placeName ?? 'This place'} · ${_dateLabel(b.date)}\n'
          'You can then write a review.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Not yet'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Finish trip'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await BookingsRepository.finishTrip(b.id);
      if (!mounted) return;
      setState(() => _showPast = true);
      _reload();
      _writeReview(b);
    } on PostgrestException catch (e) {
      if (mounted) _showMessage(e.message);
    }
  }

  void _writeReview(Booking b) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WriteReviewScreen(
          placeId: b.placeId,
          placeName: b.placeName ?? 'This place',
          photoUrl: b.placePhotoUrl,
          visitLabel: _dateLabel(b.date),
          verified: b.status == 'accepted',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(_side, 24, _side, 16),
                  child: Text(
                    'My trips',
                    style: GoogleFonts.fraunces(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: ink,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _side),
                  child: Row(
                    children: [
                      _TabPill(
                        label: 'Upcoming',
                        active: !_showPast,
                        onTap: () => setState(() => _showPast = false),
                      ),
                      const SizedBox(width: 9),
                      _TabPill(
                        label: 'Past',
                        active: _showPast,
                        onTap: () => setState(() => _showPast = true),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(child: _list(ink)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _list(Color ink) {
    return FutureBuilder<List<Booking>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          final e = snapshot.error;
          return _Empty(
            text: e is PostgrestException ? e.message : 'Error: $e',
            onRefresh: _reload,
          );
        }
        final all = snapshot.data ?? [];
        final upcoming =
            all
                .where(
                  (b) =>
                      !b.isPast &&
                      !b.isFinished &&
                      (b.isPending || b.status == 'accepted'),
                )
                .toList()
              ..sort((a, b) => a.date.compareTo(b.date)); // soonest first
        final past = all.where((b) => !upcoming.contains(b)).toList();
        final items = _showPast ? past : upcoming;

        if (items.isEmpty) {
          return _Empty(
            text: _showPast
                ? 'No past trips yet.'
                : 'No upcoming trips.\nOpen a place and tap "Request to book".',
            onRefresh: _reload,
          );
        }
        return RefreshIndicator(
          onRefresh: _reload,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(_side, 0, _side, 20),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: _gap),
            itemBuilder: (context, i) => _TripCard(
              booking: items[i],
              ink: ink,
              onCancel: () => _cancel(items[i]),
              onDirections: () => _directions(items[i]),
              onCallHost: () => _callHost(items[i]),
              onFinish: () => _finishTrip(items[i]),
              onReview: () => _writeReview(items[i]),
            ),
          ),
        );
      },
    );
  }
}

// ======================================================================
// Helpers
// ======================================================================

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// "Wed 21 Oct"
String _dateLabel(DateTime d) =>
    '${_weekdays[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

/// "Today, 1:37 PM" or "21 Oct, 1:37 PM"
String _sentLabel(DateTime utc) {
  final d = utc.toLocal();
  final now = DateTime.now();
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final time =
      '$h:${d.minute.toString().padLeft(2, '0')} ${d.hour < 12 ? 'AM' : 'PM'}';
  final sameDay =
      d.year == now.year && d.month == now.month && d.day == now.day;
  return '${sameDay ? 'Today' : '${d.day} ${_months[d.month - 1]}'}, $time';
}

String _money(num v) => v == v.roundToDouble()
    ? '\$${v.toStringAsFixed(0)}'
    : '\$${v.toStringAsFixed(2)}';

// ======================================================================
// Widgets
// ======================================================================

class _TabPill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: active,
      child: Material(
        color: active ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            alignment: Alignment.center,
            child: Text(
              label,
              style: GoogleFonts.workSans(
                fontSize: 16,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: active ? Colors.white : AppColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final String text;
  final Future<void> Function() onRefresh;
  const _Empty({required this.text, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    // Still pull-to-refresh, even when empty.
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        padding: const EdgeInsets.all(40),
        children: [
          const SizedBox(height: 60),
          Text(text, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String text;
  final Color color;
  const _StatusPill(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 1),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: GoogleFonts.workSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 20 / 12,
          color: AppColors.ink,
        ),
      ),
    );
  }
}

class _SmallButton extends StatelessWidget {
  final String label;
  final bool filled;
  final IconData? icon;
  final VoidCallback onTap;
  const _SmallButton({
    required this.label,
    required this.onTap,
    this.filled = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : AppColors.ink;
    return Material(
      color: filled ? AppColors.saffron400 : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: AppColors.saffron400),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          // Visual height ~20 like Figma, but a taller tap target.
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 13, color: fg),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: GoogleFonts.workSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final Booking booking;
  final Color ink;
  final VoidCallback onCancel;
  final VoidCallback onDirections;
  final VoidCallback onCallHost;
  final VoidCallback onFinish;
  final VoidCallback onReview;

  const _TripCard({
    required this.booking,
    required this.ink,
    required this.onCancel,
    required this.onDirections,
    required this.onCallHost,
    required this.onFinish,
    required this.onReview,
  });

  static const _waiting = Color(0x80D9840A); // saffron 50%
  static const _grey = Color(0x33757575);
  static const _red = Color(0x59C0392B);

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Status pill text + color.
    final (String label, Color color) = switch (b.status) {
      'pending' => ('Waiting for host', _waiting),
      'accepted' when b.isPast || b.isFinished => ('Completed', _waiting),
      'accepted' => ('Confirmed', AppColors.successBg),
      'declined' => ('Declined', _red),
      _ => ('Cancelled', _grey),
    };

    // "Wed 21 Oct · 3 people · $54"
    final details = [
      _dateLabel(b.date),
      '${b.people} ${b.people == 1 ? 'person' : 'people'}',
      if (b.price != null) _money(b.price! * b.people),
    ].join(' · ');

    final showSteps = b.isPending && !b.isPast;
    final done = b.isPast || b.isFinished;
    final confirmed = b.status == 'accepted' && !done;
    final completed = b.status == 'accepted' && done;

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 10, 12, 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      b.placeName ?? 'Place',
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 20 / 16,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      details,
                      style: GoogleFonts.workSans(fontSize: 12, color: ink),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: _StatusPill(label, color),
              ),
            ],
          ),
          if (b.status == 'declined' && (b.declineReason ?? '').isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              'Host: ${b.declineReason}',
              style: GoogleFonts.workSans(fontSize: 12, color: ink),
            ),
          ],
          if (showSteps) ...[
            const SizedBox(height: 10),
            _Steps(sentAt: b.createdAt),
            const SizedBox(height: 12),
            _SmallButton(label: 'Cancel request', onTap: onCancel),
          ],
          if (confirmed) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _SmallButton(
                  label: 'Directions',
                  filled: true,
                  onTap: onDirections,
                ),
                _SmallButton(label: 'Call host', onTap: onCallHost),
                // Only on the trip day (the database checks this too).
                if (b.isToday)
                  _SmallButton(
                    label: 'Finish trip',
                    icon: Icons.check,
                    onTap: onFinish,
                  ),
              ],
            ),
          ],
          if (completed) ...[
            const SizedBox(height: 12),
            _SmallButton(
              label: 'Write a review',
              icon: Icons.star,
              filled: true,
              onTap: onReview,
            ),
          ],
        ],
      ),
    );
  }
}

/// The 3-step box: Request sent → Host is reviewing → Confirmed.
class _Steps extends StatelessWidget {
  final DateTime sentAt;
  const _Steps({required this.sentAt});

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.saffron400),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          _Step(
            circle: Container(
              decoration: const BoxDecoration(
                color: AppColors.successBg,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                'assets/icons/check.svg',
                width: 12,
                height: 12,
              ),
            ),
            title: 'Request sent',
            subtitle: _sentLabel(sentAt),
            ink: ink,
          ),
          const SizedBox(height: 10),
          _Step(
            circle: _numberCircle('2', AppColors.saffron400, Colors.white),
            title: 'Host is reviewing',
            subtitle: 'Usually replies within a day',
            ink: ink,
          ),
          const SizedBox(height: 10),
          _Step(
            circle: _numberCircle(
              '3',
              const Color(0x80D9840A),
              Colors.black.withValues(alpha: 0.5),
            ),
            title: 'Confirmed',
            // No push notifications in v1 — the host reaches out directly.
            subtitle: 'The host will contact you',
            ink: ink,
          ),
        ],
      ),
    );
  }

  static Widget _numberCircle(String n, Color bg, Color fg) => Container(
    decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
    alignment: Alignment.center,
    child: Text(
      n,
      style: GoogleFonts.workSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: fg,
      ),
    ),
  );
}

class _Step extends StatelessWidget {
  final Widget circle;
  final String title;
  final String subtitle;
  final Color ink;
  const _Step({
    required this.circle,
    required this.title,
    required this.subtitle,
    required this.ink,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 22, height: 22, child: circle),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.workSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ink,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.workSans(fontSize: 12, color: ink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
