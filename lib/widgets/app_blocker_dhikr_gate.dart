import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../providers/theme_provider.dart';

enum AppBlockerDhikrAction { pause, delete }

class AppBlockerDhikrGate extends StatefulWidget {
  const AppBlockerDhikrGate({super.key, required this.action});

  final AppBlockerDhikrAction action;

  static const countTarget = 100;

  @override
  State<AppBlockerDhikrGate> createState() => _AppBlockerDhikrGateState();
}

class _AppBlockerDhikrGateState extends State<AppBlockerDhikrGate> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    final l10n = context.l10n;
    final isDelete = widget.action == AppBlockerDhikrAction.delete;
    final accent = isDelete ? colors.danger : colors.accent;

    return AlertDialog(
      key: const ValueKey('app-blocker-dhikr-gate'),
      scrollable: true,
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        isDelete
            ? l10n.hubBlockerDhikrDeleteTitle
            : l10n.hubBlockerDhikrPauseTitle,
        style: TextStyle(
          color: colors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      content: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.hubBlockerDhikrPrompt,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.textSecondary,
                fontSize: 13,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'سُبْحَانَ اللَّهِ',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: accent,
                fontSize: 23,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'SubhanAllah',
              style: TextStyle(
                color: colors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Semantics(
              button: true,
              label: l10n.hubBlockerDhikrTap,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  key: const ValueKey('app-blocker-dhikr-tap'),
                  onTap: _count < AppBlockerDhikrGate.countTarget
                      ? () => setState(() => _count++)
                      : null,
                  customBorder: const CircleBorder(),
                  child: SizedBox.square(
                    dimension: 88,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox.square(
                          dimension: 82,
                          child: CircularProgressIndicator(
                            value: _count / AppBlockerDhikrGate.countTarget,
                            strokeWidth: 3,
                            color: accent,
                            backgroundColor: colors.border,
                          ),
                        ),
                        Text(
                          l10n.hubBlockerDhikrProgress(_count),
                          key: const ValueKey('app-blocker-dhikr-count'),
                          style: TextStyle(
                            color: colors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              l10n.hubBlockerDhikrTap,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.textMuted, fontSize: 11),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.commonCancel),
        ),
        FilledButton.icon(
          key: const ValueKey('app-blocker-dhikr-confirm'),
          onPressed: _count == AppBlockerDhikrGate.countTarget
              ? () => Navigator.of(context).pop(true)
              : null,
          style: FilledButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: colors.onAccent,
            disabledBackgroundColor: colors.border,
            disabledForegroundColor: colors.textMuted,
          ),
          icon: Icon(
            isDelete ? Icons.delete_outline_rounded : Icons.pause_rounded,
            size: 17,
          ),
          label: Text(
            isDelete
                ? l10n.hubBlockerDhikrDeleteAction
                : l10n.hubBlockerDhikrPauseAction,
          ),
        ),
      ],
    );
  }
}
