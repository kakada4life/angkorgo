import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

enum TripMood { city, mountain, sea, countryside }

class MoodInfo {
  final String key; // matches the place_mood column value in Supabase
  final String label;
  final Color color;
  final Color colorDark;
  final IconData icon;
  final String headline;
  final String tagline;

  /// Screen background (top → bottom) when this mood is picked on the
  /// See / Eat / Do screens. Taken from the Figma mood frames.
  final List<Color> background;

  const MoodInfo({
    required this.key,
    required this.label,
    required this.color,
    required this.colorDark,
    required this.icon,
    required this.headline,
    required this.tagline,
    required this.background,
  });
}

const Map<TripMood, MoodInfo> moodData = {
  TripMood.city: MoodInfo(
    key: 'city',
    label: 'City Night',
    color: AppColors.cityNeon,
    colorDark: Color(0xFF4A1268),
    icon: Icons.nightlife_outlined,
    headline: 'Phnom Penh after dark',
    tagline: 'Riverside lights, night markets, karaoke streets.',
    background: [Color(0xFF3F86B5), Color(0xFF60878B), Color(0xFFB38E2C)],
  ),
  TripMood.mountain: MoodInfo(
    key: 'mountain',
    label: 'Mountain',
    color: AppColors.mountainForest,
    colorDark: Color(0xFF244A34),
    icon: Icons.terrain_outlined,
    headline: 'Misty highlands',
    tagline: 'Mondulkiri & Ratanakiri — cool air, waterfalls, forest.',
    background: [Color(0xFF244A34), AppColors.mountainForest],
  ),
  TripMood.sea: MoodInfo(
    key: 'sea',
    label: 'Seaside',
    color: AppColors.seaside,
    colorDark: Color(0xFF0E5E6E),
    icon: Icons.water_outlined,
    headline: 'Island days',
    tagline: 'Kep, Sihanoukville, Koh Rong — clear water, slow mornings.',
    background: [Color(0xFF0E5E6E), AppColors.seaside],
  ),
  TripMood.countryside: MoodInfo(
    key: 'countryside',
    label: 'Countryside',
    color: AppColors.countryside,
    colorDark: Color(0xFF6B6A22),
    icon: Icons.grass_outlined,
    headline: 'Rice field roads',
    tagline: 'Provincial back roads, paddies, quiet villages.',
    background: [Color(0xFF6B6A22), AppColors.countryside],
  ),
};

/// The compact prompt shown on Home — not the mood picker itself anymore,
/// just an entry point into the dedicated MoodScreen.
class MoodPromptCard extends StatelessWidget {
  final VoidCallback onTap;
  const MoodPromptCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.saffron50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.saffron200),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.explore_outlined,
                color: AppColors.saffron600,
                size: 22,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "What's your mood?",
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Pick your mood to find the best places for you',
                      style: TextStyle(fontSize: 12, color: AppColors.inkSoft),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.saffron600),
            ],
          ),
        ),
      ),
    );
  }
}
