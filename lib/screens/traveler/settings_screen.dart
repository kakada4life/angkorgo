import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/auth_repository.dart';
import '../../data/profile_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/profile.dart';
import '../../theme/app_colors.dart';
import '../../theme/locale_controller.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/suspended_banner.dart';

/// Settings: profile, account, become a host, appearance, sign out.
class SettingsScreen extends StatefulWidget {
  /// false when shown as a bottom-bar tab (there is nothing to go back to).
  final bool showBack;

  const SettingsScreen({super.key, this.showBack = true});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const double _side = 20;

  /// Translated text for the current language.
  AppLocalizations get _l => AppLocalizations.of(context);

  Profile? _profile;
  HostApplication? _application;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final p = await ProfileRepository.me();
      HostApplication? app;
      if (p.isTraveler) app = await ProfileRepository.myApplication();
      if (mounted) {
        setState(() {
          _profile = p;
          _application = app;
        });
      }
    } catch (_) {
      // No profile yet (database not set up) — the screen still works
      // with just the email.
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  /// Runs a database/auth call and shows its error message if it fails.
  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
      return true;
    } on PostgrestException catch (e) {
      _showMessage(e.message);
    } on AuthException catch (e) {
      _showMessage(e.message);
    } catch (e) {
      _showMessage(_l.somethingWentWrong(e));
    }
    return false;
  }

  // ---------------------------------------------------------------- actions

  Future<void> _editProfile() async {
    final name = TextEditingController(text: _profile?.fullName ?? '');
    final phone = TextEditingController(text: _profile?.phone ?? '');
    final saved = await _sheet(
      title: _l.editProfile,
      fields: [
        _SheetField(controller: name, hint: _l.fullName),
        _SheetField(
          controller: phone,
          hint: _l.phoneHint,
          keyboard: TextInputType.phone,
        ),
      ],
      button: _l.save,
      onSave: () => _run(
        () => ProfileRepository.update(fullName: name.text, phone: phone.text),
      ),
    );
    if (saved) {
      _showMessage(_l.profileSaved);
      _load();
    }
  }

  Future<void> _changePassword() async {
    final pass = TextEditingController();
    final again = TextEditingController();
    final saved = await _sheet(
      title: _l.changePassword,
      fields: [
        _SheetField(controller: pass, hint: _l.newPassword, obscure: true),
        _SheetField(
          controller: again,
          hint: _l.repeatNewPassword,
          obscure: true,
        ),
      ],
      button: _l.changePassword,
      onSave: () async {
        if (pass.text.length < 6) {
          _showMessage(_l.passwordTooShort);
          return false;
        }
        if (pass.text != again.text) {
          _showMessage(_l.passwordsDontMatch);
          return false;
        }
        return _run(() => ProfileRepository.changePassword(pass.text));
      },
    );
    if (saved) _showMessage(_l.passwordChanged);
  }

  Future<void> _applyAsHost() async {
    final business = TextEditingController();
    final phone = TextEditingController(text: _profile?.phone ?? '');
    final email = TextEditingController(
      text: AuthRepository.currentEmail ?? '',
    );
    final about = TextEditingController();
    final sent = await _sheet(
      title: _l.becomeHost,
      subtitle: _l.becomeHostIntro,
      fields: [
        _SheetField(controller: business, hint: _l.businessName),
        _SheetField(
          controller: phone,
          hint: _l.phone,
          keyboard: TextInputType.phone,
        ),
        _SheetField(
          controller: email,
          hint: _l.contactEmail,
          keyboard: TextInputType.emailAddress,
        ),
        _SheetField(controller: about, hint: _l.whatDoYouOffer, maxLines: 3),
      ],
      button: _l.sendApplication,
      onSave: () async {
        if (business.text.trim().isEmpty ||
            phone.text.trim().isEmpty ||
            email.text.trim().isEmpty) {
          _showMessage(_l.fillBusinessFields);
          return false;
        }
        return _run(
          () => ProfileRepository.applyAsHost(
            businessName: business.text,
            phone: phone.text,
            email: email.text,
            description: about.text,
          ),
        );
      },
    );
    if (sent) {
      _showMessage(_l.applicationSent);
      _load();
    }
  }

  Future<void> _signOut() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_l.signOutQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_l.stay),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(_l.signOut),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    // Close Settings first so AuthGate's login screen is what shows.
    Navigator.of(context).popUntil((r) => r.isFirst);
    await _run(ProfileRepository.signOut);
  }

  /// A bottom sheet with a few text fields and one button.
  /// Returns true when [onSave] succeeded.
  Future<bool> _sheet({
    required String title,
    String? subtitle,
    required List<_SheetField> fields,
    required String button,
    required Future<bool> Function() onSave,
  }) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        var busy = false;
        return StatefulBuilder(
          builder: (sheetContext, setSheet) => Padding(
            padding: EdgeInsets.fromLTRB(
              _side,
              20,
              _side,
              20 + MediaQuery.of(sheetContext).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.fraunces(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: GoogleFonts.workSans(
                        fontSize: 12,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  for (final f in fields) ...[f, const SizedBox(height: 10)],
                  const SizedBox(height: 6),
                  SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: busy
                          ? null
                          : () async {
                              setSheet(() => busy = true);
                              final ok = await onSave();
                              if (!sheetContext.mounted) return;
                              if (ok) {
                                Navigator.pop(sheetContext, true);
                              } else {
                                setSheet(() => busy = false);
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.saffron400,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(23),
                        ),
                      ),
                      child: busy
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              button,
                              style: GoogleFonts.workSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return result == true;
  }

  // ---------------------------------------------------------------- UI

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final card = isDark ? AppColors.darkSurface : Colors.white;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(_side, 12, _side, 32),
                children: [
                  _header(card, ink),
                  const SizedBox(height: 20),
                  if (_profile?.suspended == true) ...[
                    SuspendedBanner(reason: _profile!.suspendReason),
                    const SizedBox(height: 20),
                  ],
                  _profileCard(card, ink),
                  const SizedBox(height: 20),
                  _SectionLabel(_l.account, ink: ink),
                  _Group(
                    color: card,
                    children: [
                      _Row(
                        icon: Icons.person_outline,
                        title: _l.editProfile,
                        subtitle: _l.editProfileSubtitle,
                        onTap: _editProfile,
                      ),
                      _Row(
                        icon: Icons.lock_outline,
                        title: _l.changePassword,
                        onTap: _changePassword,
                      ),
                    ],
                  ),
                  if (_profile != null && !_profile!.isAdmin) ...[
                    const SizedBox(height: 20),
                    _SectionLabel(_l.hosting, ink: ink),
                    _Group(color: card, children: [_hostRow()]),
                  ],
                  const SizedBox(height: 20),
                  _SectionLabel(_l.appearance, ink: ink),
                  _Group(
                    color: card,
                    children: [_themePicker(ink), _languagePicker(ink)],
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel(_l.about, ink: ink),
                  _Group(
                    color: card,
                    children: [
                      _Row(
                        icon: Icons.info_outline,
                        title: _l.aboutAngkorGo,
                        subtitle: _l.version('1.0'),
                        onTap: () => showAboutDialog(
                          context: context,
                          applicationName: 'AngkorGo',
                          applicationVersion: '1.0',
                          applicationLegalese: _l.aboutLegalese,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    height: 46,
                    child: OutlinedButton.icon(
                      onPressed: _signOut,
                      icon: const Icon(Icons.logout, size: 18),
                      label: Text(
                        _l.signOut,
                        style: GoogleFonts.workSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFC0392B),
                        side: const BorderSide(color: Color(0xFFC0392B)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(23),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(Color card, Color ink) {
    return Row(
      children: [
        if (widget.showBack) ...[
          Semantics(
            button: true,
            label: _l.back,
            child: InkResponse(
              onTap: () => Navigator.of(context).maybePop(),
              child: Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: card, shape: BoxShape.circle),
                child: Transform.flip(
                  flipX: true,
                  child: SvgPicture.asset(
                    'assets/icons/arrow_back_dark.svg',
                    width: 19,
                    height: 19,
                    colorFilter: ColorFilter.mode(ink, BlendMode.srcIn),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
        Text(
          _l.settings,
          style: GoogleFonts.fraunces(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
      ],
    );
  }

  Widget _profileCard(Color card, Color ink) {
    final email = AuthRepository.currentEmail ?? '';
    final name = (_profile?.fullName?.isNotEmpty ?? false)
        ? _profile!.fullName!
        : email.split('@').first;
    final role = _profile?.role;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.saffron400,
            child: Text(
              name.isEmpty ? '?' : name[0].toUpperCase(),
              style: GoogleFonts.fraunces(fontSize: 24, color: Colors.white),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _loading
                ? const LinearProgressIndicator(minHeight: 2)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.fraunces(fontSize: 20, color: ink),
                      ),
                      Text(
                        email,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.workSans(
                          fontSize: 12,
                          color: ink.withValues(alpha: 0.7),
                        ),
                      ),
                      if (role != null) ...[
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x80D9840A),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            _roleName(role),
                            style: GoogleFonts.workSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _hostRow() {
    if (_profile!.isHost) {
      return _Row(
        icon: Icons.storefront_outlined,
        title: _l.youreHost,
        subtitle: _l.youreHostSubtitle,
      );
    }
    final app = _application;
    if (app != null && app.status == 'pending') {
      return _Row(
        icon: Icons.hourglass_top,
        title: _l.applicationPending,
        subtitle: _l.applicationPendingSubtitle,
      );
    }
    return _Row(
      icon: Icons.storefront_outlined,
      title: _l.becomeHost,
      subtitle: app?.status == 'rejected'
          ? '${_l.notApproved}${app!.rejectReason == null ? '' : ': ${app.rejectReason}'} · ${_l.tapToApplyAgain}'
          : _l.becomeHostSubtitle,
      onTap: _applyAsHost,
    );
  }

  String _roleName(String role) => switch (role) {
    'host' => _l.roleHost,
    'admin' => _l.roleAdmin,
    _ => _l.roleTraveler,
  };

  /// Settings → Appearance → Language (English / Khmer / Chinese).
  Widget _languagePicker(Color ink) {
    final current = Localizations.localeOf(context).languageCode;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _l.language,
            style: GoogleFonts.workSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ink,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: [
                for (final e in LocaleController.languages.entries)
                  ButtonSegment(value: e.key, label: Text(e.value)),
              ],
              selected: {current},
              onSelectionChanged: (s) => LocaleController.set(Locale(s.first)),
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: AppColors.saffron400,
                selectedForegroundColor: Colors.white,
                side: const BorderSide(color: AppColors.saffron400),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _themePicker(Color ink) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController,
      builder: (context, mode, _) => Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _l.theme,
              style: GoogleFonts.workSans(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ink,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.phone_android, size: 18),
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
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: AppColors.saffron400,
                  selectedForegroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.saffron400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================================
// Small building blocks
// ======================================================================

class _SectionLabel extends StatelessWidget {
  final String text;
  final Color ink;
  const _SectionLabel(this.text, {required this.ink});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 8),
    child: Text(
      text,
      style: GoogleFonts.workSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: ink.withValues(alpha: 0.7),
      ),
    ),
  );
}

/// White rounded card holding rows, with thin lines between them.
class _Group extends StatelessWidget {
  final Color color;
  final List<Widget> children;
  const _Group({required this.color, required this.children});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              const Divider(height: 1, indent: 52, color: AppColors.line),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  const _Row({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.saffron400),
      title: Text(
        title,
        style: GoogleFonts.workSans(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              style: GoogleFonts.workSans(
                fontSize: 12,
                color: ink.withValues(alpha: 0.7),
              ),
            ),
      trailing: onTap == null
          ? null
          : Icon(Icons.chevron_right, color: ink.withValues(alpha: 0.4)),
    );
  }
}

class _SheetField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final int maxLines;
  final TextInputType? keyboard;
  const _SheetField({
    required this.controller,
    required this.hint,
    this.obscure = false,
    this.maxLines = 1,
    this.keyboard,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      controller: controller,
      obscureText: obscure,
      maxLines: obscure ? 1 : maxLines,
      minLines: 1,
      keyboardType: keyboard,
      style: GoogleFonts.workSans(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: isDark ? AppColors.darkSurface : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.saffron400),
        ),
      ),
    );
  }
}
