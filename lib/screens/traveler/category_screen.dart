import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../models/place.dart';
import '../../data/places_repository.dart';
import '../../data/saved_places_repository.dart';
import '../../theme/app_colors.dart';
import '../../widgets/traveler/explore_card.dart';
import '../../widgets/traveler/mood_selector.dart';
import 'place_detail_screen.dart';

/// One reusable screen powers See / Eat / Do (Figma frames "see", "eat",
/// "do"). The mood chips (All / Mountain / Seaside / City / Countryside)
/// change the background to that mood's colors (Figma mood frames);
/// "All" goes back to the normal cream background.
class CategoryScreen extends StatefulWidget {
  final String title; // kept for AppShell; the heading comes from [category]
  final String category; // 'see' | 'eat' | 'do' — matches the DB column

  const CategoryScreen({
    super.key,
    required this.title,
    required this.category,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  static const double _side = 20;
  static const double _gap = 16;

  late final Future<List<Place>> _future;
  final Set<int> _savedIds = {};
  TripMood? _mood; // null = "All"
  String _query = '';

  String get _heading => switch (widget.category) {
    'see' => _l.catHeadingSee,
    'eat' => _l.catHeadingEat,
    'do' => _l.catHeadingDo,
    _ => widget.title,
  };

  AppLocalizations get _l => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _future = PlacesRepository.fetchByCategory(widget.category);
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    try {
      final saved = await SavedPlacesRepository.fetchSaved();
      if (mounted) setState(() => _savedIds.addAll(saved.map((p) => p.id)));
    } catch (_) {
      // Bookmarks just show as empty if this fails — not worth an error.
    }
  }

  Future<void> _toggleSave(int placeId) async {
    final wasSaved = _savedIds.contains(placeId);
    // Update the icon right away, undo if the database says no.
    setState(
      () => wasSaved ? _savedIds.remove(placeId) : _savedIds.add(placeId),
    );
    try {
      if (wasSaved) {
        await SavedPlacesRepository.unsave(placeId);
      } else {
        await SavedPlacesRepository.save(placeId);
      }
    } on PostgrestException catch (e) {
      if (!mounted) return;
      setState(
        () => wasSaved ? _savedIds.add(placeId) : _savedIds.remove(placeId),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  /// Search by name, on the places already loaded.
  /// TODO(mood): when places have their mood filled in the database, also
  /// keep only `p.mood == moodData[_mood]!.key` here.
  List<Place> _visible(List<Place> places) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return places;
    return places.where((p) => p.name.toLowerCase().contains(q)).toList();
  }

  void _openPlace(Place p) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => PlaceDetailScreen(
              placeId: p.id,
              name: p.name,
              subtitle: p.description ?? '',
              badge: p.badgeLabel,
              photoUrl: p.photoUrl,
              latitude: p.latitude,
              longitude: p.longitude,
            ),
          ),
        )
        .then((_) => _loadSaved()); // bookmark may have changed on that screen
  }

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final info = _mood == null ? null : moodData[_mood]!;
    // Same number of colors either way so the change can animate smoothly.
    final colors = info?.background ?? [bg, bg];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(_side, 24, _side, _gap),
                    child: Text(
                      _heading,
                      style: GoogleFonts.fraunces(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: info == null ? ink : AppColors.ink,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: _side),
                    child: _SearchBox(
                      onChanged: (v) => setState(() => _query = v),
                    ),
                  ),
                  const SizedBox(height: _gap),
                  _MoodChips(
                    selected: _mood,
                    onBackground: info != null,
                    onSelected: (m) => setState(() => _mood = m),
                  ),
                  const SizedBox(height: _gap),
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      // On a mood background the grid sits on a soft panel.
                      margin: EdgeInsets.symmetric(
                        horizontal: info == null ? 0 : 9,
                      ),
                      decoration: BoxDecoration(
                        color: info == null
                            ? Colors.transparent
                            : AppColors.cream.withValues(alpha: 0.5),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: _grid(info != null),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _grid(bool onPanel) {
    return FutureBuilder<List<Place>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text(_l.errorWith('${snapshot.error}')));
        }
        final places = _visible(snapshot.data ?? []);
        if (places.isEmpty) {
          return Center(
            child: Text(
              _query.isEmpty ? _l.catNoPlaces : _l.catNoMatch(_query),
            ),
          );
        }
        // Panel already has 9px margin, so inner padding is a bit smaller
        // to keep the cards in the same place as without the panel.
        final pad = onPanel ? _side - 9 : _side;
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth - pad * 2;
            // 2 columns on phones, more on tablets (cards ~160–220 wide).
            final cols = (width / 220).floor().clamp(2, 5);
            final tileW = (width - _gap * (cols - 1)) / cols;
            return GridView.builder(
              padding: EdgeInsets.fromLTRB(pad, 12, pad, _gap),
              itemCount: places.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: _gap,
                mainAxisSpacing: _gap,
                mainAxisExtent:
                    tileW * ExploreCard.photoRatio + ExploreCard.infoHeight,
              ),
              itemBuilder: (context, i) {
                final p = places[i];
                return ExploreCard(
                  name: p.name,
                  area: p.description ?? '',
                  photoUrl: p.photoUrl,
                  saved: _savedIds.contains(p.id),
                  onTap: () => _openPlace(p),
                  onBookmark: () => _toggleSave(p.id),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _SearchBox extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const _SearchBox({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const grey = Color(0xFF757575);
    final l = AppLocalizations.of(context);
    return SizedBox(
      height: 46,
      child: TextField(
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: GoogleFonts.workSans(fontSize: 16, color: AppColors.ink),
        decoration: InputDecoration(
          hintText: l.catSearchHint,
          hintStyle: GoogleFonts.fraunces(
            fontSize: 20,
            fontWeight: FontWeight.w300,
            color: grey,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 18, right: 10),
            child: SvgPicture.asset(
              'assets/icons/search.svg',
              width: 22,
              height: 22,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 0),
          filled: true,
          fillColor: const Color(0xFFF2F2F7),
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEBFFEE)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFEBFFEE)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.saffron400),
          ),
        ),
      ),
    );
  }
}

/// All / Mountain / Seaside / City / Countryside — scrolls sideways.
class _MoodChips extends StatelessWidget {
  final TripMood? selected;
  final bool onBackground; // true = white text on a mood color
  final ValueChanged<TripMood?> onSelected;

  const _MoodChips({
    required this.selected,
    required this.onBackground,
    required this.onSelected,
  });

  // Order from Figma (short chip labels, not moodData labels).
  static List<(TripMood?, String)> _order(AppLocalizations l) => [
    (null, l.catAll),
    (TripMood.mountain, l.moodMountain),
    (TripMood.sea, l.moodSea),
    (TripMood.city, l.moodCity),
    (TripMood.countryside, l.moodCountryside),
  ];

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final order = _order(AppLocalizations.of(context));
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: order.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, i) {
          final (mood, label) = order[i];
          final active = mood == selected;
          final textColor = active || onBackground ? Colors.white : ink;
          return Semantics(
            button: true,
            selected: active,
            child: Material(
              color: active ? AppColors.saffron400 : Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppColors.saffron400),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onSelected(mood),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Center(
                    child: Text(
                      label,
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: textColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
