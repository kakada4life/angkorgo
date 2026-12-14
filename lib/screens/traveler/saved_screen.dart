import 'package:flutter/material.dart';
import '../../models/place.dart';
import '../../data/saved_places_repository.dart';
import '../../widgets/traveler/place_card.dart';
import 'place_detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  late Future<List<Place>> _future;

  @override
  void initState() {
    super.initState();
    _future = SavedPlacesRepository.fetchSaved();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = SavedPlacesRepository.fetchSaved();
    });
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                'Saved',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<Place>>(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final places = snapshot.data ?? [];
                  if (places.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nothing saved yet — tap the bookmark on a place.',
                      ),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: _refresh,
                    child: ListView.separated(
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
                            onTap: () async {
                              await Navigator.of(context).push(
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
                              );
                              // Refresh in case they unsaved it from the detail page.
                              _refresh();
                            },
                          ),
                        ],
                      ),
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
