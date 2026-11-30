import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: themeController,
        builder: (context, mode, _) {
          final email =
              Supabase.instance.client.auth.currentUser?.email ?? 'Unknown';
          return ListView(
            children: [
              ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person_outline)),
                title: Text(email),
                subtitle: const Text('Signed in'),
              ),
              const Divider(height: 1),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Dark mode'),
                subtitle: const Text(
                  'Match your device, or force it on/off below',
                ),
                value: mode == ThemeMode.dark,
                onChanged: (isDark) {
                  themeController.value = isDark
                      ? ThemeMode.dark
                      : ThemeMode.light;
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Use system setting'),
                value: ThemeMode.system,
                groupValue: mode,
                onChanged: (value) => themeController.value = value!,
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Always light'),
                value: ThemeMode.light,
                groupValue: mode,
                onChanged: (value) => themeController.value = value!,
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Always dark'),
                value: ThemeMode.dark,
                groupValue: mode,
                onChanged: (value) => themeController.value = value!,
              ),
              const Divider(height: 32),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Sign out',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () => Supabase.instance.client.auth.signOut(),
              ),
            ],
          );
        },
      ),
    );
  }
}
