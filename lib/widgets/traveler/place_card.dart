import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// A single place tile — used in "Popular this week" and "Near you" rows.
/// [width] lets the tablet layout render this wider inside a grid instead
/// of a fixed-width horizontal scroll item.
class PlaceCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final String badge; // "See" / "Eat" / "Do"
  final String? photoUrl;
  final double width;
  final double photoHeight;
  final VoidCallback? onTap;

  const PlaceCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.badge,
    this.photoUrl,
    this.width = 150,
    this.photoHeight = 110,
    this.onTap,
  });

  Widget _photo() {
    // Same gradient used as both the "no photo yet" state and the
    // loading/error fallback, so it never looks broken either way.
    final placeholder = Container(
      width: width,
      height: photoHeight,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.saffron200, AppColors.saffron400],
        ),
      ),
    );

    if (photoUrl == null || photoUrl!.isEmpty) return placeholder;

    return Image.network(
      photoUrl!,
      width: width,
      height: photoHeight,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return placeholder;
      },
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: _photo(),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11.5, color: AppColors.inkSoft),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
