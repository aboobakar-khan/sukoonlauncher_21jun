import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../utils/arabic_text_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/screen_time_provider.dart';
import '../providers/theme_provider.dart';

// ═══════════════════════════════════════════════════════════════════════════
// 🕐 APP SESSION TIMER — the "how long?" prompt + the "time's up" overlay.
//
// Orchestration lives in launcher_shell._checkNativeTimers: these widgets only
// FIRE callbacks (onStart / onCloseApp / onExtend / onExit). They never start,
// extend, or end sessions themselves — that single owner avoids the broken
// double-handling that left extend doing nothing.
// ═══════════════════════════════════════════════════════════════════════════

/// "How long do you want to spend?" — shown before a monitored app opens.
///
/// [show] resolves to:
///   • a positive int  → start a session of that many minutes
///   • null            → chose to close / dismissed (stay in Sukoon)
class AppSessionPrompt extends ConsumerStatefulWidget {
  final String packageName;
  final String appName;
  final int defaultMinutes;
  final VoidCallback onCloseApp;
  final void Function(int minutes) onStart;

  const AppSessionPrompt({
    super.key,
    required this.packageName,
    required this.appName,
    required this.defaultMinutes,
    required this.onCloseApp,
    required this.onStart,
  });

  static Future<int?> show(
    BuildContext context, {
    required String packageName,
    required String appName,
    int defaultMinutes = 15,
  }) {
    return showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.88),
      builder: (ctx) => AppSessionPrompt(
        packageName: packageName,
        appName: appName,
        defaultMinutes: defaultMinutes,
        onCloseApp: () => Navigator.pop(ctx),
        onStart: (minutes) => Navigator.pop(ctx, minutes),
      ),
    );
  }

  @override
  ConsumerState<AppSessionPrompt> createState() => _AppSessionPromptState();
}

class _AppSessionPromptState extends ConsumerState<AppSessionPrompt> {
  static const _timeOptions = [5, 15, 30, 60];

  @override
  Widget build(BuildContext context) {
    final accent = ref.watch(themeColorProvider).color;
    final today = ref
        .watch(screenTimeProvider)
        .todayUsage
        .where((e) => e.packageName == widget.packageName)
        .firstOrNull;
    final letter = widget.appName.isNotEmpty
        ? widget.appName[0].toUpperCase()
        : '?';

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          decoration: BoxDecoration(
            color: context.sukoonColors.surface,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34,
                  height: 4,
                  decoration: BoxDecoration(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.14,
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 26),
                // App badge
                Container(
                  width: 58,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    letter,
                    style: TextStyle(
                      color: accent,
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  context.l10n.sessionTimerHowLong(widget.appName),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      -0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.l10n.sessionTimerIntention,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: context.sukoonColors.textSecondary,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                // Time chips — evenly filled row
                Row(
                  children: [
                    for (int i = 0; i < _timeOptions.length; i++) ...[
                      if (i > 0) const SizedBox(width: 10),
                      Expanded(
                        child: _chip(context.l10n, _timeOptions[i], accent),
                      ),
                    ],
                  ],
                ),
                if (today != null && today.usageTime.inMinutes > 0) ...[
                  const SizedBox(height: 18),
                  Text(
                    context.l10n.sessionTimerAlreadyToday(
                      _fmt(context.l10n, today.usageTime),
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: (context.sukoonColors.isLight
                          ? context.sukoonColors.textSecondary
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.3,
                            )),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: widget.onCloseApp,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      foregroundColor: accent,
                      side: BorderSide(color: accent.withValues(alpha: 0.25)),
                    ),
                    child: Text(context.l10n.sessionTimerCloseApp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(AppLocalizations l10n, int minutes, Color accent) {
    final isDefault = minutes == widget.defaultMinutes;
    final label = minutes < 60
        ? l10n.commonMinutesShort(minutes)
        : l10n.commonHoursShort(minutes ~/ 60);
    return GestureDetector(
      onTap: () => widget.onStart(minutes),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isDefault
              ? accent.withValues(alpha: 0.18)
              : context.sukoonColors.textPrimary.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDefault
                ? accent.withValues(alpha: 0.45)
                : context.sukoonColors.textPrimary.withValues(alpha: 0.08),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: isDefault
                ? accent
                : context.sukoonColors.textPrimary.withValues(alpha: 0.78),
          ),
        ),
      ),
    );
  }

  String _fmt(AppLocalizations l10n, Duration d) {
    if (d.inHours > 0) {
      final m = d.inMinutes % 60;
      return m > 0
          ? l10n.commonHoursMinutes(d.inHours, m)
          : l10n.commonHoursShort(d.inHours);
    }
    return l10n.commonMinutesShort(d.inMinutes);
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// ⏰ "TIME'S UP" OVERLAY — compassionate close + extend chips.
// ═══════════════════════════════════════════════════════════════════════════

class TimesUpOverlay extends ConsumerWidget {
  final String appName;
  final int minutesSpent;
  final int extensionsUsed;
  final Duration todayUsage;
  final Duration weekUsage;
  final VoidCallback onExit;
  final void Function(int) onExtend;

  const TimesUpOverlay({
    super.key,
    required this.appName,
    required this.minutesSpent,
    required this.extensionsUsed,
    this.todayUsage = Duration.zero,
    this.weekUsage = Duration.zero,
    required this.onExit,
    required this.onExtend,
  });

  /// Show full-screen. The provided [onExit]/[onExtend] are the single owners
  /// of the session lifecycle (see launcher_shell).
  static void showAsDialog(
    BuildContext context, {
    required String appName,
    required int minutesSpent,
    required int extensionsUsed,
    Duration todayUsage = Duration.zero,
    Duration weekUsage = Duration.zero,
    required VoidCallback onExit,
    required void Function(int) onExtend,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      transitionDuration: const Duration(milliseconds: 360),
      transitionBuilder: (ctx, anim, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
        child: child,
      ),
      pageBuilder: (ctx, _, __) => TimesUpOverlay(
        appName: appName,
        minutesSpent: minutesSpent,
        extensionsUsed: extensionsUsed,
        todayUsage: todayUsage,
        weekUsage: weekUsage,
        onExit: () {
          Navigator.pop(ctx);
          onExit();
        },
        onExtend: (mins) {
          Navigator.pop(ctx);
          onExtend(mins);
        },
      ),
    );
  }

  String _fmt(AppLocalizations l10n, Duration d) {
    if (d.inHours > 0) {
      final m = d.inMinutes % 60;
      return m > 0
          ? l10n.commonHoursMinutesSpace(d.inHours, m)
          : l10n.commonHoursShort(d.inHours);
    }
    return l10n.commonMinutesWord(d.inMinutes);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final accent = ref.watch(themeColorProvider).color;
    final showReflection = extensionsUsed >= 2;

    return Material(
      color: context.sukoonColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '﷽',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: (context.sukoonColors.isLight
                      ? context.sukoonColors.textSecondary
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.5,
                        )),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.sessionTimerTimesUp(appName),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.7,
                  ),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.sessionTimerQuranQuote,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontStyle: ArabicTextUtils.isRtl(context)
                      ? FontStyle.normal
                      : FontStyle.italic,
                  color: (context.sukoonColors.isLight
                      ? context.sukoonColors.textSecondary
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.4,
                        )),
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _StatCol(
                    label: l10n.sessionTimerSpentToday,
                    value: _fmt(l10n, todayUsage),
                  ),
                  const SizedBox(width: 32),
                  _StatCol(
                    label: l10n.sessionTimerLast7Days,
                    value: _fmt(l10n, weekUsage),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              // Primary: leave the app
              GestureDetector(
                onTap: onExit,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: context.sukoonColors.textPrimary,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: Text(
                      l10n.sessionTimerTakeMeOut,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: context.sukoonColors.background,
                        letterSpacing: ArabicTextUtils.safeLetterSpacing(
                          context,
                          0.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                l10n.sessionTimerMoreTime,
                style: TextStyle(
                  fontSize: 12,
                  color: (context.sukoonColors.isLight
                      ? context.sukoonColors.textSecondary
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.25,
                        )),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ExtendChip(
                    label: l10n.sessionTimerAddMinutes(1),
                    accent: accent,
                    onTap: () => onExtend(1),
                  ),
                  if (!showReflection) ...[
                    const SizedBox(width: 10),
                    _ExtendChip(
                      label: l10n.sessionTimerAddMinutes(5),
                      accent: accent,
                      onTap: () => onExtend(5),
                    ),
                    const SizedBox(width: 10),
                    _ExtendChip(
                      label: l10n.sessionTimerAddMinutes(15),
                      accent: accent,
                      onTap: () => onExtend(15),
                    ),
                  ],
                ],
              ),
              if (showReflection) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.03,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFD93025).withValues(alpha: 0.15),
                    ),
                  ),
                  child: Text(
                    l10n.sessionTimerExtendedWarning(extensionsUsed),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: (context.sukoonColors.isLight
                          ? context.sukoonColors.textSecondary
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.4,
                            )),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCol extends StatelessWidget {
  final String label;
  final String value;
  const _StatCol({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: (context.sukoonColors.isLight
                ? context.sukoonColors.textSecondary
                : context.sukoonColors.textPrimary.withValues(alpha: 0.35)),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}

class _ExtendChip extends StatelessWidget {
  final String label;
  final Color accent;
  final VoidCallback onTap;
  const _ExtendChip({
    required this.label,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
        decoration: BoxDecoration(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.09),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: (context.sukoonColors.isLight
                ? context.sukoonColors.textSecondary
                : context.sukoonColors.textPrimary.withValues(alpha: 0.55)),
          ),
        ),
      ),
    );
  }
}
