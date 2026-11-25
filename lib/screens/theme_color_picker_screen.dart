import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../providers/theme_provider.dart';
import '../widgets/swipe_back_wrapper.dart';

/// The app offers one coherent palette in each of its two appearance modes.
class ThemeColorPickerScreen extends ConsumerWidget {
  const ThemeColorPickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.sukoonColors;
    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(title: Text(context.l10n.appearanceTitle)),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: const [AppearanceSelector()],
          ),
        ),
      ),
    );
  }
}

/// Shared by Settings and the appearance route; changing a choice is immediate.
class AppearanceSelector extends ConsumerWidget {
  const AppearanceSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appearance = ref.watch(appearanceProvider);
    final colors = context.sukoonColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (final mode in [AppAppearance.light, AppAppearance.dark])
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: mode == AppAppearance.light ? 6 : 0,
                    start: mode == AppAppearance.dark ? 6 : 0,
                  ),
                  child: _AppearanceOption(
                    mode: mode,
                    selected: appearance == mode,
                    onTap: () => ref
                        .read(appearanceProvider.notifier)
                        .setAppearance(mode),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          context.l10n.appearanceDescription,
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 12,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _AppearanceOption extends StatelessWidget {
  const _AppearanceOption({
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final AppAppearance mode;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    final light = mode == AppAppearance.light;
    final preview = light ? SukoonPalette.light : SukoonPalette.dark;
    final label = light
        ? context.l10n.appearanceLight
        : context.l10n.appearanceDark;
    return Semantics(
      label: label,
      checked: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: Material(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: AnimatedContainer(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: selected ? colors.accent : colors.border,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Column(
              children: [
                Container(
                  height: 74,
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: preview.background,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: preview.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        light
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                        color: preview.accent,
                        size: 18,
                      ),
                      const Spacer(),
                      Container(
                        height: 4,
                        width: 52,
                        decoration: BoxDecoration(
                          color: preview.textPrimary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        height: 4,
                        width: 32,
                        decoration: BoxDecoration(
                          color: preview.textMuted,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      selected
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      color: selected ? colors.accent : colors.textMuted,
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
