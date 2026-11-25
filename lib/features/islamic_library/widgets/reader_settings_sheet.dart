import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../library_localizations.dart';
import '../providers/book_provider.dart';
import '../providers/reader_settings_provider.dart';
import 'seerah_ui.dart';

/// One home for appearance, typography, and book language.
Future<void> showSeerahSettings(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _ReaderSettingsSheet(),
    );

class ReaderSettingsButton extends StatelessWidget {
  final ReaderPalette palette;

  const ReaderSettingsButton({super.key, required this.palette});

  @override
  Widget build(BuildContext context) => SeerahIconButton(
    palette: palette,
    icon: Icons.text_fields_rounded,
    tooltip: context.l10n.libraryReadingSettings,
    onPressed: () => showSeerahSettings(context),
  );
}

/// Retained for callers that used the old quick picker. Settings now live in
/// one place, so opening it never presents a second, competing theme interface.
class ReaderThemeQuickSheet extends StatelessWidget {
  const ReaderThemeQuickSheet({super.key});

  @override
  Widget build(BuildContext context) => const _ReaderSettingsSheet();
}

class _ReaderSettingsSheet extends ConsumerWidget {
  const _ReaderSettingsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final notifier = ref.read(readerSettingsProvider.notifier);
    final p = settings.palette;
    final book = ref.watch(bookProvider).asData?.value;
    final paragraphs = book?.chapters
        .expand((chapter) => chapter.topics)
        .expand((topic) => topic.paragraphs)
        .where((paragraph) => paragraph.text.trim().isNotEmpty)
        .take(1)
        .toList();
    final preview = paragraphs == null || paragraphs.isEmpty
        ? null
        : paragraphs.first.text;

    return Material(
      color: p.bg,
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.91,
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 28,
                    height: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: p.divider,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          context.l10n.libraryReadingSettings,
                          style: SeerahType.title(context, p, size: 26),
                        ),
                      ),
                    ),
                    SeerahIconButton(
                      palette: p,
                      icon: Icons.close_rounded,
                      tooltip: context.l10n.commonClose,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                if (preview != null) ...[
                  const SizedBox(height: 20),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      preview,
                      maxLines: 3,
                      overflow: TextOverflow.fade,
                      style: SeerahType.body(
                        p,
                        size: settings.fontSize,
                        height: settings.lineHeight,
                      ),
                    ),
                  ),
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Divider(height: 1, color: p.divider),
                ),
                _SectionLabel(
                  text: context.l10n.settingsFontSize,
                  palette: p,
                  trailing: '${settings.fontSize.round()}',
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    SeerahIconButton(
                      palette: p,
                      icon: Icons.remove_rounded,
                      tooltip: '${context.l10n.settingsFontSize} −',
                      onPressed: settings.fontSize > 15
                          ? () => notifier.setFontSize(settings.fontSize - 1)
                          : null,
                    ),
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: p.accent,
                          inactiveTrackColor: p.divider,
                          thumbColor: p.accent,
                          overlayColor: p.accent.withValues(alpha: 0.1),
                          trackHeight: 2,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 7,
                          ),
                        ),
                        child: Slider(
                          value: settings.fontSize,
                          min: 15,
                          max: 24,
                          divisions: 9,
                          label: '${settings.fontSize.round()}',
                          semanticFormatterCallback: (value) =>
                              '${value.round()}',
                          onChanged: notifier.setFontSize,
                        ),
                      ),
                    ),
                    SeerahIconButton(
                      palette: p,
                      icon: Icons.add_rounded,
                      tooltip: '${context.l10n.settingsFontSize} +',
                      onPressed: settings.fontSize < 24
                          ? () => notifier.setFontSize(settings.fontSize + 1)
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _SectionLabel(
                  text: context.l10n.libraryReadingTheme,
                  palette: p,
                ),
                const SizedBox(height: 12),
                _ThemeSwatches(
                  current: settings.theme,
                  palette: p,
                  onPick: notifier.setTheme,
                ),
                const SizedBox(height: 24),
                _SectionLabel(
                  text: context.l10n.libraryLineSpacing,
                  palette: p,
                ),
                const SizedBox(height: 10),
                _SpacingChoices(
                  current: settings.lineSpacing,
                  palette: p,
                  onPick: notifier.setLineSpacing,
                ),
                const SizedBox(height: 28),
                _SectionLabel(
                  text: context.l10n.libraryReadingLanguage,
                  palette: p,
                ),
                const SizedBox(height: 10),
                LanguageSegment(palette: p),
                const SizedBox(height: 12),
                Text(
                  context.l10n.libraryBookLanguageNotice,
                  style: SeerahType.label(
                    context,
                    p,
                    size: 13,
                    color: p.textMuted,
                  ).copyWith(height: 1.55),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  final ReaderPalette palette;
  final String? trailing;

  const _SectionLabel({
    required this.text,
    required this.palette,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          text,
          style: SeerahType.label(
            context,
            palette,
            size: 14,
            weight: FontWeight.w600,
          ),
        ),
      ),
      if (trailing != null)
        Text(
          trailing!,
          style: SeerahType.label(
            context,
            palette,
            size: 14,
            color: palette.textMuted,
          ),
        ),
    ],
  );
}

class _ThemeSwatches extends StatelessWidget {
  final ReaderTheme current;
  final ReaderPalette palette;
  final ValueChanged<ReaderTheme> onPick;

  const _ThemeSwatches({
    required this.current,
    required this.palette,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = MediaQuery.textScalerOf(context).scale(14) > 20 ? 2 : 3;
      final width = (constraints.maxWidth - 8 * (columns - 1)) / columns;
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final theme in ReaderTheme.values)
            SizedBox(
              width: width,
              child: _ThemeSwatch(
                theme: theme,
                selected: current == theme,
                palette: palette,
                onTap: () => onPick(theme),
              ),
            ),
        ],
      );
    },
  );
}

class _ThemeSwatch extends StatelessWidget {
  final ReaderTheme theme;
  final bool selected;
  final ReaderPalette palette;
  final VoidCallback onTap;

  const _ThemeSwatch({
    required this.theme,
    required this.selected,
    required this.palette,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final swatch = kReaderPalettes[theme]!;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsetsDirectional.fromSTEB(8, 10, 4, 10),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: swatch.bg,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? palette.accent : palette.divider,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: selected
                    ? Icon(Icons.check_rounded, size: 15, color: swatch.text)
                    : null,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.libraryLabel(swatch.label),
                  style: SeerahType.label(
                    context,
                    palette,
                    size: 13,
                    weight: selected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpacingChoices extends StatelessWidget {
  final LineSpacingMode current;
  final ReaderPalette palette;
  final ValueChanged<LineSpacingMode> onPick;

  const _SpacingChoices({
    required this.current,
    required this.palette,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final labels = [
      context.l10n.clockStyleCompactName,
      context.l10n.libraryComfortable,
      context.l10n.libraryRelaxed,
    ];
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 20;
    final choices = [
      for (final spacing in LineSpacingMode.values)
        _TextChoice(
          label: labels[spacing.index],
          selected: current == spacing,
          palette: palette,
          onTap: () => onPick(spacing),
        ),
    ];
    if (largeText) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: choices,
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final choice in choices) Expanded(child: choice)],
    );
  }
}

class _TextChoice extends StatelessWidget {
  final String label;
  final String? subtitle;
  final bool selected;
  final ReaderPalette palette;
  final VoidCallback onTap;

  const _TextChoice({
    required this.label,
    required this.selected,
    required this.palette,
    required this.onTap,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    child: InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 52),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: selected ? 2 : 1,
              color: selected ? palette.accent : palette.divider,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              style: SeerahType.label(
                context,
                palette,
                size: 14,
                weight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? palette.text : palette.textMuted,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 3),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: SeerahType.label(
                  context,
                  palette,
                  size: 13,
                  color: palette.textMuted,
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

class LanguageSegment extends ConsumerWidget {
  final ReaderPalette palette;

  const LanguageSegment({super.key, required this.palette});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(readerLanguageProvider);
    final notifier = ref.read(readerLanguageProvider.notifier);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _TextChoice(
            label: context.l10n.languageEnglish,
            subtitle: context.l10n.libraryOriginal,
            selected: current == ReaderLanguage.english,
            palette: palette,
            onTap: () => notifier.setLanguage(ReaderLanguage.english),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _TextChoice(
            label: context.l10n.libraryHinglish,
            subtitle: context.l10n.libraryRomanUrdu,
            selected: current == ReaderLanguage.hinglish,
            palette: palette,
            onTap: () => notifier.setLanguage(ReaderLanguage.hinglish),
          ),
        ),
      ],
    );
  }
}

/// Compatibility entry point: all reading preferences now share one sheet.
class ReaderLanguageQuickSheet extends StatelessWidget {
  const ReaderLanguageQuickSheet({super.key});

  @override
  Widget build(BuildContext context) => const _ReaderSettingsSheet();
}
