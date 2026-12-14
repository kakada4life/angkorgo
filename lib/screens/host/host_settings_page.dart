import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/auth_repository.dart';
import '../../data/profile_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/locale_controller.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/host/dash_widgets.dart';
import '../../widgets/suspended_banner.dart';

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
  bool _suspended = false;
  String? _suspendReason;

  /// Translated text for the current language.
  AppLocalizations get _l => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    ProfileRepository.me()
        .then((p) {
          _name.text = p.fullName ?? '';
          _phone.text = p.phone ?? '';
          if (mounted) {
            setState(() {
              _suspended = p.suspended;
              _suspendReason = p.suspendReason;
            });
          }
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
      if (mounted) showDashMessage(context, _l.profileSaved);
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _savingProfile = false);
    }
  }

  Future<void> _savePassword() async {
    if (_pass.text.length < 6) {
      showDashMessage(context, _l.passwordTooShort);
      return;
    }
    if (_pass.text != _pass2.text) {
      showDashMessage(context, _l.passwordsDontMatch);
      return;
    }
    setState(() => _savingPass = true);
    try {
      await ProfileRepository.changePassword(_pass.text);
      _pass.clear();
      _pass2.clear();
      if (mounted) showDashMessage(context, _l.passwordUpdated);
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
          title: Text(_l.deleteAccountQuestion),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_l.deleteAccountWarning),
                const SizedBox(height: 16),
                DashField(
                  controller: confirm,
                  label: _l.typeDeleteToConfirm,
                  onChanged: (_) => setDialog(() {}),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(_l.cancel),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFC0392B),
              ),
              onPressed: confirm.text.trim() == 'DELETE'
                  ? () => Navigator.pop(context, true)
                  : null,
              child: Text(_l.deleteForever),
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

  static final _segmentStyle = SegmentedButton.styleFrom(
    selectedBackgroundColor: AppColors.saffron400,
    selectedForegroundColor: Colors.white,
    side: const BorderSide(color: AppColors.saffron400),
  );

  Widget _smallLabel(String text, Color ink) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: GoogleFonts.workSans(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: ink,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final email = AuthRepository.currentEmail ?? '';
    final ink = dashInk(context);

    final profile = DashCard(
      title: _l.profile,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _l.hostProfileHint,
            style: GoogleFonts.workSans(
              fontSize: 13,
              color: ink.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          DashField(controller: _name, label: _l.nameOrBusiness),
          const SizedBox(height: 14),
          DashField(
            controller: _phone,
            label: _l.phone,
            hint: '+855 12 000 000',
            keyboard: TextInputType.phone,
          ),
          const SizedBox(height: 14),
          Text(
            _l.emailLabel(email),
            style: GoogleFonts.workSans(
              fontSize: 13,
              color: ink.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          DashButton(
            label: _l.saveProfile,
            busy: _savingProfile,
            onPressed: _saveProfile,
          ),
        ],
      ),
    );

    final password = DashCard(
      title: _l.updatePassword,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DashField(
            controller: _pass,
            label: _l.newPassword,
            obscure: true,
            helper: _l.passwordHelper,
          ),
          const SizedBox(height: 14),
          DashField(
            controller: _pass2,
            label: _l.repeatNewPassword,
            obscure: true,
          ),
          const SizedBox(height: 16),
          DashButton(
            label: _l.updatePassword,
            busy: _savingPass,
            onPressed: _savePassword,
          ),
        ],
      ),
    );

    final appearance = DashCard(
      title: _l.appearance,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _smallLabel(_l.theme, ink),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeController,
            builder: (context, mode, _) => SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  icon: const Icon(Icons.computer, size: 18),
                  label: Text(_l.themeSystem),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  icon: const Icon(Icons.light_mode_outlined, size: 18),
                  label: Text(_l.themeLight),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  icon: const Icon(Icons.dark_mode_outlined, size: 18),
                  label: Text(_l.themeDark),
                ),
              ],
              selected: {mode},
              onSelectionChanged: (s) => themeController.value = s.first,
              style: _segmentStyle,
            ),
          ),
          const SizedBox(height: 16),
          _smallLabel(_l.language, ink),
          SegmentedButton<String>(
            showSelectedIcon: false,
            segments: [
              for (final e in LocaleController.languages.entries)
                ButtonSegment(value: e.key, label: Text(e.value)),
            ],
            selected: {Localizations.localeOf(context).languageCode},
            onSelectionChanged: (s) => LocaleController.set(Locale(s.first)),
            style: _segmentStyle,
          ),
        ],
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
            _l.deleteAccount,
            style: GoogleFonts.fraunces(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF9B2C20),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _l.deleteAccountHint,
            style: GoogleFonts.workSans(fontSize: 13, color: ink),
          ),
          const SizedBox(height: 14),
          DashButton(
            label: _l.deleteMyAccount,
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
        DashPageHeader(title: _l.settings),
        if (_suspended) ...[
          SuspendedBanner(reason: _suspendReason),
          const SizedBox(height: 16),
        ],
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
