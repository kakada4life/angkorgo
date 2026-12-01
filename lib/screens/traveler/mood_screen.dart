import 'package:flutter/material.dart';
import '../../widgets/traveler/mood_selector.dart';
import '../../models/place.dart';
import '../../data/places_repository.dart';
import '../../widgets/traveler/place_card.dart';
import 'place_detail_screen.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  TripMood? _selected;
  Future<List<Place>>? _future;

  void _select(TripMood mood) {
    setState(() {
      _selected = mood;
      _future = PlacesRepository.fetchByMood(moodData[mood]!.key);
    });
  }

  @override
  Widget build(BuildContext context) {
    final info = _selected == null ? null : moodData[_selected]!;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        gradient: info == null
            ? const LinearGradient(
                colors: [Color(0xFF2A2118), Color(0xFF463829)],
              )
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [info.colorDark, info.color],
              ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text(
            "What's your mood?",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: TripMood.values.map((mood) {
                    final data = moodData[mood]!;
                    final isActive = mood == _selected;
                    return GestureDetector(
                      onTap: () => _select(mood),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              data.icon,
                              size: 16,
                              color: isActive ? data.colorDark : Colors.white,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              data.label,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isActive ? data.colorDark : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: info == null
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: Text(
                            'Pick a mood above to see matching places.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFFF7F1E4),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              info.headline,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              info.tagline,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF6B5D4F),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Expanded(
                              child: FutureBuilder<List<Place>>(
                                future: _future,
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState ==
                                      ConnectionState.waiting) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                  final places = snapshot.data ?? [];
                                  if (places.isEmpty) {
                                    return Center(
                                      child: Text(
                                        'No "${info.label}" places yet — add some in Supabase.',
                                        textAlign: TextAlign.center,
                                      ),
                                    );
                                  }
                                  return ListView.separated(
                                    itemCount: places.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(height: 16),
                                    itemBuilder: (context, i) => Row(
                                      children: [
                                        PlaceCard(
                                          name: places[i].name,
                                          subtitle: places[i].description ?? '',
                                          badge: places[i].badgeLabel,
                                          photoUrl: places[i].photoUrl,
                                          width: 150,
                                          onTap: () =>
                                              Navigator.of(context).push(
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      PlaceDetailScreen(
                                                        placeId: places[i].id,
                                                        name: places[i].name,
                                                        subtitle:
                                                            places[i]
                                                                .description ??
                                                            '',
                                                        badge: places[i]
                                                            .badgeLabel,
                                                        photoUrl:
                                                            places[i].photoUrl,
                                                        latitude:
                                                            places[i].latitude,
                                                        longitude:
                                                            places[i].longitude,
                                                      ),
                                                ),
                                              ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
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
