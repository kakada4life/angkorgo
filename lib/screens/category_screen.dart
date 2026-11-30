import 'package:flutter/material.dart';
import '../models/place.dart';
import '../data/places_repository.dart';
import '../widgets/place_card.dart';
import 'place_detail_screen.dart';

/// One reusable screen powers See / Eat / Do — same layout, filtered by
/// a different category value against the real Supabase 'places' table.
class CategoryScreen extends StatefulWidget {
  final String title;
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
  late final Future<List<Place>> _future;

  @override
  void initState() {
    super.initState();
    _future = PlacesRepository.fetchByCategory(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<Place>>(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  final places = snapshot.data ?? [];
                  if (places.isEmpty) {
                    return Center(
                      child: Text('No "${widget.category}" places yet.'),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: places.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, i) => Row(
                      children: [
                        PlaceCard(
                          name: places[i].name,
                          subtitle: places[i].description ?? '',
                          badge: places[i].badgeLabel,
                          photoUrl: places[i].photoUrl,
                          width: 150,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => PlaceDetailScreen(
                                placeId: places[i].id,
                                name: places[i].name,
                                subtitle: places[i].description ?? '',
                                badge: places[i].badgeLabel,
                                photoUrl: places[i].photoUrl,
                                latitude: places[i].latitude,
                                longitude: places[i].longitude,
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
    );
  }
}
