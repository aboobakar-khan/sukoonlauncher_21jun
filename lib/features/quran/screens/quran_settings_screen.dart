import '../../../l10n/l10n.dart';
import '../../islamic_library/library_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/quran_provider.dart';
import '../providers/quran_reader_theme.dart';
import '../providers/quran_settings_provider.dart';
import '../services/alquran_api_service.dart';
import '../../../providers/arabic_font_provider.dart';
import '../../../providers/tafseer_edition_provider.dart';
import '../../../providers/islamic_theme_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../widgets/swipe_back_wrapper.dart';
import 'app_theme_screen.dart';

/// Quran settings screen — language, reciter, translation toggle, offline downloads
class QuranSettingsScreen extends ConsumerWidget {
  const QuranSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(quranSettingsProvider);
    final tc = IslamicThemeColors.fromPalette(context.sukoonColors);

    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: tc.background,
        body: SafeArea(
          child: Column(
            children: [
              // ── Header ──
              _buildHeader(context, tc),

              // ── Settings List ──
              Expanded(
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  children: [
                    // ── APPEARANCE Section ──
                    _buildSectionLabel(
                      context.l10n.settingsSectionAppearance,
                      tc,
                    ),
                    const SizedBox(height: 10),
                    _buildNavTile(
                      context: context,
                      tc: tc,
                      icon: Icons.palette_outlined,
                      title: context.l10n.libraryAppTheme,
                      // Appearance is intentionally a single global choice.
                      // Keep this summary focused on the two supported modes;
                      // reader palettes and legacy named-theme data must not
                      // surface a third theme selector here.
                      subtitle:
                          ref.watch(appearanceProvider) == AppAppearance.light
                          ? context.l10n.appearanceLight
                          : context.l10n.appearanceDark,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AppThemeScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    _buildSectionLabel(context.l10n.libraryReadingTheme, tc),
                    const SizedBox(height: 10),
                    _QuranThemeSelector(
                      current: settings.readerTheme,
                      isLight: context.sukoonColors.isLight,
                      tc: tc,
                      onPick: ref
                          .read(quranSettingsProvider.notifier)
                          .setReaderTheme,
                    ),
                    const SizedBox(height: 28),

                    // ── TRANSLATION Section ──
                    _buildSectionLabel(context.l10n.libraryTRANSLATION, tc),
                    const SizedBox(height: 10),

                    // Translation toggle
                    _buildToggleTile(
                      tc: tc,
                      icon: Icons.translate_rounded,
                      title: context.l10n.libraryShowTranslation,
                      subtitle: context
                          .l10n
                          .libraryDisplayVerseTranslationBelowArabic,
                      value: settings.showTranslation,
                      onChanged: (val) {
                        ref
                            .read(quranSettingsProvider.notifier)
                            .setShowTranslation(val);
                      },
                    ),
                    const SizedBox(height: 8),

                    // Language selector
                    _LanguageSelectorTile(settings: settings, tc: tc),
                    const SizedBox(height: 28),

                    // ── AUDIO Section ──
                    _buildSectionLabel(context.l10n.libraryAUDIORECITATION, tc),
                    const SizedBox(height: 10),
                    _ReciterSelectorTile(settings: settings, tc: tc),
                    const SizedBox(height: 28),

                    // ── READING Section ──
                    _buildSectionLabel(context.l10n.libraryREADING, tc),
                    const SizedBox(height: 10),

                    // Arabic Font selector
                    _ArabicFontSelectorTile(tc: tc),
                    const SizedBox(height: 8),

                    // Tafseer Edition selector
                    _TafseerEditionSelectorTile(tc: tc),
                    const SizedBox(height: 28),

                    // ── OFFLINE Section ──
                    _buildSectionLabel(
                      context.l10n.libraryOFFLINEDOWNLOADS,
                      tc,
                    ),
                    const SizedBox(height: 10),
                    _OfflineDownloadSection(tc: tc),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, IslamicThemeColors tc) {
    return Container(
      padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
      color: tc.background,
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: tc.text, size: 22),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.settings_rounded,
            color: tc.accent.withValues(alpha: 0.6),
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            context.l10n.libraryQuranSettings,
            style: TextStyle(
              color: tc.text,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label, IslamicThemeColors tc) {
    return Text(
      label,
      style: TextStyle(
        color: tc.textSecondary.withValues(alpha: 0.45),
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildToggleTile({
    required IslamicThemeColors tc,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: tc.surface.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tc.surface.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: tc.green.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: tc.green.withValues(alpha: 0.6), size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: tc.text.withValues(alpha: 0.85),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: tc.textSecondary.withValues(alpha: 0.45),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: tc.green,
            activeTrackColor: tc.green.withValues(alpha: 0.3),
            inactiveThumbColor: tc.textSecondary.withValues(alpha: 0.3),
            inactiveTrackColor: tc.surface.withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildNavTile({
    required BuildContext context,
    required IslamicThemeColors tc,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tc.surface.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tc.green.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: tc.green.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: tc.text.withValues(alpha: 0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: tc.textSecondary.withValues(alpha: 0.45),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: tc.textSecondary.withValues(alpha: 0.35),
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuranThemeSelector extends StatelessWidget {
  final QuranReaderTheme current;
  final bool isLight;
  final IslamicThemeColors tc;
  final ValueChanged<QuranReaderTheme> onPick;

  const _QuranThemeSelector({
    required this.current,
    required this.isLight,
    required this.tc,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const columns = 3;
      const gap = 8.0;
      final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final theme in QuranReaderTheme.values)
            SizedBox(
              width: width,
              child: _QuranThemeSwatch(
                theme: theme,
                selected: current == theme,
                isLight: isLight,
                tc: tc,
                onTap: () => onPick(theme),
              ),
            ),
        ],
      );
    },
  );
}

class _QuranThemeSwatch extends StatelessWidget {
  final QuranReaderTheme theme;
  final bool selected;
  final bool isLight;
  final IslamicThemeColors tc;
  final VoidCallback onTap;

  const _QuranThemeSwatch({
    required this.theme,
    required this.selected,
    required this.isLight,
    required this.tc,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final definition = quranReaderThemes[theme]!;
    final preview = definition.colorsFor(
      isLight ? AppAppearance.light : AppAppearance.dark,
    );
    return Semantics(
      label: definition.label,
      selected: selected,
      button: true,
      child: Material(
        color: preview.background,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 68,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: selected ? tc.green : tc.border,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    for (final color in definition.previewColors)
                      Container(
                        width: 10,
                        height: 10,
                        margin: const EdgeInsetsDirectional.only(end: 5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: color,
                          border: Border.all(
                            color: preview.text.withValues(alpha: 0.15),
                          ),
                        ),
                      ),
                    const Spacer(),
                    if (selected)
                      Icon(
                        Icons.check_circle_rounded,
                        size: 15,
                        color: preview.accent,
                      ),
                  ],
                ),
                const Spacer(),
                Text(
                  definition.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: preview.text,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Language Selector Tile
// ─────────────────────────────────────────────

class _LanguageSelectorTile extends ConsumerWidget {
  final QuranSettings settings;
  final IslamicThemeColors tc;

  const _LanguageSelectorTile({required this.settings, required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => _showLanguagePicker(context, ref),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tc.surface.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tc.accent.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.language_rounded,
                color: tc.accent.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.libraryTranslationLanguage,
                    style: TextStyle(
                      color: tc.text.withValues(alpha: 0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    settings.translationName,
                    style: TextStyle(
                      color: tc.green.withValues(alpha: 0.7),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: tc.textSecondary.withValues(alpha: 0.3),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, WidgetRef ref) {
    final tc = ref.read(islamicThemeColorsProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: tc.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.85,
        expand: false,
        builder: (ctx, scrollCtrl) => Consumer(
          builder: (ctx, innerRef, _) {
            final settings = innerRef.watch(quranSettingsProvider);
            final langsValue = innerRef.watch(quranLanguagesProvider);

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: tc.textSecondary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Icon(
                        Icons.language_rounded,
                        color: tc.accent.withValues(alpha: 0.6),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.l10n.libraryTranslationLanguage,
                        style: TextStyle(
                          color: tc.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.librarySelectTheLanguageForQuranTranslation,
                    style: TextStyle(
                      color: tc.textSecondary.withValues(alpha: 0.5),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: langsValue.when(
                      data: (languages) {
                        if (languages.isEmpty) {
                          return Center(
                            child: Text(
                              context.l10n.libraryNoLanguagesAvailable,
                              style: TextStyle(
                                color: tc.textSecondary.withValues(alpha: 0.5),
                              ),
                            ),
                          );
                        }
                        return ListView.builder(
                          controller: scrollCtrl,
                          itemCount: languages.length,
                          itemBuilder: (ctx, i) {
                            final lang = languages[i];
                            final isSelected =
                                settings.translationLang == lang.code;
                            return GestureDetector(
                              onTap: () {
                                innerRef
                                    .read(quranSettingsProvider.notifier)
                                    .setTranslationLanguage(
                                      lang.code,
                                      lang.name,
                                    );
                                Navigator.pop(ctx);
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 6),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? tc.green.withValues(alpha: 0.08)
                                      : tc.surface.withValues(alpha: 0.35),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? tc.green.withValues(alpha: 0.3)
                                        : tc.surface.withValues(alpha: 0.5),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            lang.name,
                                            style: TextStyle(
                                              color: isSelected
                                                  ? tc.text
                                                  : tc.textSecondary,
                                              fontSize: 15,
                                              fontWeight: isSelected
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                            ),
                                          ),
                                          if (lang.nativeName.isNotEmpty &&
                                              lang.nativeName != lang.name)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 2,
                                              ),
                                              child: Text(
                                                lang.nativeName,
                                                style: TextStyle(
                                                  color: tc.textSecondary
                                                      .withValues(alpha: 0.5),
                                                  fontSize: 13,
                                                ),
                                                textDirection: lang.isRtl
                                                    ? TextDirection.rtl
                                                    : TextDirection.ltr,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    if (lang.isRtl)
                                      Padding(
                                        padding:
                                            const EdgeInsetsDirectional.only(
                                              end: 8,
                                            ),
                                        child: Text(
                                          context.l10n.libraryRTL,
                                          style: TextStyle(
                                            color: tc.accent.withValues(
                                              alpha: 0.4,
                                            ),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    if (isSelected)
                                      Icon(
                                        Icons.check_circle_rounded,
                                        color: tc.green.withValues(alpha: 0.7),
                                        size: 20,
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      loading: () => Center(
                        child: CircularProgressIndicator(
                          color: tc.green.withValues(alpha: 0.5),
                        ),
                      ),
                      error: (_, _) => Center(
                        child: Text(
                          context.l10n.libraryCouldNotLoadLanguages,
                          style: TextStyle(color: tc.textSecondary),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Reciter Selector Tile
// ─────────────────────────────────────────────

class _ReciterSelectorTile extends ConsumerWidget {
  final QuranSettings settings;
  final IslamicThemeColors tc;

  const _ReciterSelectorTile({required this.settings, required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => _showReciterPicker(context, ref),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tc.surface.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tc.green.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.headphones_rounded,
                color: tc.green.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.libraryAudioReciter,
                    style: TextStyle(
                      color: tc.text.withValues(alpha: 0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    settings.selectedReciterName,
                    style: TextStyle(
                      color: tc.green.withValues(alpha: 0.7),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: tc.textSecondary.withValues(alpha: 0.3),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  void _showReciterPicker(BuildContext context, WidgetRef ref) {
    final tc = ref.read(islamicThemeColorsProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: tc.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Consumer(
        builder: (ctx, innerRef, _) {
          final settings = innerRef.watch(quranSettingsProvider);
          final recitersAsync = innerRef.watch(availableRecitersProvider);

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: tc.textSecondary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Icon(
                      Icons.headphones_rounded,
                      color: tc.green.withValues(alpha: 0.6),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      context.l10n.libraryAudioReciter,
                      style: TextStyle(
                        color: tc.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.libraryChooseYourPreferredQuranReciter,
                  style: TextStyle(
                    color: tc.textSecondary.withValues(alpha: 0.5),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 16),
                recitersAsync.when(
                  data: (reciters) {
                    return Column(
                      children: reciters.map((reciter) {
                        final isSelected =
                            settings.selectedReciterKey == reciter.key;
                        return GestureDetector(
                          onTap: () {
                            innerRef
                                .read(quranSettingsProvider.notifier)
                                .setReciter(reciter.key, reciter.name);
                            Navigator.pop(ctx);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? tc.green.withValues(alpha: 0.08)
                                  : tc.surface.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? tc.green.withValues(alpha: 0.3)
                                    : tc.surface.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isSelected
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  color: isSelected
                                      ? tc.green
                                      : tc.textSecondary.withValues(alpha: 0.3),
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    reciter.name,
                                    style: TextStyle(
                                      color: isSelected
                                          ? tc.text
                                          : tc.textSecondary,
                                      fontSize: 15,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                  loading: () => Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: tc.green.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  error: (_, _) => Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      context.l10n.libraryCouldNotLoadReciters,
                      style: TextStyle(color: tc.textSecondary),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Arabic Font Selector Tile
// ─────────────────────────────────────────────

class _ArabicFontSelectorTile extends ConsumerWidget {
  final IslamicThemeColors tc;

  const _ArabicFontSelectorTile({required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final arabicFont = ref.watch(arabicFontProvider);

    return GestureDetector(
      onTap: () => _showFontPicker(context, ref),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tc.surface.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tc.accent.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.text_fields_rounded,
                color: tc.accent.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.libraryArabicFont,
                    style: TextStyle(
                      color: tc.text.withValues(alpha: 0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    arabicFont.name,
                    style: TextStyle(
                      color: tc.green.withValues(alpha: 0.7),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: tc.textSecondary.withValues(alpha: 0.3),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  void _showFontPicker(BuildContext context, WidgetRef ref) {
    final tc = ref.read(islamicThemeColorsProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: tc.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.85,
        expand: false,
        builder: (ctx, scrollCtrl) => Consumer(
          builder: (ctx, innerRef, _) {
            final arabicFont = innerRef.watch(arabicFontProvider);

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: tc.textSecondary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Icon(
                        Icons.text_fields_rounded,
                        color: tc.accent.withValues(alpha: 0.6),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.l10n.libraryArabicFont,
                        style: TextStyle(
                          color: tc.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.libraryChooseYourPreferredQuranArabicFont,
                    style: TextStyle(
                      color: tc.textSecondary.withValues(alpha: 0.5),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollCtrl,
                      itemCount: ArabicFonts.all.length,
                      itemBuilder: (ctx, i) {
                        final font = ArabicFonts.all[i];
                        final isSelected = arabicFont.name == font.name;
                        return GestureDetector(
                          onTap: () {
                            innerRef
                                .read(arabicFontProvider.notifier)
                                .setFont(font);
                            Navigator.pop(ctx);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? tc.accent.withValues(alpha: 0.1)
                                  : tc.surface.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? tc.accent.withValues(alpha: 0.4)
                                    : tc.surface.withValues(alpha: 0.6),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        font.name,
                                        style: TextStyle(
                                          color: isSelected
                                              ? tc.text
                                              : tc.textSecondary,
                                          fontSize: 14,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.w400,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                                        style: TextStyle(
                                          color: tc.text.withValues(alpha: 0.6),
                                          fontSize: 18,
                                          fontFamily: font.fontFamily,
                                        ),
                                        textDirection: TextDirection.rtl,
                                      ),
                                    ],
                                  ),
                                ),
                                if (isSelected)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: tc.green.withValues(alpha: 0.7),
                                    size: 20,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Tafseer Edition Selector Tile
// ─────────────────────────────────────────────

class _TafseerEditionSelectorTile extends ConsumerWidget {
  final IslamicThemeColors tc;

  const _TafseerEditionSelectorTile({required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedEdition = ref.watch(selectedTafseerEditionProvider);

    return GestureDetector(
      onTap: () => _showEditionPicker(context, ref),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tc.surface.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tc.green.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                color: tc.green.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.libraryTafseerEdition,
                    style: TextStyle(
                      color: tc.text.withValues(alpha: 0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    selectedEdition.name,
                    style: TextStyle(
                      color: tc.green.withValues(alpha: 0.7),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: tc.textSecondary.withValues(alpha: 0.3),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  void _showEditionPicker(BuildContext context, WidgetRef ref) {
    final tc = ref.read(islamicThemeColorsProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: tc.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.85,
        expand: false,
        builder: (ctx, scrollCtrl) => Consumer(
          builder: (ctx, innerRef, _) {
            final selectedEdition = innerRef.watch(
              selectedTafseerEditionProvider,
            );
            final editionsAsync = innerRef.watch(tafseerEditionsProvider);

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: tc.textSecondary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Icon(
                        Icons.menu_book_rounded,
                        color: tc.green.withValues(alpha: 0.6),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.l10n.libraryTafseerEdition,
                        style: TextStyle(
                          color: tc.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.libraryChooseYourPreferredTafseerCommentary,
                    style: TextStyle(
                      color: tc.textSecondary.withValues(alpha: 0.5),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: editionsAsync.when(
                      data: (editions) {
                        final sorted = [...editions];
                        sorted.sort((a, b) {
                          if (a.language.toLowerCase() == 'english' &&
                              b.language.toLowerCase() != 'english') {
                            return -1;
                          }
                          if (a.language.toLowerCase() != 'english' &&
                              b.language.toLowerCase() == 'english') {
                            return 1;
                          }
                          return a.name.compareTo(b.name);
                        });
                        return ListView.builder(
                          controller: scrollCtrl,
                          itemCount: sorted.length,
                          itemBuilder: (ctx, i) {
                            final edition = sorted[i];
                            final isSelected =
                                selectedEdition.slug == edition.slug;
                            return _TafseerEditionTile(
                              tc: tc,
                              edition: edition,
                              isSelected: isSelected,
                              onSelect: () {
                                innerRef
                                    .read(
                                      selectedTafseerEditionProvider.notifier,
                                    )
                                    .setEdition(edition);
                                Navigator.pop(ctx);
                              },
                            );
                          },
                        );
                      },
                      loading: () => Center(
                        child: CircularProgressIndicator(
                          color: tc.green.withValues(alpha: 0.5),
                        ),
                      ),
                      error: (_, _) => Center(
                        child: Text(
                          context.l10n.libraryCouldNotLoadEditions,
                          style: TextStyle(color: tc.textSecondary),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TafseerEditionTile extends ConsumerStatefulWidget {
  final IslamicThemeColors tc;
  final TafseerEdition edition;
  final bool isSelected;
  final VoidCallback onSelect;

  const _TafseerEditionTile({
    required this.tc,
    required this.edition,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  ConsumerState<_TafseerEditionTile> createState() =>
      _TafseerEditionTileState();
}

class _TafseerEditionTileState extends ConsumerState<_TafseerEditionTile> {
  bool _isDownloading = false;
  bool? _isDownloaded;
  int _downloadedCount = 0;

  @override
  void initState() {
    super.initState();
    _checkDownload();
  }

  Future<void> _checkDownload() async {
    final service = ref.read(tafseerServiceProvider);
    final isFullDownloaded = await service.isFullTafseerDownloaded(
      edition: widget.edition.slug,
    );
    final count = await service.getDownloadedSurahCount(
      edition: widget.edition.slug,
    );
    if (mounted) {
      setState(() {
        _isDownloaded = isFullDownloaded;
        _downloadedCount = count;
      });
    }
  }

  Future<void> _download() async {
    setState(() => _isDownloading = true);
    final service = ref.read(tafseerServiceProvider);
    final success = await service.downloadFullTafseer(
      edition: widget.edition.slug,
      onProgress: (completed, total) {
        if (mounted) setState(() => _downloadedCount = completed);
      },
    );
    if (mounted) {
      setState(() {
        _isDownloading = false;
        _isDownloaded = success;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? context.l10n.libraryTafseerDownloaded(
                    libraryIsolate(widget.edition.name),
                  )
                : context.l10n.librarySomeSurahsFailedTapToRetry,
          ),
          backgroundColor: success ? const Color(0xFFA67B5B) : Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tc = widget.tc;
    final downloaded = _isDownloaded ?? false;

    return GestureDetector(
      onTap: widget.onSelect,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? tc.green.withValues(alpha: 0.08)
              : tc.surface.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.isSelected
                ? tc.green.withValues(alpha: 0.3)
                : tc.surface.withValues(alpha: 0.6),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.edition.name,
                    style: TextStyle(
                      color: widget.isSelected ? tc.text : tc.textSecondary,
                      fontSize: 14,
                      fontWeight: widget.isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${widget.edition.authorName} • ${widget.edition.language}',
                    style: TextStyle(
                      color: tc.textSecondary.withValues(alpha: 0.5),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Download / downloaded indicator
            if (_isDownloading)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$_downloadedCount/114',
                    style: TextStyle(
                      color: tc.accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.5,
                      color: tc.accent,
                    ),
                  ),
                ],
              )
            else if (downloaded)
              Icon(
                Icons.cloud_done_rounded,
                color: tc.green.withValues(alpha: 0.7),
                size: 20,
              )
            else
              GestureDetector(
                onTap: _download,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: tc.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.cloud_download_outlined,
                        color: tc.accent,
                        size: 16,
                      ),
                      if (_downloadedCount > 0) ...[
                        const SizedBox(width: 4),
                        Text(
                          '$_downloadedCount/114',
                          style: TextStyle(
                            color: tc.accent,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            if (widget.isSelected) ...[
              const SizedBox(width: 8),
              Icon(
                Icons.check_circle_rounded,
                color: tc.green.withValues(alpha: 0.7),
                size: 20,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Offline Download Section
// ─────────────────────────────────────────────

class _OfflineDownloadSection extends ConsumerWidget {
  final IslamicThemeColors tc;

  const _OfflineDownloadSection({required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(quranSettingsProvider);
    final downloadState = ref.watch(translationDownloadProvider);
    final langsAsync = ref.watch(quranLanguagesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Info card
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: tc.accent.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tc.accent.withValues(alpha: 0.15)),
          ),
          child: Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: tc.accent.withValues(alpha: 0.5),
                size: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context
                      .l10n
                      .libraryDownloadTranslationsToReadTheQuranOfflineInAnyLanguage,
                  style: TextStyle(
                    color: tc.textSecondary.withValues(alpha: 0.6),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Download progress (if active)
        if (downloadState.isDownloading) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: tc.green.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tc.green.withValues(alpha: 0.2)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: tc.green,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        context.l10n.libraryDownloadProgress(
                          downloadState.completed,
                          downloadState.total,
                        ),
                        style: TextStyle(
                          color: tc.text.withValues(alpha: 0.8),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: downloadState.progress,
                    backgroundColor: tc.surface.withValues(alpha: 0.5),
                    color: tc.green,
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Language download tiles
        langsAsync.when(
          data: (languages) {
            return Column(
              children: languages.map((lang) {
                final count = downloadState.downloadedCounts[lang.code] ?? 0;
                final isFullyDownloaded = count >= 114;
                final isCurrentLang = settings.translationLang == lang.code;

                return _DownloadLanguageTile(
                  tc: tc,
                  language: lang,
                  downloadedCount: count,
                  isFullyDownloaded: isFullyDownloaded,
                  isCurrentLang: isCurrentLang,
                  isDownloading: downloadState.isDownloading,
                );
              }).toList(),
            );
          },
          loading: () => Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: CircularProgressIndicator(
                color: tc.green.withValues(alpha: 0.5),
              ),
            ),
          ),
          error: (_, _) => Text(
            context.l10n.libraryCouldNotLoadLanguages,
            style: TextStyle(color: tc.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _DownloadLanguageTile extends ConsumerWidget {
  final IslamicThemeColors tc;
  final QuranLanguage language;
  final int downloadedCount;
  final bool isFullyDownloaded;
  final bool isCurrentLang;
  final bool isDownloading;

  const _DownloadLanguageTile({
    required this.tc,
    required this.language,
    required this.downloadedCount,
    required this.isFullyDownloaded,
    required this.isCurrentLang,
    required this.isDownloading,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isCurrentLang
            ? tc.green.withValues(alpha: 0.05)
            : tc.surface.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCurrentLang
              ? tc.green.withValues(alpha: 0.2)
              : tc.surface.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      language.name,
                      style: TextStyle(
                        color: tc.text.withValues(alpha: 0.8),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isCurrentLang) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: tc.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          context.l10n.hubFilterActive,
                          style: TextStyle(
                            color: tc.green.withValues(alpha: 0.7),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (language.nativeName.isNotEmpty &&
                    language.nativeName != language.name)
                  Text(
                    language.nativeName,
                    style: TextStyle(
                      color: tc.textSecondary.withValues(alpha: 0.45),
                      fontSize: 12,
                    ),
                    textDirection: language.isRtl
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (isFullyDownloaded)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.cloud_done_rounded,
                  color: tc.green.withValues(alpha: 0.7),
                  size: 20,
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _confirmDelete(context, ref),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: tc.textSecondary.withValues(alpha: 0.3),
                    size: 18,
                  ),
                ),
              ],
            )
          else
            GestureDetector(
              onTap: isDownloading
                  ? null
                  : () {
                      ref
                          .read(translationDownloadProvider.notifier)
                          .downloadTranslation(language.code);
                    },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isDownloading
                      ? tc.surface.withValues(alpha: 0.3)
                      : tc.accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cloud_download_outlined,
                      color: isDownloading
                          ? tc.textSecondary.withValues(alpha: 0.3)
                          : tc.accent,
                      size: 16,
                    ),
                    if (downloadedCount > 0) ...[
                      const SizedBox(width: 4),
                      Text(
                        '$downloadedCount/114',
                        style: TextStyle(
                          color: tc.accent,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: tc.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: tc.border),
        ),
        title: Text(
          context.l10n.libraryDeleteTranslation(
            libraryIsolate(language.nativeName),
          ),
          style: TextStyle(
            color: tc.text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          context
              .l10n
              .libraryThisWillRemoveTheOfflineTranslationYouCanReDownloadItLater,
          style: TextStyle(
            color: tc.textSecondary.withValues(alpha: 0.6),
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              context.l10n.calTaskCancel,
              style: TextStyle(color: tc.textSecondary.withValues(alpha: 0.5)),
            ),
          ),
          TextButton(
            onPressed: () {
              ref
                  .read(translationDownloadProvider.notifier)
                  .deleteTranslation(language.code);
              Navigator.pop(ctx);
            },
            child: Text(
              context.l10n.commonDelete,
              style: TextStyle(color: Colors.red.withValues(alpha: 0.8)),
            ),
          ),
        ],
      ),
    );
  }
}
