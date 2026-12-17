import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Shared building blocks for the host (and later admin) web dashboard,
/// so every page looks the same.

/// Width breakpoints for the dashboard.
class Breakpoints {
  static const double phone = 640; // below: drawer menu, 1 column
  static const double wide = 1100; // above: full sidebar, more columns
}

Color dashInk(BuildContext context) =>
    Theme.of(context).textTheme.bodyMedium?.color ?? AppColors.ink;

Color dashCard(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? AppColors.darkSurface
    : Colors.white;

/// Shows the database's message (written for users) in a SnackBar.
void showDashMessage(BuildContext context, Object errorOrText) {
  final l = AppLocalizations.of(context);
  final text = switch (errorOrText) {
    PostgrestException e => e.message,
    AuthException e => e.message,
    StorageException e => e.message,
    FunctionException e => l.dashServerError('${e.status}'),
    String s => s,
    _ => l.somethingWentWrong('$errorOrText'),
  };
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

/// Page title + optional subtitle and action buttons on the right.
class DashPageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> actions;
  const DashPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.fraunces(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: GoogleFonts.workSans(
              fontSize: 14,
              color: ink.withValues(alpha: 0.7),
            ),
          ),
        ],
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.end,
        runSpacing: 12,
        spacing: 16,
        children: [
          heading,
          if (actions.isNotEmpty)
            Wrap(spacing: 10, runSpacing: 10, children: actions),
        ],
      ),
    );
  }
}

/// White rounded panel with an optional title row.
class DashCard extends StatelessWidget {
  final String? title;
  final Widget? trailing;
  final Widget child;
  final EdgeInsets padding;
  const DashCard({
    super.key,
    this.title,
    this.trailing,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: dashCard(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white10
              : AppColors.line,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    title!,
                    style: GoogleFonts.fraunces(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: dashInk(context),
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 14),
          ],
          child,
        ],
      ),
    );
  }
}

/// A big number with a label, e.g. "3 · Pending requests".
class StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String? hint;
  final VoidCallback? onTap;
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.color = AppColors.saffron400,
    this.hint,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    return Material(
      color: dashCard(context),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white10
                  : AppColors.line,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: GoogleFonts.fraunces(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: ink,
                      ),
                    ),
                    Text(
                      label,
                      style: GoogleFonts.workSans(
                        fontSize: 13,
                        color: ink.withValues(alpha: 0.7),
                      ),
                    ),
                    if (hint != null)
                      Text(
                        hint!,
                        style: GoogleFonts.workSans(
                          fontSize: 11,
                          color: ink.withValues(alpha: 0.5),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Coloured status pill used for listings, bookings and reports.
class StatusChip extends StatelessWidget {
  final String status;
  const StatusChip(this.status, {super.key});

  static Color _color(String s) => switch (s) {
    'approved' || 'accepted' || 'earned' => AppColors.success,
    'pending' || 'upcoming' => AppColors.saffron400,
    'rejected' || 'declined' => const Color(0xFFC0392B),
    'suspended' => const Color(0xFF7A1FA0),
    'completed' => AppColors.saffron500,
    _ => const Color(0xFF757575),
  };

  @override
  Widget build(BuildContext context) {
    final label = statusLabel(AppLocalizations.of(context), status);
    final color = _color(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.workSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Friendly message when a list is empty (or failed to load).
class DashEmpty extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;
  const DashEmpty({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: AppColors.saffron300),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.fraunces(fontSize: 18, color: ink),
            ),
            if (message != null) ...[
              const SizedBox(height: 6),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: GoogleFonts.workSans(
                  fontSize: 13,
                  color: ink.withValues(alpha: 0.7),
                ),
              ),
            ],
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}

/// Saffron filled button used across the dashboard.
class DashButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool outlined;
  final bool danger;
  final bool busy;
  const DashButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.outlined = false,
    this.danger = false,
    this.busy = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = danger ? const Color(0xFFC0392B) : AppColors.saffron400;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(22),
    );
    final child = busy
        ? SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: outlined ? color : Colors.white,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: GoogleFonts.workSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          );
    const padding = EdgeInsets.symmetric(horizontal: 18, vertical: 14);
    return outlined
        ? OutlinedButton(
            onPressed: busy ? null : onPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: color,
              side: BorderSide(color: color),
              shape: shape,
              padding: padding,
            ),
            child: child,
          )
        : ElevatedButton(
            onPressed: busy ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              shape: shape,
              padding: padding,
            ),
            child: child,
          );
  }
}

/// Text field styled for the dashboard.
class DashField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final int maxLines;
  final bool obscure;
  final TextInputType? keyboard;
  final String? helper;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  const DashField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.maxLines = 1,
    this.obscure = false,
    this.keyboard,
    this.helper,
    this.maxLength,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final ink = dashInk(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.workSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: obscure ? 1 : maxLines,
          minLines: 1,
          obscureText: obscure,
          keyboardType: keyboard,
          maxLength: maxLength,
          onChanged: onChanged,
          style: GoogleFonts.workSans(fontSize: 14, color: ink),
          decoration: InputDecoration(
            hintText: hint,
            helperText: helper,
            helperMaxLines: 2,
            filled: true,
            fillColor: Theme.of(context).scaffoldBackgroundColor,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppColors.saffron400,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "$18" or "$18.50".
String dashMoney(num v) => v == v.roundToDouble()
    ? '\$${v.toStringAsFixed(0)}'
    : '\$${v.toStringAsFixed(2)}';

// Dates use the app's current language (main.dart sets Intl.defaultLocale).

/// "Wed, 21 Oct 2026"
String dashDate(DateTime d) => DateFormat.yMMMEd().format(d);

/// "Oct 2026"
String dashMonth(DateTime d) => DateFormat.yMMM().format(d);

/// "Oct" — short month name for chart labels.
String dashMonthShort(DateTime d) => DateFormat.MMM().format(d);

/// A database status ('approved', 'pending'…) in the user's language.
String statusLabel(AppLocalizations l, String status) => switch (status) {
  'approved' => l.statusLive,
  'accepted' => l.statusAccepted,
  'pending' => l.statusPending,
  'rejected' => l.statusRejected,
  'declined' => l.statusDeclined,
  'suspended' => l.statusSuspended,
  'cancelled' => l.statusCancelled,
  'completed' => l.statusCompleted,
  'earned' => l.statusEarned,
  'upcoming' => l.statusComingUp,
  _ => status,
};

/// A report reason key (see reportReasons) in the user's language.
String reportReasonLabel(AppLocalizations l, String key) => switch (key) {
  'fake' => l.reasonFake,
  'offensive' => l.reasonOffensive,
  'spam' => l.reasonSpam,
  'scam' => l.reasonScam,
  'unsafe' => l.reasonUnsafe,
  'wrong_info' => l.reasonWrongInfo,
  'bad_treatment' => l.reasonBadTreatment,
  'other' => l.reasonOther,
  _ => key,
};

/// An admin_actions.action ('approve_host', 'place_rejected'…) in the
/// user's language.
String adminActionLabel(AppLocalizations l, String action) => switch (action) {
  'approve_host' => l.actionApproveHost,
  'reject_host' => l.actionRejectHost,
  'suspend_user' => l.actionSuspendUser,
  'unsuspend_user' => l.actionUnsuspendUser,
  'uphold_report' => l.actionUpholdReport,
  'reject_report' => l.actionRejectReport,
  'place_approved' => l.actionPlaceApproved,
  'place_rejected' => l.actionPlaceRejected,
  'place_suspended' => l.actionPlaceSuspended,
  'place_pending' => l.actionPlacePending,
  _ => action.replaceAll('_', ' '),
};

/// A target type ('review', 'place', 'user'…) in the user's language.
String targetTypeLabel(AppLocalizations l, String type) => switch (type) {
  'review' => l.adminTargetReview,
  'place' => l.adminTargetPlace,
  'host_application' => l.adminTargetHostApplication,
  'user' => l.adminTargetUser,
  _ => type.replaceAll('_', ' '),
};

/// A role ('traveler', 'host', 'admin') in the user's language.
String roleLabel(AppLocalizations l, String role) => switch (role) {
  'traveler' => l.roleTraveler,
  'host' => l.roleHost,
  'admin' => l.roleAdmin,
  _ => role,
};

/// A mood key ('city', 'sea'…) in the user's language.
String moodLabel(AppLocalizations l, String mood) => switch (mood) {
  'city' => l.moodCity,
  'mountain' => l.moodMountain,
  'sea' => l.moodSea,
  'countryside' => l.moodCountryside,
  _ => mood,
};

/// Asks for a reason before a decision. Returns null when cancelled,
/// otherwise the typed text (may be empty when [required] is false).
Future<String?> askDashReason(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  String? message,
  String hint = '',
  bool required = true,
  bool danger = false,
}) async {
  final ctrl = TextEditingController();
  final l = AppLocalizations.of(context);
  final result = await showDialog<String>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setDialog) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: 460,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (message != null) ...[
                Text(message),
                const SizedBox(height: 14),
              ],
              DashField(
                controller: ctrl,
                label: required ? l.reasonRequired : l.noteOptional,
                hint: hint,
                maxLines: 3,
                onChanged: (_) => setDialog(() {}),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.cancel),
          ),
          TextButton(
            style: danger
                ? TextButton.styleFrom(foregroundColor: const Color(0xFFC0392B))
                : null,
            onPressed: required && ctrl.text.trim().isEmpty
                ? null
                : () => Navigator.pop(context, ctrl.text.trim()),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ),
  );
  ctrl.dispose();
  return result;
}

/// Small grey "label: value" line used in admin cards.
class DashInfoLine extends StatelessWidget {
  final IconData icon;
  final String text;
  const DashInfoLine(this.icon, this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final muted = dashInk(context).withValues(alpha: 0.7);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: muted),
          const SizedBox(width: 8),
          Expanded(
            child: SelectableText(
              text,
              style: GoogleFonts.workSans(fontSize: 13, color: muted),
            ),
          ),
        ],
      ),
    );
  }
}

/// Load-on-demand list page: shows a spinner, an error card, or [builder].
class DashFuture<T> extends StatelessWidget {
  final Future<T> future;
  final Widget Function(T data) builder;
  final VoidCallback? onRetry;
  const DashFuture({
    super.key,
    required this.future,
    required this.builder,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(60),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError) {
          final e = snap.error;
          final l = AppLocalizations.of(context);
          return DashCard(
            child: DashEmpty(
              icon: Icons.cloud_off,
              title: l.dashCouldNotLoadPage,
              message: e is PostgrestException ? e.message : '$e',
              action: onRetry == null
                  ? null
                  : DashButton(label: l.tryAgain, onPressed: onRetry),
            ),
          );
        }
        return builder(snap.data as T);
      },
    );
  }
}

/// Saffron segmented tabs used on list pages.
class DashTabs<T> extends StatelessWidget {
  final Map<T, String> tabs;
  final T selected;
  final ValueChanged<T> onChanged;
  const DashTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SegmentedButton<T>(
        showSelectedIcon: false,
        segments: [
          for (final e in tabs.entries)
            ButtonSegment(value: e.key, label: Text(e.value)),
        ],
        selected: {selected},
        onSelectionChanged: (s) => onChanged(s.first),
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: AppColors.saffron400,
          selectedForegroundColor: Colors.white,
          side: const BorderSide(color: AppColors.saffron400),
        ),
      ),
    );
  }
}
