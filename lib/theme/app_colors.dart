import 'package:flutter/material.dart';

/// AngkorGo color palette.
/// Saffron is the single global brand color (nav, buttons, active states).
/// The category colors are contextual accents — only used when the user
/// is browsing that specific category (City / Mountain / Sea / Countryside).
class AppColors {
  AppColors._();

  // ---- Neutrals ----
  static const cream = Color(0xFFF7F1E4);
  static const creamAlt = Color(0xFFFBF7EE);
  static const ink = Color(0xFF2A2118);
  static const inkSoft = Color(0xFF6B5D4F);
  static const line = Color(0xFFE5D9BF);

  // ---- Saffron (primary brand color) ----
  static const saffron50 = Color(0xFFFCEFD9);
  static const saffron100 = Color(0xFFF6D9A0);
  static const saffron200 = Color(0xFFEFBE64);
  static const saffron300 = Color(0xFFE4A02E);
  static const saffron400 = Color(0xFFD9840A); // base / primary
  static const saffron500 = Color(0xFFB36A06);
  static const saffron600 = Color(0xFF8A5205);

  static const saffronSoft = Color(0xFFFAD6A2); // host reply bubble
  static const star = Color(0xFFE8A020);

  // ---- Status (open now, verified badges) ----
  static const success = Color(0xFF1D8049);
  static const successDark = Color(0xFF0F5D30);
  static const successBg = Color(0x8032A161); // #32A161 at 50%
  static const cardBorder = Color(0xFF757575);

  // ---- Dark mode saffron ----
  static const darkBg = Color(0xFF1C1712);
  static const darkSurface = Color(0xFF26201A);
  static const darkAccent = Color(0xFFE4B65C);

  // ---- Category theme colors (contextual accents only) ----
  static const cityNeon = Color(0xFF7A1FA0);
  static const mountainForest = Color(0xFF3B7A57);
  static const seaside = Color(0xFF17A6B5);
  static const countryside = Color(0xFF8A9A3E);
}
