import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'l10n/app_localizations.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'theme/locale_controller.dart';
import 'screens/auth/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://jfdmjetitbejqdjllvys.supabase.co',
    anonKey: 'sb_publishable_wJjWbQ01iedMbAuBzOsg3g_MvVRdT3b',
  );
  await LocaleController.load();

  runApp(const AngkorGoApp());
}

class AngkorGoApp extends StatelessWidget {
  const AngkorGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Redraw the whole app when the theme OR the language changes.
    return ListenableBuilder(
      listenable: Listenable.merge([themeController, localeController]),
      builder: (context, _) {
        return MaterialApp(
          title: 'AngkorGo',
          debugShowCheckedModeBanner: false,
          themeMode: themeController.value,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          locale: localeController.value,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // Dates (e.g. "Wed, 21 Oct") follow the chosen language too.
          builder: (context, child) {
            Intl.defaultLocale = Localizations.localeOf(context).toString();
            return child!;
          },
          home: const AuthGate(),
        );
      },
    );
  }
}
