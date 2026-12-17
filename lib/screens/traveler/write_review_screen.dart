import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/reviews_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/review.dart';
import '../../theme/app_colors.dart';

/// "Write a review" (Figma "rewiews"). Opened from a completed trip.
///
/// If the traveler already reviewed this place, the form is filled in and
/// "Post review" updates it (the database allows 1 review per place).
/// The database checks the rest: 5 reviews a day, account 24h old, and
/// sets the "Booked through AngkorGo" (verified) badge itself.
class WriteReviewScreen extends StatefulWidget {
  final int placeId;
  final String placeName;
  final String? photoUrl;
  final String visitLabel; // e.g. "Sat 3 Oct"
  final bool verified; // came from an accepted booking

  const WriteReviewScreen({
    super.key,
    required this.placeId,
    required this.placeName,
    required this.visitLabel,
    this.photoUrl,
    this.verified = false,
  });

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  static const double _side = 20;

  static const _tags = [
    'Friendly host',
    'Good value',
    'Beautiful views',
    'Easy to find',
    'Great food',
    'Family friendly',
  ];

  /// Tags are saved in English (so old reviews still parse); only the chip
  /// text is translated.
  String _tagLabel(String tag) => switch (tag) {
    'Friendly host' => _l.reviewTagFriendlyHost,
    'Good value' => _l.reviewTagGoodValue,
    'Beautiful views' => _l.reviewTagViews,
    'Easy to find' => _l.reviewTagEasyToFind,
    'Great food' => _l.reviewTagFood,
    'Family friendly' => _l.reviewTagFamily,
    _ => tag,
  };

  String _ratingWord(int stars) => switch (stars) {
    1 => _l.reviewRatingPoor,
    2 => _l.reviewRatingOkay,
    3 => _l.reviewRatingGood,
    4 => _l.reviewRatingGreat,
    5 => _l.reviewRatingAmazing,
    _ => '',
  };

  AppLocalizations get _l => AppLocalizations.of(context);

  /// The reviews table has one `comment` field, so the picked tags are saved
  /// as the last line of it, starting with this prefix.
  static const _tagPrefix = 'Highlights: ';

  int _rating = 0;
  final Set<String> _picked = {};
  final _textCtrl = TextEditingController();
  Review? _existing;
  bool _loading = true;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    try {
      final r = await ReviewsRepository.myReview(widget.placeId);
      if (r != null) {
        _existing = r;
        _rating = r.rating;
        _splitComment(r.comment ?? '');
      }
    } on PostgrestException catch (e) {
      if (mounted) _showMessage(e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _splitComment(String comment) {
    final lines = comment.split('\n');
    if (lines.isNotEmpty && lines.last.startsWith(_tagPrefix)) {
      _picked.addAll(
        lines.last
            .substring(_tagPrefix.length)
            .split(', ')
            .where(_tags.contains),
      );
      lines.removeLast();
    }
    _textCtrl.text = lines.join('\n').trim();
  }

  String _buildComment() {
    final text = _textCtrl.text.trim();
    final tags = _tags.where(_picked.contains).join(', ');
    if (tags.isEmpty) return text;
    return text.isEmpty ? '$_tagPrefix$tags' : '$text\n\n$_tagPrefix$tags';
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _post() async {
    if (_rating == 0) {
      _showMessage(_l.reviewTapStars);
      return;
    }
    setState(() => _sending = true);
    try {
      if (_existing == null) {
        await ReviewsRepository.add(
          placeId: widget.placeId,
          rating: _rating,
          comment: _buildComment(),
        );
      } else {
        await ReviewsRepository.edit(
          _existing!.id,
          rating: _rating,
          comment: _buildComment(),
        );
      }
      if (!mounted) return;
      _showMessage(_existing == null ? _l.reviewPosted : _l.reviewUpdated);
      Navigator.of(context).pop(true);
    } on PostgrestException catch (e) {
      if (mounted) _showMessage(e.message);
    } catch (e) {
      if (mounted) _showMessage(_l.reviewCouldNotPost('$e'));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final card = isDark ? AppColors.darkSurface : Colors.white;

    return Scaffold(
      // Fixed "Post review" footer.
      bottomNavigationBar: Material(
        color: card,
        elevation: 8,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(_side, 12, _side, 12),
            child: SizedBox(
              height: 44,
              child: ElevatedButton(
                onPressed: (_sending || _loading) ? null : _post,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.saffron400,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: _sending
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _existing == null ? _l.reviewPost : _l.reviewUpdate,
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
      body: SafeArea(
        bottom: false,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(_side, 12, _side, 20),
                    children: [
                      _header(card, ink),
                      const SizedBox(height: 20),
                      _placeCard(card, ink),
                      const SizedBox(height: 14),
                      _Label(_l.reviewHowWasIt, ink: ink),
                      const SizedBox(height: 8),
                      _stars(),
                      const SizedBox(height: 6),
                      Text(
                        _ratingWord(_rating),
                        style: GoogleFonts.workSans(fontSize: 12, color: ink),
                      ),
                      const SizedBox(height: 14),
                      _Label(_l.reviewWhatStoodOut, ink: ink),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final t in _tags)
                            _TagChip(
                              label: _tagLabel(t),
                              selected: _picked.contains(t),
                              card: card,
                              onTap: () => setState(
                                () => _picked.contains(t)
                                    ? _picked.remove(t)
                                    : _picked.add(t),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _Label(_l.reviewTellOthers, ink: ink),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _textCtrl,
                        minLines: 4,
                        maxLines: 8,
                        // Leaves room for the highlights line (DB max 1000).
                        maxLength: 850,
                        textCapitalization: TextCapitalization.sentences,
                        style: GoogleFonts.workSans(
                          fontSize: 12,
                          height: 20 / 12,
                          color: ink,
                        ),
                        decoration: InputDecoration(
                          hintText: _l.reviewHint,
                          hintStyle: GoogleFonts.workSans(
                            fontSize: 12,
                            color: ink.withValues(alpha: 0.5),
                          ),
                          filled: true,
                          fillColor: card,
                          contentPadding: const EdgeInsets.all(13),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: AppColors.saffron400,
                            ),
                          ),
                        ),
                      ),
                      if (widget.verified) ...[
                        const SizedBox(height: 12),
                        _verifiedNote(),
                      ],
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _header(Color card, Color ink) {
    return Row(
      children: [
        Semantics(
          button: true,
          label: _l.back,
          child: InkResponse(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: card, shape: BoxShape.circle),
              child: Transform.flip(
                flipX: true,
                child: SvgPicture.asset(
                  'assets/icons/arrow_back_dark.svg',
                  width: 19,
                  height: 19,
                  colorFilter: ColorFilter.mode(ink, BlendMode.srcIn),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            _existing == null ? _l.reviewWrite : _l.reviewEdit,
            style: GoogleFonts.fraunces(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: ink,
            ),
          ),
        ),
      ],
    );
  }

  Widget _placeCard(Color card, Color ink) {
    const placeholder = ColoredBox(color: Color(0xFFD9D9D9));
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 4, 12, 4),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 53,
              height: 53,
              child: (widget.photoUrl == null || widget.photoUrl!.isEmpty)
                  ? placeholder
                  : Image.network(
                      widget.photoUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => placeholder,
                    ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.placeName,
                  style: GoogleFonts.workSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
                Text(
                  widget.visitLabel,
                  style: GoogleFonts.workSans(fontSize: 12, color: ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stars() {
    return Row(
      children: [
        for (var i = 1; i <= 5; i++)
          Semantics(
            button: true,
            label: _l.reviewStars(i),
            selected: i <= _rating,
            child: InkResponse(
              onTap: () => setState(() => _rating = i),
              radius: 22,
              child: Padding(
                padding: EdgeInsets.only(
                  right: i < 5 ? 16 : 0,
                  top: 4,
                  bottom: 4,
                ),
                child: SvgPicture.asset(
                  i <= _rating
                      ? 'assets/icons/star_big.svg'
                      : 'assets/icons/star_empty.svg',
                  width: 25,
                  height: 25,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _verifiedNote() {
    final style = GoogleFonts.workSans(
      fontSize: 12,
      height: 20 / 12,
      color: AppColors.ink,
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 10, 13, 10),
      decoration: BoxDecoration(
        color: AppColors.successBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text.rich(
        TextSpan(
          style: style,
          children: [
            TextSpan(text: _l.reviewBadgeBefore),
            TextSpan(
              text: _l.bookedThroughAngkorGo,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            TextSpan(text: _l.reviewBadgeAfter),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final Color ink;
  const _Label(this.text, {required this.ink});

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: GoogleFonts.workSans(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: ink,
    ),
  );
}

class _TagChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color card;
  final VoidCallback onTap;
  const _TagChip({
    required this.label,
    required this.selected,
    required this.card,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? const Color(0x80D9840A) : card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: selected
              ? const BorderSide(color: AppColors.saffron400)
              : BorderSide.none,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            child: Text(
              label,
              style: GoogleFonts.workSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.ink : ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
