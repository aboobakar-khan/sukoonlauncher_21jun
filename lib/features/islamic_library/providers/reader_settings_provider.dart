import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../providers/theme_provider.dart';

// ══════════════════════════════════════════════════════════════════════
// READER SETTINGS — reading theme (palette), font size, line spacing
// ══════════════════════════════════════════════════════════════════════

enum LineSpacingMode { compact, comfortable, relaxed }

/// A complete reading-surface palette. Each [ReaderTheme] resolves to one of
/// these, so the whole reader (page, bars, sheets, text tiers, headings) shares
/// a single consistent, book-grade colour set.
class ReaderPalette {
  final String label;
  final IconData icon;
  final Color bg; // page background
  final Color surface; // bars / sheets / cards
  final Color text; // body text
  final Color textMuted; // secondary text
  final Color textFaint; // tertiary / labels
  final Color accent; // headings, highlights, progress
  final Color divider; // hairlines
  final bool isDark; // drives status-bar icon brightness

  const ReaderPalette({
    required this.label,
    required this.icon,
    required this.bg,
    required this.surface,
    required this.text,
    required this.textMuted,
    required this.textFaint,
    required this.accent,
    required this.divider,
    required this.isDark,
  });
}

/// Paper and Night follow the app's Light and Dark appearance. The other enum
/// values remain readable for older saved preferences and API callers.
enum ReaderTheme { paper, sepia, night, black, nord, forest }

const Map<ReaderTheme, ReaderPalette> kReaderPalettes = {
  ReaderTheme.paper: ReaderPalette(
    label: 'Light',
    icon: Icons.article_outlined,
    bg: Color(0xFFF8F6EF),
    surface: Color(0xFFF0F1E9),
    text: Color(0xFF232E27),
    textMuted: Color(0xFF62675F),
    textFaint: Color(0xFF6D7269),
    accent: Color(0xFF315742),
    divider: Color(0xFFDCDDD4),
    isDark: false,
  ),
  ReaderTheme.sepia: ReaderPalette(
    label: 'Sepia',
    icon: Icons.menu_book_rounded,
    bg: Color(0xFFF3E9D6),
    surface: Color(0xFFF8F1E2),
    text: Color(0xFF4A3B2A),
    textMuted: Color(0xFF74604B),
    textFaint: Color(0xFF7B6651),
    accent: Color(0xFF795737),
    divider: Color(0xFFE2D4BC),
    isDark: false,
  ),
  ReaderTheme.night: ReaderPalette(
    label: 'Dark',
    icon: Icons.nightlight_round,
    bg: Color(0xFF000000),
    surface: Color(0xFF111512),
    text: Color(0xFFE6E8DF),
    textMuted: Color(0xFFA8B0A5),
    textFaint: Color(0xFF9CA698),
    accent: Color(0xFFB1C5AD),
    divider: Color(0xFF343D33),
    isDark: true,
  ),
  ReaderTheme.black: ReaderPalette(
    label: 'Black',
    icon: Icons.contrast_rounded,
    bg: Color(0xFF000000),
    surface: Color(0xFF0E0E0E),
    text: Color(0xFFD6D1C6),
    textMuted: Color(0xFFA6ABA1),
    textFaint: Color(0xFF969D91),
    accent: Color(0xFFC0CFB7),
    divider: Color(0xFF30352C),
    isDark: true,
  ),
  ReaderTheme.nord: ReaderPalette(
    label: 'Nord',
    icon: Icons.ac_unit_rounded,
    bg: Color(0xFF2E3440),
    surface: Color(0xFF3B4252),
    text: Color(0xFFE5E9F0),
    textMuted: Color(0xFFA9B2C3),
    textFaint: Color(0xFFA0ABBD),
    accent: Color(0xFF88C0D0),
    divider: Color(0xFF434C5E),
    isDark: true,
  ),
  ReaderTheme.forest: ReaderPalette(
    label: 'Forest',
    icon: Icons.forest_rounded,
    bg: Color(0xFF14201A),
    surface: Color(0xFF1C2A22),
    text: Color(0xFFDCE7DD),
    textMuted: Color(0xFF97A99A),
    textFaint: Color(0xFF9CAD9C),
    accent: Color(0xFFA3C9A8),
    divider: Color(0xFF25382C),
    isDark: true,
  ),
};

class ReaderSettings {
  final double fontSize;
  final ReaderTheme theme;
  final LineSpacingMode lineSpacing;

  const ReaderSettings({
    this.fontSize = 19.0,
    this.theme = ReaderTheme.paper,
    this.lineSpacing = LineSpacingMode.comfortable,
  });

  ReaderPalette get palette => kReaderPalettes[theme]!;
  bool get isDark => palette.isDark;

  double get lineHeight {
    switch (lineSpacing) {
      case LineSpacingMode.compact:
        return 1.5;
      case LineSpacingMode.comfortable:
        return 1.8;
      case LineSpacingMode.relaxed:
        return 2.1;
    }
  }

  ReaderSettings copyWith({
    double? fontSize,
    ReaderTheme? theme,
    LineSpacingMode? lineSpacing,
  }) {
    return ReaderSettings(
      fontSize: fontSize ?? this.fontSize,
      theme: theme ?? this.theme,
      lineSpacing: lineSpacing ?? this.lineSpacing,
    );
  }
}

class ReaderSettingsNotifier extends StateNotifier<ReaderSettings> {
  static const _prefix = 'seerah_reader_';

  final AppearanceNotifier _appearance;
  AppAppearance _mode;
  bool _fontChanged = false;
  bool _spacingChanged = false;

  ReaderSettingsNotifier(this._appearance, AppAppearance mode)
    : _mode = mode,
      super(
        ReaderSettings(
          theme: mode == AppAppearance.light
              ? ReaderTheme.paper
              : ReaderTheme.night,
        ),
      ) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final spacingIdx = prefs.getInt('${_prefix}line_spacing');
    final savedFontSize = prefs.getDouble('${_prefix}font_size') ?? 19.0;
    state = ReaderSettings(
      fontSize: _fontChanged ? state.fontSize : savedFontSize.clamp(15.0, 24.0),
      theme: _mode == AppAppearance.light
          ? ReaderTheme.paper
          : ReaderTheme.night,
      lineSpacing: _spacingChanged
          ? state.lineSpacing
          : spacingIdx != null &&
                spacingIdx >= 0 &&
                spacingIdx < LineSpacingMode.values.length
          ? LineSpacingMode.values[spacingIdx]
          : LineSpacingMode.comfortable,
    );
  }

  void syncAppearance(AppAppearance mode) {
    _mode = mode;
    state = state.copyWith(
      theme: mode == AppAppearance.light
          ? ReaderTheme.paper
          : ReaderTheme.night,
    );
  }

  Future<void> setFontSize(double size) async {
    _fontChanged = true;
    state = state.copyWith(fontSize: size.clamp(15.0, 24.0));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('${_prefix}font_size', state.fontSize);
  }

  Future<void> setTheme(ReaderTheme theme) async {
    final light = !kReaderPalettes[theme]!.isDark;
    final selected = light ? ReaderTheme.paper : ReaderTheme.night;
    state = state.copyWith(theme: selected);
    await _appearance.setAppearance(
      light ? AppAppearance.light : AppAppearance.dark,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('${_prefix}theme', selected.index);
  }

  Future<void> setLineSpacing(LineSpacingMode spacing) async {
    _spacingChanged = true;
    state = state.copyWith(lineSpacing: spacing);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('${_prefix}line_spacing', spacing.index);
  }
}

final readerSettingsProvider =
    StateNotifierProvider<ReaderSettingsNotifier, ReaderSettings>((ref) {
      final notifier = ReaderSettingsNotifier(
        ref.read(appearanceProvider.notifier),
        ref.read(appearanceProvider),
      );
      ref.listen<AppAppearance>(appearanceProvider, (_, mode) {
        notifier.syncAppearance(mode);
      });
      return notifier;
    });

// ══════════════════════════════════════════════════════════════════════
// READER LANGUAGE — English vs Hinglish (Roman Urdu)
// Kept deliberately separate from [ReaderSettings] so the book only
// reloads when the language changes — not on every font / theme tweak.
// ══════════════════════════════════════════════════════════════════════

enum ReaderLanguage { english, hinglish }

extension ReaderLanguageX on ReaderLanguage {
  /// Filename prefix retained for development-time legacy importers.
  /// The reader itself resolves prepared topic paths from its manifest.
  String get assetPrefix =>
      this == ReaderLanguage.hinglish ? 'ar_raheeq_hi' : 'ar_raheeq';

  /// Full label shown in pickers.
  String get label => this == ReaderLanguage.hinglish ? 'Hinglish' : 'English';
}

class ReaderLanguageNotifier extends StateNotifier<ReaderLanguage> {
  static const _key = 'seerah_reader_language';
  bool _changed = false;

  ReaderLanguageNotifier() : super(ReaderLanguage.english) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || _changed) return;
    final idx = prefs.getInt(_key);
    if (idx != null && idx >= 0 && idx < ReaderLanguage.values.length) {
      state = ReaderLanguage.values[idx];
    }
  }

  Future<void> setLanguage(ReaderLanguage lang) async {
    // A choice made while preferences are loading wins over the saved value,
    // including an explicit choice of the initial English default.
    _changed = true;
    if (state != lang) state = lang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, lang.index);
  }
}

final readerLanguageProvider =
    StateNotifierProvider.autoDispose<ReaderLanguageNotifier, ReaderLanguage>(
      (ref) => ReaderLanguageNotifier(),
    );
