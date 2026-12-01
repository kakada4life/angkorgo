import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/auth_repository.dart';
import '../../data/profile_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/host/dash_widgets.dart';

/// Host settings (Figma "Setting", "update pwd", "delete acc").
/// Also used by the admin dashboard (Figma "setting_admin") with
/// [showDeleteAccount] off.
class HostSettingsPage extends StatefulWidget {
  final bool showDeleteAccount;
  const HostSettingsPage({super.key, this.showDeleteAccount = true});

  @override
  State<HostSettingsPage> createState() => _HostSettingsPageState();
}

class _HostSettingsPageState extends State<HostSettingsPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _pass2 = TextEditingController();
  bool _savingProfile = false;
  bool _savingPass = false;

  @override
  void initState() {
    super.initState();
    ProfileRepository.me()
        .then((p) {
          _name.text = p.fullName ?? '';
          _phone.text = p.phone ?? '';
        })
        .catchError((_) {});
  }

  @override
  void dispose() {
    for (final c in [_name, _phone, _pass, _pass2]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _saveProfile() async {
    setState(() => _savingProfile = true);
    try {
      await ProfileRepository.update(fullName: _name.text, phone: _phone.text);
      if (mounted) showDashMessage(context, 'Profile saved.');
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _savingProfile = false);
    }
  }

  Future<void> _savePassword() async {
    if (_pass.text.length < 6) {
      showDashMessage(context, 'Password needs at least 6 characters.');
      return;
    }
    if (_pass.text != _pass2.text) {
      showDashMessage(context, 'The two passwords are not the same.');
      return;
    }
    setState(() => _savingPass = true);
    try {
      await ProfileRepository.changePassword(_pass.text);
      _pass.clear();
      _pass2.clear();
      if (mounted) showDashMessage(context, 'Password updated.');
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _savingPass = false);
    }
  }

  Future<void> _deleteAccount() async {
    final confirm = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialog) => AlertDialog(
          title: const Text('Delete your account?'),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your profile, all your listings, their photos, bookings and '
                  'reviews will be deleted forever. This cannot be undone.',
                ),
                const SizedBox(height: 16),
                DashField(
                  controller: confirm,
                  label: 'Type DELETE to confirm',
                  onChanged: (_) => setDialog(() {}),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFC0392B),
              ),
              onPressed: confirm.text.trim() == 'DELETE'
                  ? () => Navigator.pop(context, true)
                  : null,
              child: const Text('Delete forever'),
            ),
          ],
        ),
      ),
    );
    confirm.dispose();
    if (ok != true) return;
    try {
      await ProfileRepository.deleteAccount();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = AuthRepository.currentEmail ?? '';
    final ink = dashInk(context);

    final profile = DashCard(
      title: 'Profile',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Travelers see your name on your listings and review replies.',
            style: GoogleFonts.workSans(
              fontSize: 13,
              color: ink.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          DashField(controller: _name, label: 'Name or business name'),
          const SizedBox(height: 14),
          DashField(
            controller: _phone,
            label: 'Phone',
            hint: '+855 12 000 000',
            keyboard: TextInputType.phone,
          ),
          const SizedBox(height: 14),
          Text(
            'Email: $email',
            style: GoogleFonts.workSans(
              fontSize: 13,
              color: ink.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          DashButton(
            label: 'Save profile',
            busy: _savingProfile,
            onPressed: _saveProfile,
          ),
        ],
      ),
    );

    final password = DashCard(
      title: 'Update password',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DashField(
            controller: _pass,
            label: 'New password',
            obscure: true,
            helper: 'At least 6 characters.',
          ),
          const SizedBox(height: 14),
          DashField(
            controller: _pass2,
            label: 'Repeat new password',
            obscure: true,
          ),
          const SizedBox(height: 16),
          DashButton(
            label: 'Update password',
            busy: _savingPass,
            onPressed: _savePassword,
          ),
        ],
      ),
    );

    final appearance = DashCard(
      title: 'Appearance',
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: themeController,
        builder: (context, mode, _) => SegmentedButton<ThemeMode>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: ThemeMode.system,
              icon: Icon(Icons.computer, size: 18),
              label: Text('System'),
            ),
            ButtonSegment(
              value: ThemeMode.light,
              icon: Icon(Icons.light_mode_outlined, size: 18),
              label: Text('Light'),
            ),
            ButtonSegment(
              value: ThemeMode.dark,
              icon: Icon(Icons.dark_mode_outlined, size: 18),
              label: Text('Dark'),
            ),
          ],
          selected: {mode},
          onSelectionChanged: (s) => themeController.value = s.first,
          style: SegmentedButton.styleFrom(
            selectedBackgroundColor: AppColors.saffron400,
            selectedForegroundColor: Colors.white,
            side: const BorderSide(color: AppColors.saffron400),
          ),
        ),
      ),
    );

    final danger = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0x0FC0392B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x55C0392B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delete account',
            style: GoogleFonts.fraunces(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF9B2C20),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Permanently remove your account and all your listings.',
            style: GoogleFonts.workSans(fontSize: 13, color: ink),
          ),
          const SizedBox(height: 14),
          DashButton(
            label: 'Delete my account',
            icon: Icons.delete_forever_outlined,
            outlined: true,
            danger: true,
            onPressed: _deleteAccount,
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DashPageHeader(title: 'Settings'),
        LayoutBuilder(
          builder: (context, c) {
            const gap = SizedBox(height: 16, width: 16);
            if (c.maxWidth < 900) {
              return Column(
                children: [
                  profile,
                  gap,
                  password,
                  gap,
                  appearance,
                  if (widget.showDeleteAccount) ...[gap, danger],
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: profile),
                gap,
                Expanded(
                  child: Column(
                    children: [
                      password,
                      gap,
                      appearance,
                      if (widget.showDeleteAccount) ...[gap, danger],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
