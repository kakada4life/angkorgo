import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../models/place.dart';
import '../../data/places_repository.dart';
import 'place_detail_screen.dart';
import 'mood_screen.dart';
import 'ai_agent_screen.dart';
import 'search_results_screen.dart';
import 'settings_screen.dart';

/// Home screen — matches the "Home" frame in the AngkorGo Figma.
///
/// Layout rules used everywhere on this screen so it stays symmetrical:
///  * 20px padding on the left AND right of every section
///  * 16px gap between items inside a section, 28px between sections
///  * every card has the same 16px corner radius
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const double _side = 20; // left/right padding
  static const double _gap = 16; // gap inside a section
  static const double _section = 28; // gap between sections
  static const double _maxWidth = 560; // keeps tablets centered and tidy

  late Future<List<Place>> _placesFuture;

  @override
  void initState() {
    super.initState();
    _placesFuture = PlacesRepository.fetchAll();
  }

  Future<void> _refresh() async {
    setState(() => _placesFuture = PlacesRepository.fetchAll());
    await _placesFuture;
  }

  void _open(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: RefreshIndicator(
            onRefresh: _refresh,
            color: AppColors.saffron400,
            child: ListView(
              // ListView only builds what's on screen → smooth scrolling.
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: const EdgeInsets.only(top: 12, bottom: 24),
              children: [
                _Padded(
                  child: _TopBar(
                    onProfile: () => _open(const SettingsScreen()),
                  ),
                ),
                const SizedBox(height: _section),
                const _Padded(child: _Headline()),
                const SizedBox(height: _section),
                _Padded(
                  child: _SearchBar(
                    onSubmit: (q) => _open(SearchResultsScreen(query: q)),
                  ),
                ),
                const SizedBox(height: _gap),
                _Padded(
                  child: _PromptCard(
                    title: l.homeAiTitle,
                    subtitle: l.homeAiSubtitle,
                    icon: Icons.auto_awesome_outlined,
                    filled: true,
                    onTap: () => _open(const AiAgentScreen()),
                  ),
                ),
                const SizedBox(height: _gap),
                _Padded(
                  child: _PromptCard(
                    title: l.homeMoodTitle,
                    subtitle: l.homeMoodSubtitle,
                    icon: Icons.explore_outlined,
                    filled: false,
                    onTap: () => _open(const MoodScreen()),
                  ),
                ),
                const SizedBox(height: _section),
                _Padded(
                  child: _FeaturedCard(
                    onTap: () =>
                        _open(SearchResultsScreen(query: 'Angkor Wat')),
                  ),
                ),
                FutureBuilder<List<Place>>(
                  future: _placesFuture,
                  builder: (context, snap) {
                    if (snap.connectionState == ConnectionState.waiting) {
                      return const _PlacesSkeleton();
                    }
                    if (snap.hasError) {
                      return _Padded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: _section),
                          child: Text(
                            l.homeLoadError('${snap.error}'),
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      );
                    }
                    final places = snap.data ?? const <Place>[];
                    if (places.isEmpty) {
                      return _Padded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: _section),
                          child: Text(l.homeNoPlaces),
                        ),
                      );
                    }

                    // Simple split for now: first half "Popular", rest "Near you".
                    final mid = (places.length / 2).ceil();
                    final popular = places.sublist(0, mid);
                    final nearby = places.sublist(mid);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: _section),
                        _SectionTitle(l.homePopular),
                        const SizedBox(height: _gap),
                        _PhotoRow(places: popular),
                        if (nearby.isNotEmpty) ...[
                          const SizedBox(height: _section),
                          _SectionTitle(l.homeNearYou),
                          const SizedBox(height: _gap),
                          _PhotoRow(places: nearby),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Wraps a child with the same 20px left/right padding.
class _Padded extends StatelessWidget {
  final Widget child;
  const _Padded({required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _HomeScreenState._side),
      child: child,
    );
  }
}

// ---------------- Top bar ----------------

class _TopBar extends StatelessWidget {
  final VoidCallback onProfile;
  const _TopBar({required this.onProfile});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        Text(
          'AngkorGo',
          style: GoogleFonts.fraunces(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        // 44x44 tap area (easy to hit) with the 24px user icon centered.
        IconButton(
          onPressed: onProfile,
          tooltip: l.homeProfileTooltip,
          icon: const Icon(Icons.person_outline, size: 26),
        ),
      ],
    );
  }
}

// ---------------- Headline ----------------

class _Headline extends StatelessWidget {
  const _Headline();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Text(
      l.homeHeadline,
      style: GoogleFonts.fraunces(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
    );
  }
}

// ---------------- Search bar ----------------

class _SearchBar extends StatefulWidget {
  final ValueChanged<String> onSubmit;
  const _SearchBar({required this.onSubmit});

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(String value) {
    final q = value.trim();
    if (q.isNotEmpty) widget.onSubmit(q);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SizedBox(
      height: 48,
      child: TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        onSubmitted: _submit,
        style: GoogleFonts.workSans(fontSize: 14, color: AppColors.ink),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: l.homeSearchHint,
          hintStyle: GoogleFonts.workSans(
            fontSize: 14,
            fontWeight: FontWeight.w300,
            color: AppColors.inkSoft,
          ),
          prefixIcon: const Icon(Icons.search, color: AppColors.inkSoft),
          // Clear button only shows when there is text.
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) => value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    color: AppColors.inkSoft,
                    onPressed: _controller.clear,
                  ),
          ),
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.line),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.saffron400,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- AI / mood prompt cards ----------------

class _PromptCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool filled; // true = saffron card (AI), false = outlined (mood)
  final VoidCallback onTap;

  const _PromptCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    return Material(
      color: filled
          ? AppColors.saffron400.withValues(alpha: 0.47)
          : AppColors.creamAlt,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: filled
            ? BorderSide.none
            : const BorderSide(color: AppColors.line),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: AppColors.saffron600, size: 24),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.workSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.saffron600),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Featured card ----------------

class _FeaturedCard extends StatelessWidget {
  final VoidCallback onTap;
  const _FeaturedCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.saffron600, AppColors.saffron400],
          stops: [0.05, 0.6],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              l.homeFeaturedBadge,
              style: GoogleFonts.workSans(fontSize: 12, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.homeFeaturedTitle,
            style: GoogleFonts.fraunces(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l.homeFeaturedSubtitle,
            style: GoogleFonts.workSans(fontSize: 12.5, color: Colors.white),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.saffron400,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                l.homeFeaturedButton,
                style: GoogleFonts.workSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Section title ----------------

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return _Padded(
      child: Text(
        text,
        style: GoogleFonts.fraunces(fontSize: 20, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// ---------------- Photo cards row ----------------

/// Horizontal row of photo cards. Card width is calculated so exactly two
/// cards fit side by side with equal 20px margins → symmetrical on any phone.
class _PhotoRow extends StatelessWidget {
  final List<Place> places;
  const _PhotoRow({required this.places});

  static const double _spacing = 12;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth =
            (constraints.maxWidth - _HomeScreenState._side * 2 - _spacing) / 2;
        final cardHeight = cardWidth * 0.68; // same shape as the Figma cards

        return SizedBox(
          height: cardHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: _HomeScreenState._side,
            ),
            itemCount: places.length,
            separatorBuilder: (_, _) => const SizedBox(width: _spacing),
            itemBuilder: (context, i) => _PhotoCard(
              place: places[i],
              width: cardWidth,
              height: cardHeight,
            ),
          ),
        );
      },
    );
  }
}

class _PhotoCard extends StatelessWidget {
  final Place place;
  final double width;
  final double height;

  const _PhotoCard({
    required this.place,
    required this.width,
    required this.height,
  });

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PlaceDetailScreen(
          placeId: place.id,
          name: place.name,
          subtitle: place.description ?? '',
          badge: place.badgeLabel,
          photoUrl: place.photoUrl,
          latitude: place.latitude,
          longitude: place.longitude,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const placeholder = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.saffron200, AppColors.saffron400],
        ),
      ),
    );

    final url = place.photoUrl;
    final pixelRatio = MediaQuery.of(context).devicePixelRatio;

    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          child: InkWell(
            onTap: () => _openDetail(context),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (url == null || url.isEmpty)
                  placeholder
                else
                  Image.network(
                    url,
                    fit: BoxFit.cover,
                    // Decode the photo at card size, not full size → much
                    // less memory and no stutter while scrolling.
                    cacheWidth: (width * pixelRatio).round(),
                    // Fade the photo in instead of popping.
                    frameBuilder: (context, child, frame, wasSync) {
                      if (wasSync) return child;
                      return AnimatedOpacity(
                        opacity: frame == null ? 0 : 1,
                        duration: const Duration(milliseconds: 250),
                        child: child,
                      );
                    },
                    errorBuilder: (_, _, _) => placeholder,
                  ),
                // Dark fade at the bottom so the name is always readable.
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0x99000000)],
                      stops: [0.5, 1],
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 10,
                  child: Text(
                    place.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.workSans(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                if (place.badgeLabel.isNotEmpty)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        place.badgeLabel,
                        style: GoogleFonts.workSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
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

// ---------------- Loading skeleton ----------------

/// Grey placeholder cards shown while places load, so the page doesn't jump.
class _PlacesSkeleton extends StatelessWidget {
  const _PlacesSkeleton();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = (constraints.maxWidth - _HomeScreenState._side * 2 - 12) / 2;
        Widget row() => _Padded(
          child: Row(
            children: [
              _box(w, w * 0.68),
              const SizedBox(width: 12),
              _box(w, w * 0.68),
            ],
          ),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: _HomeScreenState._section),
            _SectionTitle(l.homePopular),
            const SizedBox(height: _HomeScreenState._gap),
            row(),
          ],
        );
      },
    );
  }

  Widget _box(double w, double h) => Container(
    width: w,
    height: h,
    decoration: BoxDecoration(
      color: AppColors.line.withValues(alpha: 0.6),
      borderRadius: BorderRadius.circular(16),
    ),
  );
}
