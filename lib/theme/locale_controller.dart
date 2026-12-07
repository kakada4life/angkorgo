import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The app's language. Works like [themeController]:
/// null = follow the phone's language (English if the phone uses
/// something we don't support).
///
/// Change it with `LocaleController.set(const Locale('km'))` — the whole
/// app redraws in the new language and the choice is remembered.
final ValueNotifier<Locale?> localeController = ValueNotifier(null);

class LocaleController {
  LocaleController._();

  static const _key = 'language_code';

  /// The languages shown in Settings → Appearance → Language.
  /// Each name is written in its own language so anyone can find theirs.
  static const languages = <String, String>{
    'en': 'English',
    'km': 'ខ្មែរ',
    'zh': '简体中文',
  };

  /// Call once in main() to load the saved choice.
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_key);
      if (code != null && languages.containsKey(code)) {
        localeController.value = Locale(code);
      }
    } catch (_) {
      // Couldn't read the saved choice — just use the phone's language.
    }
  }

  static Future<void> set(Locale locale) async {
    localeController.value = locale;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, locale.languageCode);
    } catch (_) {
      // Not saved, but it still works until the app is closed.
    }
  }
}
