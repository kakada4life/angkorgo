import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/place.dart';
import '../../data/places_repository.dart';
import '../../data/saved_places_repository.dart';
import '../../data/ai_service.dart';
import '../../widgets/traveler/explore_card.dart';
import 'place_detail_screen.dart';

/// "Ask AngkorGo" (Figma "AI asking"). The traveler describes what they
/// want; the AI picks matching places from our real database.
class AiAgentScreen extends StatefulWidget {
  const AiAgentScreen({super.key});

  @override
  State<AiAgentScreen> createState() => _AiAgentScreenState();
}

class _AiAgentScreenState extends State<AiAgentScreen> {
  static const double _side = 20;

  static const _ideas = [
    'Somewhere quiet with a nice view',
    'Cheap street food at night',
    'A day trip near Phnom Penh',
    'Beach and islands',
    'Temples at sunrise',
  ];

  final _controller = TextEditingController();
  final Set<int> _savedIds = {};
  bool _loading = false;
  String? _asked; // the question shown above the answer
  String? _error;
  String? _reply;
  List<Place> _results = [];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {})); // send button color
    SavedPlacesRepository.fetchSaved()
        .then((s) {
          if (mounted) setState(() => _savedIds.addAll(s.map((p) => p.id)));
        })
        .catchError((_) {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _ask([String? text]) async {
    final query = (text ?? _controller.text).trim();
    if (query.isEmpty || _loading) return;
    FocusScope.of(context).unfocus();
    _controller.text = query;

    setState(() {
      _loading = true;
      _asked = query;
      _error = null;
      _reply = null;
      _results = [];
    });

    try {
      final allPlaces = await PlacesRepository.fetchAll();
      final (reply, ids) = await AiService.recommend(query, allPlaces);
      if (!mounted) return;
      setState(() {
        _reply = reply;
        _results = allPlaces.where((p) => ids.contains(p.id)).toList();
      });
    } catch (e) {
      debugPrint('AI error: $e'); // details for developers, not users
      if (mounted) {
        setState(
          () => _error =
              "Sorry, I couldn't reach the AI right now. "
              'Check your internet and try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleSave(int id) async {
    final was = _savedIds.contains(id);
    setState(() => was ? _savedIds.remove(id) : _savedIds.add(id));
    try {
      was
          ? await SavedPlacesRepository.unsave(id)
          : await SavedPlacesRepository.save(id);
    } catch (_) {
      if (mounted) {
        setState(() => was ? _savedIds.add(id) : _savedIds.remove(id));
      }
    }
  }

  void _openPlace(Place p) {
    Navigator.of(context).push(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final hasText = _controller.text.trim().isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(_side, 8, _side, 0),
                  sliver: SliverList.list(
                    children: [
                      // ---- Header: back arrow + centered title ----
                      SizedBox(
                        height: 48,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                tooltip: 'Back',
                                onPressed: () =>
                                    Navigator.of(context).maybePop(),
                                icon: Transform.flip(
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
                            Text(
                              'Ask AngkorGo',
                              style: GoogleFonts.fraunces(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),

                      // ---- Prompt ----
                      Text(
                        'Tell me what you’re in the mood for',
                        style: GoogleFonts.fraunces(fontSize: 16, color: ink),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'e.g. “somewhere quiet with a nice view” or '
                        '“cheap street food at night”',
                        style: GoogleFonts.workSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ---- Input + send ----
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              textInputAction: TextInputAction.send,
                              onSubmitted: (_) => _ask(),
                              minLines: 1,
                              maxLines: 3,
                              style: GoogleFonts.workSans(
                                fontSize: 14,
                                color: ink,
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                fillColor: bg,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: const BorderSide(
                                    color: AppColors.saffron200,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: const BorderSide(
                                    color: AppColors.saffron400,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Semantics(
                            button: true,
                            label: 'Send',
                            child: Material(
                              color: hasText && !_loading
                                  ? AppColors.saffron400
                                  : AppColors.saffron200,
                              borderRadius: BorderRadius.circular(5),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(5),
                                onTap: hasText && !_loading ? _ask : null,
                                child: SizedBox(
                                  width: 40,
                                  height: 40,
                                  child: Center(
                                    child: _loading
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : SvgPicture.asset(
                                            'assets/icons/send.svg',
                                            width: 24,
                                            height: 24,
                                            colorFilter: const ColorFilter.mode(
                                              Colors.white,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // ---- Quick ideas (before the first question) ----
                      if (_asked == null)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final idea in _ideas)
                              ActionChip(
                                label: Text(idea),
                                labelStyle: GoogleFonts.workSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: ink,
                                ),
                                backgroundColor: bg,
                                side: const BorderSide(
                                  color: AppColors.saffron200,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                onPressed: () => _ask(idea),
                              ),
                          ],
                        ),

                      // ---- Conversation ----
                      if (_asked != null) ...[
                        _Bubble(text: _asked!, fromUser: true),
                        const SizedBox(height: 10),
                        if (_loading)
                          const _Bubble(
                            text: 'Looking through places for you…',
                            fromUser: false,
                            muted: true,
                          ),
                        if (_error != null)
                          _Bubble(text: _error!, fromUser: false, error: true),
                        if (_reply != null)
                          _Bubble(text: _reply!, fromUser: false),
                        if (_reply != null && _results.isEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            'No exact match yet — try describing it another way.',
                            style: GoogleFonts.workSans(
                              fontSize: 12,
                              color: ink.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                      ],
                    ],
                  ),
                ),

                // ---- Matching places (same cards as See/Eat/Do) ----
                if (_results.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(_side, 0, _side, 24),
                    sliver: SliverLayoutBuilder(
                      builder: (context, constraints) {
                        const gap = 16.0;
                        final width = constraints.crossAxisExtent;
                        final cols = (width / 220).floor().clamp(2, 4);
                        final tileW = (width - gap * (cols - 1)) / cols;
                        return SliverGrid.builder(
                          itemCount: _results.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: cols,
                                crossAxisSpacing: gap,
                                mainAxisSpacing: gap,
                                mainAxisExtent:
                                    tileW * ExploreCard.photoRatio +
                                    ExploreCard.infoHeight,
                              ),
                          itemBuilder: (context, i) {
                            final p = _results[i];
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

/// Chat-style bubble: user on the right (saffron), AI on the left (white).
class _Bubble extends StatelessWidget {
  final String text;
  final bool fromUser;
  final bool muted;
  final bool error;
  const _Bubble({
    required this.text,
    required this.fromUser,
    this.muted = false,
    this.error = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final Color bg = fromUser
        ? AppColors.saffron400
        : error
        ? const Color(0x1AC0392B)
        : (isDark ? AppColors.darkSurface : Colors.white);
    final Color fg = fromUser
        ? Colors.white
        : error
        ? const Color(0xFF9B2C20)
        : ink.withValues(alpha: muted ? 0.6 : 1);

    return Align(
      alignment: fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.8,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(14),
              topRight: const Radius.circular(14),
              bottomLeft: Radius.circular(fromUser ? 14 : 4),
              bottomRight: Radius.circular(fromUser ? 4 : 14),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!fromUser && !error) ...[
                const Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.auto_awesome,
                    size: 16,
                    color: AppColors.saffron400,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  text,
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    height: 1.4,
                    fontStyle: muted ? FontStyle.italic : FontStyle.normal,
                    color: fg,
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
