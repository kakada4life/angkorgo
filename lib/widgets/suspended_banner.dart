import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/app_localizations.dart';

/// Red box shown at the top of Settings when an admin has suspended
/// this account. The database already blocks what they can't do;
/// this just tells them why.
class SuspendedBanner extends StatelessWidget {
  /// What the admin wrote when suspending (null on an old database).
  final String? reason;

  const SuspendedBanner({super.key, this.reason});

  static const _red = Color(0xFFC0392B);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _red.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _red.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.block, color: _red),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.accountSuspendedTitle,
                  style: GoogleFonts.workSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _red,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l.accountSuspendedBody,
                  style: GoogleFonts.workSans(fontSize: 13, color: _red),
                ),
                if (reason != null && reason!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    l.accountSuspendedReason(reason!),
                    style: GoogleFonts.workSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _red,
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
}
