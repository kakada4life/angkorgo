import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/category_tabs.dart';
import '../widgets/place_card.dart';
import '../widgets/mood_selector.dart';
import '../widgets/places_map.dart';
import '../widgets/ai_prompt_card.dart';
import '../models/place.dart';
import '../data/places_repository.dart';
import 'place_detail_screen.dart';
import 'mood_screen.dart';
import 'ai_agent_screen.dart';
import 'search_results_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;
  late Future<List<Place>> _placesFuture;

  // Anything 700px+ wide is treated as a tablet layout.
  static const double _tabletBreakpoint = 700;

  @override
  void initState() {
    super.initState();
    _placesFuture = PlacesRepository.fetchAll();
  }

  Future<void> _refresh() async {
    setState(() => _placesFuture = PlacesRepository.fetchAll());
    await _placesFuture;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width >= _tabletBreakpoint;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBar(isTablet: isTablet),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 18, 20, 6),
                child: Text(
                  'Where shall we wander today?',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    height: 1.15,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: CategoryTabs(
                  selected: _selectedTab,
                  onSelected: (i) => setState(() => _selectedTab = i),
                ),
              ),
              const SizedBox(height: 20),
              MoodPromptCard(
                onTap: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const MoodScreen())),
              ),
              const SizedBox(height: 10),
              AiPromptCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiAgentScreen()),
                ),
              ),
              const SizedBox(height: 4),
              FutureBuilder<List<Place>>(
                future: _placesFuture,
                builder: (context, snapshot) {
                  final places = snapshot.data ?? [];

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return isTablet
                        ? _TabletHero(places: const [])
                        : const _PhoneHero();
                  }
                  if (snapshot.hasError) {
                    return Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'Could not load places: ${snapshot.error}',
                        style: const TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    );
                  }
                  if (places.isEmpty) {
                    return Column(
                      children: [
                        isTablet
                            ? _TabletHero(places: places)
                            : const _PhoneHero(),
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            'No places yet — add some rows in Supabase.',
                          ),
                        ),
                      ],
                    );
                  }

                  // Simple split for now: first half "Popular", rest "Near you".
                  final mid = (places.length / 2).ceil();
                  final popular = places.sublist(0, mid);
                  final nearby = places.sublist(mid);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      isTablet
                          ? _TabletHero(places: places)
                          : const _PhoneHero(),
                      _SectionDivider(title: 'Popular this week'),
                      isTablet
                          ? _PlaceGrid(items: popular)
                          : _PlaceRow(items: popular),
                      if (nearby.isNotEmpty) ...[
                        _SectionDivider(title: 'Near you'),
                        isTablet
                            ? _PlaceGrid(items: nearby)
                            : _PlaceRow(items: nearby),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Top bar ----------------

class _TopBar extends StatelessWidget {
  final bool isTablet;
  const _TopBar({required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.temple_hindu, color: AppColors.saffron400, size: 22),
              SizedBox(width: 8),
              Text(
                'AngkorGo',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const SettingsScreen())),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: AppColors.creamAlt,
              child: const Icon(
                Icons.person_outline,
                color: AppColors.ink,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Search bar ----------------

class _SearchBar extends StatefulWidget {
  const _SearchBar();

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final _controller = TextEditingController();

  void _submit(String value) {
    final query = value.trim();
    if (query.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SearchResultsScreen(query: query)),
    );
  }

  @override
  void initState() {
    super.initState();
    // Rebuild when text changes so the clear button can appear/disappear.
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: AppColors.inkSoft, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: _submit,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search temples, food, things to do…',
                hintStyle: TextStyle(color: Color(0xFFA8998A), fontSize: 14),
              ),
            ),
          ),
          if (_controller.text.isNotEmpty)
            GestureDetector(
              onTap: () => setState(() => _controller.clear()),
              child: const Icon(
                Icons.close,
                color: AppColors.inkSoft,
                size: 18,
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------- Hero promo card ----------------

class _PromoCard extends StatelessWidget {
  const _PromoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      constraints: const BoxConstraints(minHeight: 150),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.saffron600, AppColors.saffron400],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Featured this week',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Sunrise over Angkor Wat',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Beat the crowds — the best light is before 6am.',
            style: TextStyle(color: Colors.white, fontSize: 12.5),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'Plan the visit',
              style: TextStyle(
                color: AppColors.saffron600,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhoneHero extends StatelessWidget {
  const _PhoneHero();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        children: const [_SearchBar(), SizedBox(height: 14), _PromoCard()],
      ),
    );
  }
}

class _TabletHero extends StatelessWidget {
  final List<Place> places;
  const _TabletHero({required this.places});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 16, 28, 0),
      child: SizedBox(
        height: 320,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Expanded(flex: 13, child: _PromoCard()),
            const SizedBox(width: 20),
            Expanded(
              flex: 10,
              child: Column(
                children: [
                  const _SearchBar(),
                  const SizedBox(height: 14),
                  Expanded(child: PlacesMap(places: places, height: null)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Section divider ----------------

class _SectionDivider extends StatelessWidget {
  final String title;
  const _SectionDivider({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 10),
          const Expanded(child: Divider(color: AppColors.line, height: 1)),
        ],
      ),
    );
  }
}

// ---------------- Place rows/grids (real Supabase data) ----------------

class _PlaceRow extends StatelessWidget {
  final List<Place> items;
  const _PlaceRow({required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 172,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => PlaceCard(
          name: items[i].name,
          subtitle: items[i].description ?? '',
          badge: items[i].badgeLabel,
          photoUrl: items[i].photoUrl,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PlaceDetailScreen(
                placeId: items[i].id,
                name: items[i].name,
                subtitle: items[i].description ?? '',
                badge: items[i].badgeLabel,
                photoUrl: items[i].photoUrl,
                latitude: items[i].latitude,
                longitude: items[i].longitude,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceGrid extends StatelessWidget {
  final List<Place> items;
  const _PlaceGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.82,
        ),
        itemBuilder: (context, i) => PlaceCard(
          name: items[i].name,
          subtitle: items[i].description ?? '',
          badge: items[i].badgeLabel,
          photoUrl: items[i].photoUrl,
          width: double.infinity,
          photoHeight: 140,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PlaceDetailScreen(
                placeId: items[i].id,
                name: items[i].name,
                subtitle: items[i].description ?? '',
                badge: items[i].badgeLabel,
                photoUrl: items[i].photoUrl,
                latitude: items[i].latitude,
                longitude: items[i].longitude,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
