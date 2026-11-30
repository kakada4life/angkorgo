import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/place.dart';
import '../data/places_repository.dart';
import '../data/ai_service.dart';
import '../widgets/place_card.dart';
import 'place_detail_screen.dart';

class AiAgentScreen extends StatefulWidget {
  const AiAgentScreen({super.key});

  @override
  State<AiAgentScreen> createState() => _AiAgentScreenState();
}

class _AiAgentScreenState extends State<AiAgentScreen> {
  final _controller = TextEditingController();
  bool _loading = false;
  String? _error;
  String? _reply;
  List<Place> _results = [];

  Future<void> _ask() async {
    final query = _controller.text.trim();
    if (query.isEmpty) return;

    setState(() {
      _loading = true;
      _error = null;
      _reply = null;
      _results = [];
    });

    try {
      final allPlaces = await PlacesRepository.fetchAll();
      final (reply, ids) = await AiService.recommend(query, allPlaces);
      setState(() {
        _reply = reply;
        _results = allPlaces.where((p) => ids.contains(p.id)).toList();
      });
    } catch (e) {
      setState(() => _error = 'Something went wrong: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ask AngkorGo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tell me what you're in the mood for",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text(
                'e.g. "somewhere quiet with a nice view" or "cheap street food at night"',
                style: TextStyle(fontSize: 12.5, color: AppColors.inkSoft),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => _ask(),
                      decoration: InputDecoration(
                        hintText: 'Describe what you want…',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _loading ? null : _ask,
                    child: _loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.send, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_error != null)
                Text(
                  _error!,
                  style: const TextStyle(color: Colors.red, fontSize: 13),
                ),
              if (_reply != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.saffron50,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _reply!,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (_results.isNotEmpty)
                Expanded(
                  child: ListView.separated(
                    itemCount: _results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, i) => Row(
                      children: [
                        PlaceCard(
                          name: _results[i].name,
                          subtitle: _results[i].description ?? '',
                          badge: _results[i].badgeLabel,
                          photoUrl: _results[i].photoUrl,
                          width: 150,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => PlaceDetailScreen(
                                placeId: _results[i].id,
                                name: _results[i].name,
                                subtitle: _results[i].description ?? '',
                                badge: _results[i].badgeLabel,
                                photoUrl: _results[i].photoUrl,
                                latitude: _results[i].latitude,
                                longitude: _results[i].longitude,
                              ),
                            ),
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
