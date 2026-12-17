import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/auth_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Log in / Sign up. Kept simple: email + password (+ name on sign up).
/// On success AuthGate notices the new session and opens the app.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  /// A message to show the next time this screen opens (set by AuthGate,
  /// e.g. when a traveler is signed out of the web dashboard).
  static String? notice;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _businessCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  bool _isSignUp = false;
  // Phone app: the person picks Traveler or Host. Website: always Host,
  // because travelers only use the phone app.
  bool _asHost = false;
  bool _loading = false;
  bool _hidePassword = true;
  String? _error;

  bool get _hostSignUp => _isSignUp && (kIsWeb || _asHost);

  /// Small text under the "Create account" button.
  String get _signUpNote {
    if (kIsWeb) return _l.authWebNote;
    if (_asHost) return _l.authHostNote;
    return _l.authTravelerNote;
  }

  AppLocalizations get _l => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    _error = AuthScreen.notice;
    AuthScreen.notice = null;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _businessCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _submit() async {
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() => _error = _l.authEnterEmailPassword);
      return;
    }
    if (_isSignUp && password.length < 6) {
      setState(() => _error = _l.passwordTooShort);
      return;
    }
    if (_hostSignUp &&
        (_businessCtrl.text.trim().isEmpty || _phoneCtrl.text.trim().isEmpty)) {
      setState(() => _error = _l.authEnterBusiness);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (_isSignUp) {
        await AuthRepository.signUp(
          email: email,
          password: password,
          fullName: _nameCtrl.text,
          businessName: _hostSignUp ? _businessCtrl.text : null,
          phone: _hostSignUp ? _phoneCtrl.text : null,
        );
        if (!mounted) return;
        // If email confirmation is on in Supabase, there is no session yet.
        if (!AuthRepository.hasSession) {
          _showMessage(_hostSignUp ? _l.authCheckEmailHost : _l.authCheckEmail);
          setState(() => _isSignUp = false);
        } else if (_hostSignUp) {
          _showMessage(_l.authHostApplicationSent);
        }
      } else {
        await AuthRepository.signIn(email: email, password: password);
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) setState(() => _error = _l.authSomethingWrong);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) {
      setState(() => _error = _l.authTypeEmailFirst);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await AuthRepository.resetPassword(email);
      if (mounted) _showMessage(_l.authResetSent(email));
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Wide screens (web dashboards): brand panel on the left, form on the
    // right. Phones: just the form.
    final form = _formView(context);
    if (MediaQuery.sizeOf(context).width < 900) return form;
    return Scaffold(
      body: Row(
        children: [
          const Expanded(child: _BrandPanel()),
          Expanded(child: form),
        ],
      ),
    );
  }

  Widget _formView(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ---- Logo ----
                    Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: const BoxDecoration(
                          color: AppColors.saffron400,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.temple_hindu,
                          color: Colors.white,
                          size: 38,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'AngkorGo',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.fraunces(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _l.authTagline,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.workSans(
                        fontSize: 14,
                        color: AppColors.inkSoft,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // ---- Log in / Sign up switch ----
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          _ModeTab(
                            label: _l.authLogIn,
                            active: !_isSignUp,
                            onTap: () => setState(() {
                              _isSignUp = false;
                              _error = null;
                            }),
                          ),
                          _ModeTab(
                            label: _l.authSignUp,
                            active: _isSignUp,
                            onTap: () => setState(() {
                              _isSignUp = true;
                              _error = null;
                            }),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ---- Traveler or Host? (phone app only) ----
                    if (_isSignUp && !kIsWeb) ...[
                      Text(
                        _l.authSignUpAs,
                        style: GoogleFonts.workSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          children: [
                            _ModeTab(
                              label: _l.roleTraveler,
                              active: !_asHost,
                              onTap: () => setState(() {
                                _asHost = false;
                                _error = null;
                              }),
                            ),
                            _ModeTab(
                              label: _l.roleHost,
                              active: _asHost,
                              onTap: () => setState(() {
                                _asHost = true;
                                _error = null;
                              }),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // ---- Fields ----
                    if (_isSignUp) ...[
                      _Field(
                        controller: _nameCtrl,
                        hint: _l.authYourName,
                        icon: Icons.person_outline,
                        autofill: AutofillHints.name,
                        capitalization: TextCapitalization.words,
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (_hostSignUp) ...[
                      _Field(
                        controller: _businessCtrl,
                        hint: _l.businessName,
                        icon: Icons.storefront_outlined,
                        autofill: AutofillHints.organizationName,
                        capitalization: TextCapitalization.words,
                      ),
                      const SizedBox(height: 12),
                      _Field(
                        controller: _phoneCtrl,
                        hint: _l.phone,
                        icon: Icons.phone_outlined,
                        keyboard: TextInputType.phone,
                        autofill: AutofillHints.telephoneNumber,
                      ),
                      const SizedBox(height: 12),
                    ],
                    _Field(
                      controller: _emailCtrl,
                      hint: _l.authEmail,
                      icon: Icons.mail_outline,
                      keyboard: TextInputType.emailAddress,
                      autofill: AutofillHints.email,
                    ),
                    const SizedBox(height: 12),
                    _Field(
                      controller: _passwordCtrl,
                      hint: _l.authPassword,
                      icon: Icons.lock_outline,
                      obscure: _hidePassword,
                      autofill: _isSignUp
                          ? AutofillHints.newPassword
                          : AutofillHints.password,
                      onSubmitted: (_) => _submit(),
                      suffix: IconButton(
                        tooltip: _hidePassword
                            ? _l.authShowPassword
                            : _l.authHidePassword,
                        onPressed: () =>
                            setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ),
                    if (!_isSignUp)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: _loading ? null : _forgotPassword,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.saffron500,
                          ),
                          child: Text(
                            _l.authForgotPassword,
                            style: GoogleFonts.workSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                    else
                      const SizedBox(height: 12),

                    // ---- Error ----
                    if (_error != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0x1AC0392B),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _error!,
                          style: GoogleFonts.workSans(
                            fontSize: 13,
                            color: const Color(0xFF9B2C20),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // ---- Button ----
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.saffron400,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: _loading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                !_isSignUp
                                    ? _l.authLogIn
                                    : _hostSignUp
                                    ? _l.authCreateHostAccount
                                    : _l.authCreateAccount,
                                style: GoogleFonts.workSans(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                    if (_isSignUp) ...[
                      const SizedBox(height: 14),
                      Text(
                        _signUpNote,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.workSans(
                          fontSize: 12,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ModeTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: active,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active ? AppColors.ink : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              label,
              style: GoogleFonts.workSans(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : AppColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboard;
  final String? autofill;
  final TextCapitalization capitalization;
  final Widget? suffix;
  final ValueChanged<String>? onSubmitted;

  const _Field({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.keyboard,
    this.autofill,
    this.capitalization = TextCapitalization.none,
    this.suffix,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      textCapitalization: capitalization,
      autofillHints: autofill == null ? null : [autofill!],
      onSubmitted: onSubmitted,
      style: GoogleFonts.workSans(fontSize: 15, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.workSans(fontSize: 15, color: AppColors.inkSoft),
        prefixIcon: Icon(icon, size: 20, color: AppColors.inkSoft),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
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

/// Left side of the login page on wide screens.
class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget point(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.saffron200, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.workSans(fontSize: 15, color: AppColors.cream),
            ),
          ),
        ],
      ),
    );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.ink, Color(0xFF4A3622)],
        ),
      ),
      padding: const EdgeInsets.all(56),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.authBrandTitle,
            style: GoogleFonts.fraunces(
              fontSize: 44,
              height: 1.1,
              fontWeight: FontWeight.w600,
              color: AppColors.cream,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l.authBrandSubtitle,
            style: GoogleFonts.workSans(
              fontSize: 16,
              color: AppColors.saffron100,
            ),
          ),
          const SizedBox(height: 36),
          point(Icons.storefront_outlined, l.authBrandPoint1),
          point(Icons.inbox_outlined, l.authBrandPoint2),
          point(Icons.star_outline, l.authBrandPoint3),
        ],
      ),
    );
  }
}
