import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Central theme definition. Headlines use Fraunces (a warm serif with a
/// carved-stone feel), body/UI text uses Work Sans (clean, legible).
class AppTheme {
  AppTheme._();

  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.saffron400,
        secondary: AppColors.saffron300,
        surface: AppColors.creamAlt,
      ),
      textTheme: base.textTheme
          .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink)
          .copyWith(
            headlineMedium: GoogleFonts.fraunces(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              height: 1.15,
              color: AppColors.ink,
            ),
            titleMedium: GoogleFonts.fraunces(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
            bodyMedium: GoogleFonts.workSans(
              fontSize: 14,
              color: AppColors.ink,
            ),
            bodySmall: GoogleFonts.workSans(
              fontSize: 12,
              color: AppColors.inkSoft,
            ),
            labelLarge: GoogleFonts.workSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.saffron400,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.darkAccent,
        secondary: AppColors.saffron300,
        surface: AppColors.darkSurface,
      ),
      textTheme: base.textTheme
          .apply(
            bodyColor: const Color(0xFFEFE7DA),
            displayColor: const Color(0xFFEFE7DA),
          )
          .copyWith(
            headlineMedium: GoogleFonts.fraunces(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              height: 1.15,
              color: const Color(0xFFEFE7DA),
            ),
            titleMedium: GoogleFonts.fraunces(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: const Color(0xFFEFE7DA),
            ),
            bodyMedium: GoogleFonts.workSans(
              fontSize: 14,
              color: const Color(0xFFEFE7DA),
            ),
            bodySmall: GoogleFonts.workSans(
              fontSize: 12,
              color: const Color(0xFFB8AA98),
            ),
            labelLarge: GoogleFonts.workSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkAccent,
          foregroundColor: AppColors.darkBg,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
