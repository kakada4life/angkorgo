import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../data/places_repository.dart';
import '../../data/saved_places_repository.dart';
import 'request_booking_screen.dart';

/// Shown when a user taps any place card. Matches the "place" frame in Figma.
///
/// Layout: the page scrolls (photo → info → about → host → reviews →
/// location) while the "From $18 · Request to book" footer stays fixed at
/// the bottom of the phone. Everything uses flexible widths, so it adapts to
/// small phones, big phones and tablets.
class PlaceDetailScreen extends StatefulWidget {
  final int placeId;
  final String name;
  final String subtitle;
  final String badge;
  final String? photoUrl;
  final double? latitude;
  final double? longitude;

  const PlaceDetailScreen({
    super.key,
    required this.placeId,
    required this.name,
    required this.subtitle,
    required this.badge,
    this.photoUrl,
    this.latitude,
    this.longitude,
  });

  @override
  State<PlaceDetailScreen> createState() => _PlaceDetailScreenState();
}

/// TODO(data): these values are not in the database yet. They are the sample
/// values from the Figma design so the screen looks complete. Replace each
/// one with real data when the matching repository exists
/// (places: price/hours/duration/area, profile: host, reviews_repository).
class _Demo {
  static const area = 'Siem Reap : Boat trip';
  static const todayHours = 'Open  3-7 pm';
  static const duration = '2 hours';
  static const hostName = 'kakada';
  static const hostInfo = '5 listings · replies within a day';
  static const rating = 4.8;
  static const reviewCount = 50;
  // Share of reviews for 5★, 4★, 3★, 2★, 1★ (0.0 – 1.0).
  static const ratingShares = [0.72, 0.39, 0.25, 0.0, 0.0];
  static const reviewer = 'Sophea M.';
  static const reviewDate = 'oct 2026';
  static const reviewText =
      'Calm, beautiful, and the guide knew every village by name. Go for the 5 PM slot.';
  static const reviewReply = 'Thank you Sophea — see you next season!';
  static const locationText = 'Chong Kneas port, Siem Reap · 15 min from town';
}

class _PlaceDetailScreenState extends State<PlaceDetailScreen> {
  bool? _isSaved; // null = still checking
  bool _toggling = false;
  bool _aboutExpanded = false;
  num? _price; // real price from the listing; null = not set by the host
  bool _priceLoaded = false;

  // Spacing rules from CLAUDE.md: side padding 20, gap 16.
  static const double _side = 20;
  static const double _gap = 16;

  @override
  void initState() {
    super.initState();
    SavedPlacesRepository.isSaved(widget.placeId).then((saved) {
      if (mounted) setState(() => _isSaved = saved);
    });
    PlacesRepository.fetchById(widget.placeId).then((p) {
      if (mounted) {
        setState(() {
          _price = p?.price;
          _priceLoaded = true;
        });
      }
    }, onError: (_) {});
  }

  AppLocalizations get _l => AppLocalizations.of(context);

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _toggleSave() async {
    if (_isSaved == null || _toggling) return;
    setState(() => _toggling = true);
    try {
      if (_isSaved!) {
        await SavedPlacesRepository.unsave(widget.placeId);
      } else {
        await SavedPlacesRepository.save(widget.placeId);
      }
      if (mounted) setState(() => _isSaved = !_isSaved!);
    } on PostgrestException catch (e) {
      if (mounted) _showMessage(e.message);
    } catch (e) {
      if (mounted) _showMessage(_l.placeCouldNotUpdate('$e'));
    } finally {
      if (mounted) setState(() => _toggling = false);
    }
  }

  Future<void> _openDirections() async {
    if (widget.latitude == null || widget.longitude == null) {
      _showMessage(_l.noLocationYet);
      return;
    }
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${widget.latitude},${widget.longitude}',
    );
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) _showMessage(_l.couldNotOpenMaps);
  }

  void _requestToBook() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RequestBookingScreen(
          placeId: widget.placeId,
          placeName: widget.name,
          photoUrl: widget.photoUrl,
          subtitle: _Demo.hostName,
          price: _price,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: bg,
      // The footer lives here, so it stays fixed while the body scrolls.
      bottomNavigationBar: _BookingFooter(
        price: _price,
        // No price yet → can't be booked (the database blocks it too).
        onBook: _priceLoaded && _price == null ? null : _requestToBook,
        isDark: isDark,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          // Photo is ~60% of the screen width, but never too short or tall.
          final heroHeight = (width * 0.6).clamp(200.0, 360.0);
          const sheetOverlap = 30.0; // cream sheet slides over the photo

          return SingleChildScrollView(
            child: Stack(
              children: [
                _HeroPhoto(url: widget.photoUrl, height: heroHeight),
                Padding(
                  padding: EdgeInsets.only(top: heroHeight - sheetOverlap),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    // On tablets keep the content a readable width.
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 600),
                        child: _content(isDark),
                      ),
                    ),
                  ),
                ),
                // Category badge sits on the photo, just above the sheet.
                Positioned(
                  left: _side,
                  top: heroHeight - sheetOverlap - 28,
                  child: _CategoryBadge(label: widget.badge),
                ),
                // Back + bookmark buttons on top of the photo.
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            tooltip: _l.back,
                            onPressed: () => Navigator.of(context).maybePop(),
                            icon: Transform.flip(
                              flipX: true,
                              child: SvgPicture.asset(
                                'assets/icons/arrow_back.svg',
                                width: 19,
                                height: 19,
                              ),
                            ),
                          ),
                          const Spacer(),
                          _BookmarkButton(
                            saved: _isSaved == true,
                            busy: _toggling,
                            onTap: _toggleSave,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _content(bool isDark) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final l = _l;
    final about = widget.subtitle.isNotEmpty
        ? widget.subtitle
        : l.placeNoDescription;

    return Padding(
      padding: const EdgeInsets.fromLTRB(_side, 14, _side, _gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---- Title ----
          Text(
            widget.name,
            style: GoogleFonts.fraunces(fontSize: 24, color: ink),
          ),
          Text(
            _Demo.area,
            style: GoogleFonts.workSans(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              color: ink.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 12),
          _RatingLine(ink: ink),
          const SizedBox(height: 12),

          // ---- Price / Today / Duration ----
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _InfoCard(
                    label: l.placePrice,
                    value: _price == null
                        ? l.askTheHost
                        : '${_money(_price!)} ${l.perPerson}',
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: _gap),
                Expanded(
                  child: _InfoCard(
                    label: l.placeToday,
                    value: _Demo.todayHours,
                    valueColor: AppColors.success,
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: _gap),
                Expanded(
                  child: _InfoCard(
                    label: l.placeDuration,
                    value: _Demo.duration,
                    isDark: isDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: _gap),

          // ---- About ----
          _SectionTitle(l.placeAbout, ink: ink),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => setState(() => _aboutExpanded = !_aboutExpanded),
            child: _AboutText(text: about, expanded: _aboutExpanded, ink: ink),
          ),
          const SizedBox(height: _gap),

          // ---- Hosted by ----
          _SectionTitle(l.placeHostedBy, ink: ink),
          const SizedBox(height: 8),
          _HostCard(isDark: isDark, ink: ink),
          const SizedBox(height: _gap),

          // ---- Reviews ----
          _SectionTitle(l.placeReviews, ink: ink),
          const SizedBox(height: 8),
          _RatingSummary(isDark: isDark, ink: ink),
          const SizedBox(height: 12),
          _ReviewCard(isDark: isDark, ink: ink),
          const SizedBox(height: 4),
          TextButton(
            onPressed: () => _showMessage(l.placeReviewsSoon),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              foregroundColor: AppColors.saffron400,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l.placeSeeAllReviews(_Demo.reviewCount),
                  style: GoogleFonts.workSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SvgPicture.asset(
                  'assets/icons/arrow_right.svg',
                  width: 24,
                  height: 24,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ---- Location ----
          _SectionTitle(l.placeLocation, ink: ink),
          const SizedBox(height: 8),
          _LocationBox(onTap: _openDirections),
          const SizedBox(height: 8),
          Text(
            _Demo.locationText,
            style: GoogleFonts.workSans(fontSize: 12, color: ink),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// Small building blocks used above
// ======================================================================

Color _cardColor(bool isDark) => isDark ? AppColors.darkSurface : Colors.white;

class _HeroPhoto extends StatelessWidget {
  final String? url;
  final double height;
  const _HeroPhoto({required this.url, required this.height});

  @override
  Widget build(BuildContext context) {
    const fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.saffron600, AppColors.saffron300],
        ),
      ),
    );
    return SizedBox(
      height: height,
      width: double.infinity,
      child: (url == null || url!.isEmpty)
          ? fallback
          : Image.network(
              url!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  final String label;
  const _CategoryBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.saffron400,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.workSans(fontSize: 12, color: Colors.white),
      ),
    );
  }
}

class _BookmarkButton extends StatelessWidget {
  final bool saved;
  final bool busy;
  final VoidCallback onTap;
  const _BookmarkButton({
    required this.saved,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: saved ? l.removeBookmark : l.bookmark,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: Padding(
          // Bigger tap area than the 30px circle.
          padding: const EdgeInsets.all(9),
          child: Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: AppColors.cream,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: busy
                ? const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : saved
                ? SvgPicture.asset(
                    'assets/icons/bookmark.svg',
                    width: 12,
                    height: 12,
                  )
                : const Icon(
                    Icons.bookmark_outline,
                    size: 14,
                    color: AppColors.star,
                  ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  final Color ink;
  const _SectionTitle(this.text, {required this.ink});

  @override
  Widget build(BuildContext context) =>
      Text(text, style: GoogleFonts.fraunces(fontSize: 16, color: ink));
}

class _Star extends StatelessWidget {
  final double size;
  const _Star({this.size = 9});

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset('assets/icons/star.svg', width: size, height: size);
}

class _RatingLine extends StatelessWidget {
  final Color ink;
  const _RatingLine({required this.ink});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final base = GoogleFonts.workSans(
      fontSize: 12,
      color: ink.withValues(alpha: 0.7),
    );
    return Row(
      children: [
        const _Star(size: 14),
        const SizedBox(width: 6),
        Flexible(
          child: Text.rich(
            TextSpan(
              style: base,
              children: [
                TextSpan(
                  text: '${_Demo.rating} ',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(
                  text: l.placeReviewCountParen(_Demo.reviewCount),
                  style: const TextStyle(fontWeight: FontWeight.w300),
                ),
                const TextSpan(text: ' : '),
                TextSpan(
                  text: l.placeReadReviews,
                  style: const TextStyle(
                    color: AppColors.saffron400,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.saffron400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isDark;
  const _InfoCard({
    required this.label,
    required this.value,
    required this.isDark,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final style = GoogleFonts.workSans(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: ink,
    );
    return Container(
      constraints: const BoxConstraints(minHeight: 79),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _cardColor(isDark),
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: style),
          const SizedBox(height: 10),
          Text(value, style: style.copyWith(color: valueColor)),
        ],
      ),
    );
  }
}

class _AboutText extends StatelessWidget {
  final String text;
  final bool expanded;
  final Color ink;
  const _AboutText({
    required this.text,
    required this.expanded,
    required this.ink,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final style = GoogleFonts.workSans(fontSize: 12, color: ink, height: 1.4);
    // Short descriptions don't need "Read more".
    final needsToggle = text.length > 140;
    final shown = (!needsToggle || expanded)
        ? text
        : '${text.substring(0, 140).trimRight()}… ';
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: shown),
          if (needsToggle)
            TextSpan(
              text: expanded ? l.placeShowLess : l.placeReadMore,
              style: const TextStyle(
                color: AppColors.saffron400,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String name;
  const _Avatar({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.saffron400,
        shape: BoxShape.circle,
      ),
      child: Text(
        name.isEmpty ? '' : name[0].toUpperCase(),
        style: GoogleFonts.fraunces(fontSize: 20, color: Colors.white),
      ),
    );
  }
}

class _GreenPill extends StatelessWidget {
  final String text;
  const _GreenPill(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.successBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset('assets/icons/check.svg', width: 12, height: 12),
          const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.workSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.successDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _HostCard extends StatelessWidget {
  final bool isDark;
  final Color ink;
  const _HostCard({required this.isDark, required this.ink});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _cardColor(isDark),
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const _Avatar(name: _Demo.hostName),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _Demo.hostName,
                  style: GoogleFonts.fraunces(fontSize: 20, color: ink),
                ),
                Text(
                  _Demo.hostInfo,
                  style: GoogleFonts.workSans(fontSize: 12, color: ink),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _GreenPill(l.placeVerified),
        ],
      ),
    );
  }
}

class _RatingSummary extends StatelessWidget {
  final bool isDark;
  final Color ink;
  const _RatingSummary({required this.isDark, required this.ink});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: _cardColor(isDark),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Column(
              children: [
                Text(
                  '${_Demo.rating}',
                  style: GoogleFonts.fraunces(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
                Text(
                  '${_Demo.reviewCount} reviews',
                  style: GoogleFonts.workSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: ink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              children: [
                for (var i = 0; i < 5; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: _RatingBar(
                      stars: 5 - i,
                      share: _Demo.ratingShares[i],
                      ink: ink,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBar extends StatelessWidget {
  final int stars;
  final double share;
  final Color ink;
  const _RatingBar({
    required this.stars,
    required this.share,
    required this.ink,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 12,
          child: Text(
            '$stars',
            style: GoogleFonts.workSans(fontSize: 15, color: ink),
          ),
        ),
        const _Star(),
        const SizedBox(width: 10),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: share,
              minHeight: 9,
              color: AppColors.saffron400,
              backgroundColor: AppColors.saffron400.withValues(alpha: 0.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final bool isDark;
  final Color ink;
  const _ReviewCard({required this.isDark, required this.ink});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _cardColor(isDark),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Avatar(name: ''),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _Demo.reviewer,
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ink,
                      ),
                    ),
                    Text(
                      _Demo.reviewDate,
                      style: GoogleFonts.workSans(fontSize: 12, color: ink),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    for (var i = 0; i < 5; i++) ...[
                      if (i > 0) const SizedBox(width: 4),
                      const _Star(),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _Demo.reviewText,
            style: GoogleFonts.workSans(fontSize: 12, color: ink),
          ),
          const SizedBox(height: 8),
          _GreenPill(l.bookedThroughAngkorGo),
          const SizedBox(height: 6),
          // Host reply: soft saffron bubble with a darker left edge.
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.saffronSoft,
              borderRadius: BorderRadius.circular(10),
              border: const Border(
                left: BorderSide(color: AppColors.saffron400, width: 3),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.placeReplyFrom(_Demo.hostName),
                  style: GoogleFonts.workSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.saffron400,
                  ),
                ),
                Text(
                  _Demo.reviewReply,
                  style: GoogleFonts.workSans(
                    fontSize: 12,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationBox extends StatelessWidget {
  final VoidCallback onTap;
  const _LocationBox({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.saffron400.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: SizedBox(
          height: 149,
          width: double.infinity,
          child: Center(
            child: SvgPicture.asset(
              'assets/icons/map_pin.svg',
              width: 24,
              height: 24,
            ),
          ),
        ),
      ),
    );
  }
}

/// $18 or $18.50.
String _money(num v) => v == v.roundToDouble()
    ? '\$${v.toStringAsFixed(0)}'
    : '\$${v.toStringAsFixed(2)}';

/// Fixed footer: "From $18 / person" + "Request to book".
/// With no price set it says "Price: ask the host".
class _BookingFooter extends StatelessWidget {
  final num? price;
  final VoidCallback? onBook; // null = button disabled
  final bool isDark;
  const _BookingFooter({
    required this.price,
    required this.onBook,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    return Material(
      color: _cardColor(isDark),
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      price == null ? l.placePrice : l.placeFrom,
                      style: GoogleFonts.workSans(fontSize: 12, color: ink),
                    ),
                    if (price == null)
                      Text(
                        l.askTheHost,
                        style: GoogleFonts.fraunces(fontSize: 20, color: ink),
                      )
                    else
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${_money(price!)}  ',
                              style: GoogleFonts.fraunces(
                                fontSize: 24,
                                color: ink,
                              ),
                            ),
                            TextSpan(
                              text: l.perPerson,
                              style: GoogleFonts.workSans(
                                fontSize: 12,
                                color: ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              // 192 wide like Figma, but shrinks on very narrow phones.
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 192),
                  child: SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: onBook,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.saffron400,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: FittedBox(
                        child: Text(
                          onBook == null ? l.placeNotBookable : l.requestToBook,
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
            ],
          ),
        ),
      ),
    );
  }
}
