import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../models/place.dart';
import '../../data/places_repository.dart';
import '../../widgets/traveler/place_card.dart';
import 'place_detail_screen.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;
  const SearchResultsScreen({super.key, required this.query});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late final Future<List<Place>> _future;

  @override
  void initState() {
    super.initState();
    _future = PlacesRepository.search(widget.query);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.searchResultsFor(widget.query))),
      body: FutureBuilder<List<Place>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(l.errorWith('${snapshot.error}')));
          }
          final places = snapshot.data ?? [];
          if (places.isEmpty) {
            return Center(child: Text(l.searchNoPlaces(widget.query)));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(20),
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
}
