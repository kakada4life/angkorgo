import 'package:flutter/material.dart';

/// Global theme mode state. Kept deliberately simple (no state-management
/// package) since it's one value the whole app needs to react to.
/// Any widget can listen via ValueListenableBuilder, and toggle it with
/// themeController.value = ThemeMode.dark;
final ValueNotifier<ThemeMode> themeController = ValueNotifier(ThemeMode.light);
