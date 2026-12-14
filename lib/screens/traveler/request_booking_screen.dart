import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/bookings_repository.dart';
import '../../theme/app_colors.dart';

/// "Request to book" — matches the "request book" frame in Figma.
///
/// Opened from the place screen. The traveler picks a date and the number of
/// people, leaves their contact, and sends a request. Nothing is paid; the
/// host accepts or declines and then contacts the traveler directly.
///
/// Bookings are date only (no start time) — see CLAUDE.md. The database
/// checks the real rules (date not in the past, people <= max_people,
/// place bookable) and its error message is shown in a SnackBar.
class RequestBookingScreen extends StatefulWidget {
  final int placeId;
  final String placeName;
  final String? photoUrl;
  final String? subtitle; // e.g. host or area name
  final num? price; // per person; null = host hasn't set a price
  final int maxPeople;

  const RequestBookingScreen({
    super.key,
    required this.placeId,
    required this.placeName,
    this.price,
    this.photoUrl,
    this.subtitle,
    this.maxPeople = 20,
  });

  @override
  State<RequestBookingScreen> createState() => _RequestBookingScreenState();
}

class _RequestBookingScreenState extends State<RequestBookingScreen> {
  static const double _side = 20;
  static const double _gap = 16;
  static const int _daysToShow = 30;

  late DateTime _date;
  int _people = 1;
  bool _sending = false;

  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    _date = _today;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  /// The bookings table has one `message` field, so the contact details go
  /// at the top of it for the host to read.
  String _buildMessage() {
    final lines = <String>[
      'Name: ${_nameCtrl.text.trim()}',
      'Phone: ${_phoneCtrl.text.trim()}',
    ];
    final note = _noteCtrl.text.trim();
    if (note.isNotEmpty) lines.add('\n$note');
    return lines.join('\n');
  }

  Future<void> _send() async {
    // Friendly hints only — the database still checks the real rules.
    if (_nameCtrl.text.trim().isEmpty || _phoneCtrl.text.trim().isEmpty) {
      _showMessage('Please add your name and phone so the host can reach you.');
      return;
    }
    setState(() => _sending = true);
    try {
      await BookingsRepository.request(
        placeId: widget.placeId,
        date: _date,
        people: _people,
        message: _buildMessage(),
      );
      if (!mounted) return;
      _showMessage('Request sent! The host will reply, usually within a day.');
      Navigator.of(context).pop(true);
    } on PostgrestException catch (e) {
      if (mounted) _showMessage(e.message);
    } catch (e) {
      if (mounted) _showMessage('Could not send request: $e');
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final card = isDark ? AppColors.darkSurface : Colors.white;
    final price = widget.price;
    final total = (price ?? 0) * _people;

    return Scaffold(
      // Fixed footer, like the place screen.
      bottomNavigationBar: Material(
        color: card,
        elevation: 8,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(_side, 12, _side, 12),
            child: SizedBox(
              height: 44,
              child: ElevatedButton(
                onPressed: _sending ? null : _send,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.saffron400,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: _sending
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Send request',
                        style: GoogleFonts.workSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(_side, 12, _side, _gap),
              children: [
                // ---- Header ----
                Row(
                  children: [
                    Semantics(
                      button: true,
                      label: 'Back',
                      child: InkResponse(
                        onTap: () => Navigator.of(context).maybePop(),
                        child: Container(
                          width: 38,
                          height: 38,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: card,
                            shape: BoxShape.circle,
                          ),
                          child: Transform.flip(
                            flipX: true,
                            child: SvgPicture.asset(
                              'assets/icons/arrow_back_dark.svg',
                              width: 19,
                              height: 19,
                              colorFilter: ColorFilter.mode(
                                ink,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: _gap),
                    Expanded(
                      child: Text(
                        'Request to book',
                        style: GoogleFonts.fraunces(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: ink,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ---- Place summary ----
                _PlaceSummary(
                  name: widget.placeName,
                  photoUrl: widget.photoUrl,
                  line:
                      '${widget.subtitle != null ? '${widget.subtitle} · ' : ''}'
                      '${price == null ? 'Price: ask the host' : '${_money(price)} / person'}',
                  card: card,
                  ink: ink,
                ),
                const SizedBox(height: 20),

                // ---- Date ----
                _Label('Pick a date', ink: ink),
                const SizedBox(height: 12),
                _DateStrip(
                  firstDay: _today,
                  days: _daysToShow,
                  selected: _date,
                  card: card,
                  ink: ink,
                  onPick: (d) => setState(() => _date = d),
                ),
                const SizedBox(height: 20),

                // ---- Guests ----
                _Label('Guests', ink: ink),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'People',
                          style: GoogleFonts.workSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),
                      ),
                      _StepButton(
                        icon: Icons.remove,
                        label: 'Fewer people',
                        onTap: _people > 1
                            ? () => setState(() => _people--)
                            : null,
                      ),
                      SizedBox(
                        width: 36,
                        child: Text(
                          '$_people',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.workSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),
                      ),
                      _StepButton(
                        icon: Icons.add,
                        label: 'More people',
                        onTap: _people < widget.maxPeople
                            ? () => setState(() => _people++)
                            : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ---- Contact ----
                _Label('Your contact', ink: ink),
                const SizedBox(height: 8),
                _Field(
                  controller: _nameCtrl,
                  hint: 'Your name',
                  card: card,
                  ink: ink,
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 8),
                _Field(
                  controller: _phoneCtrl,
                  hint: 'Phone, e.g. +855 12 000 000',
                  card: card,
                  ink: ink,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 8),
                _Field(
                  controller: _noteCtrl,
                  hint: 'Note for the host',
                  card: card,
                  ink: ink,
                  maxLines: 3,
                  maxLength: 400, // the whole message must stay under 500
                ),
                const SizedBox(height: 8),

                // ---- Price breakdown (only when the host set a price) ----
                if (price == null)
                  Text(
                    'This listing has no price yet. Agree on the price with '
                    'the host by phone or email.',
                    style: TextStyle(color: ink.withValues(alpha: 0.7)),
                  )
                else
                  Container(
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        _PriceRow(
                          '${_money(price)} x $_people '
                          '${_people == 1 ? 'person' : 'people'}',
                          _money(total, cents: true),
                          ink: ink,
                        ),
                        _PriceRow('Service fee', '\$0.00', ink: ink),
                        const SizedBox(height: 6),
                        _PriceRow(
                          'Total',
                          _money(total, cents: true),
                          ink: ink,
                          big: true,
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 10),

                // ---- Info note ----
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.saffron400.withValues(alpha: 0.5),
                    border: Border.all(color: AppColors.saffron400),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Nothing is charged now. The host has to accept first, '
                    'usually within a day. You pay the host directly.',
                    style: GoogleFonts.workSans(
                      fontSize: 12,
                      color: AppColors.ink.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// $18 or $18.50; with cents: true always two decimals ($54.00).
String _money(num value, {bool cents = false}) {
  if (cents || value != value.roundToDouble()) {
    return '\$${value.toStringAsFixed(2)}';
  }
  return '\$${value.toStringAsFixed(0)}';
}

// ======================================================================
// Small building blocks
// ======================================================================

class _Label extends StatelessWidget {
  final String text;
  final Color ink;
  const _Label(this.text, {required this.ink});

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: GoogleFonts.workSans(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: ink,
    ),
  );
}

class _PlaceSummary extends StatelessWidget {
  final String name;
  final String? photoUrl;
  final String line;
  final Color card;
  final Color ink;
  const _PlaceSummary({
    required this.name,
    required this.photoUrl,
    required this.line,
    required this.card,
    required this.ink,
  });

  @override
  Widget build(BuildContext context) {
    const fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.saffron600, AppColors.saffron300],
        ),
      ),
    );
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 60,
              height: 60,
              child: (photoUrl == null || photoUrl!.isEmpty)
                  ? fallback
                  : Image.network(
                      photoUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => fallback,
                    ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.workSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
                Text(
                  line,
                  style: GoogleFonts.workSans(fontSize: 12, color: ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Five day tiles fill the width; scroll sideways for later dates.
class _DateStrip extends StatelessWidget {
  final DateTime firstDay;
  final int days;
  final DateTime selected;
  final Color card;
  final Color ink;
  final ValueChanged<DateTime> onPick;
  const _DateStrip({
    required this.firstDay,
    required this.days,
    required this.selected,
    required this.card,
    required this.ink,
    required this.onPick,
  });

  static const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tile = (constraints.maxWidth - _gap * 4) / 5;
        return SizedBox(
          height: tile.clamp(56.0, 80.0),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days,
            separatorBuilder: (_, _) => const SizedBox(width: _gap),
            itemBuilder: (context, i) {
              // DateTime(y, m, d + i) handles month ends correctly.
              final day = DateTime(
                firstDay.year,
                firstDay.month,
                firstDay.day + i,
              );
              final isSelected = day == selected;
              final fg = isSelected ? Colors.white : ink;
              return Semantics(
                button: true,
                selected: isSelected,
                child: Material(
                  color: isSelected ? AppColors.saffron400 : card,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => onPick(day),
                    child: SizedBox(
                      width: tile,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _weekdays[day.weekday - 1],
                            style: GoogleFonts.workSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: fg,
                            ),
                          ),
                          Text(
                            '${day.day}',
                            style: GoogleFonts.workSans(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: fg,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _StepButton({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = onTap == null
        ? AppColors.saffron400.withValues(alpha: 0.35)
        : AppColors.saffron400;
    return Semantics(
      button: true,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 20,
        child: Padding(
          // 22px circle with a larger tap area around it.
          padding: const EdgeInsets.all(8),
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color),
            ),
            child: Icon(icon, size: 14, color: color),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final Color card;
  final Color ink;
  final int maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  const _Field({
    required this.controller,
    required this.hint,
    required this.card,
    required this.ink,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      minLines: 1,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      style: GoogleFonts.workSans(fontSize: 12, color: ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.workSans(
          fontSize: 12,
          color: ink.withValues(alpha: 0.5),
        ),
        counterText: '',
        filled: true,
        fillColor: card,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.saffron400),
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String left;
  final String right;
  final Color ink;
  final bool big;
  const _PriceRow(this.left, this.right, {required this.ink, this.big = false});

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.workSans(
      fontSize: big ? 20 : 12,
      fontWeight: big ? FontWeight.w600 : FontWeight.w400,
      color: ink,
      height: big ? 1.2 : 1.7,
    );
    return Row(
      children: [
        Expanded(child: Text(left, style: style)),
        Text(right, style: style),
      ],
    );
  }
}
