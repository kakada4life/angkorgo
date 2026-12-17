import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// The white place card used in the See / Eat / Do grids (Figma):
/// photo on top, name, area, then "Explore" and a bookmark at the bottom.
/// It fills whatever width the grid gives it.
class ExploreCard extends StatelessWidget {
  final String name;
  final String area;
  final String? photoUrl;
  final bool saved;
  final VoidCallback onTap;
  final VoidCallback onBookmark;

  /// Photo height = card width × this (162 × 109 in Figma).
  static const photoRatio = 0.67;

  /// Height of everything under the photo; the grid uses it for row height.
  static const infoHeight = 112.0;

  const ExploreCard({
    super.key,
    required this.name,
    required this.area,
    required this.saved,
    required this.onTap,
    required this.onBookmark,
    this.photoUrl,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    const grey = Color(0xFF757575);

    const fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.saffron200, AppColors.saffron400],
        ),
      ),
    );

    return Material(
      color: isDark ? AppColors.darkSurface : Colors.white,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: constraints.maxWidth * photoRatio,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: (photoUrl == null || photoUrl!.isEmpty)
                        ? fallback
                        : Image.network(
                            photoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => fallback,
                          ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(6, 6, 4, 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.workSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            height: 1.1,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          area,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.workSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: ink,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/pin_outline.svg',
                              width: 17,
                              height: 20,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                l.explore,
                                style: GoogleFonts.workSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                  color: ink,
                                ),
                              ),
                            ),
                            Semantics(
                              button: true,
                              label: saved ? l.removeBookmark : l.bookmark,
                              child: InkResponse(
                                onTap: onBookmark,
                                radius: 20,
                                child: Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: saved
                                      ? const Icon(
                                          Icons.bookmark,
                                          size: 22,
                                          color: AppColors.saffron400,
                                        )
                                      : SvgPicture.asset(
                                          'assets/icons/bookmark_outline.svg',
                                          width: 18,
                                          height: 19,
                                          colorFilter: isDark
                                              ? const ColorFilter.mode(
                                                  Colors.white70,
                                                  BlendMode.srcIn,
                                                )
                                              : const ColorFilter.mode(
                                                  grey,
                                                  BlendMode.srcIn,
                                                ),
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
