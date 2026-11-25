import 'package:flutter/material.dart';

import '../../../providers/islamic_theme_provider.dart';
import '../../../providers/theme_provider.dart';

enum QuranReaderTheme {
  makhtut,
  catppuccin,
  tokyoNight,
  rosePine,
  gruvbox,
  oneDark,
}

class QuranReaderThemeDef {
  final String label;
  final List<Color> previewColors;
  final IslamicThemeColors light;
  final IslamicThemeColors dark;

  const QuranReaderThemeDef({
    required this.label,
    required this.previewColors,
    required this.light,
    required this.dark,
  });

  IslamicThemeColors colorsFor(AppAppearance appearance) =>
      appearance == AppAppearance.light ? light : dark;
}

const Map<QuranReaderTheme, QuranReaderThemeDef> quranReaderThemes = {
  QuranReaderTheme.makhtut: QuranReaderThemeDef(
    label: 'Makhtut',
    previewColors: [Color(0xFFC2A366), Color(0xFFA67B5B), Color(0xFF2E7D32)],
    light: IslamicThemeColors(
      background: Color(0xFFFDF6EC),
      surface: Color(0xFFF5E6C8),
      text: Color(0xFF2C1810),
      textSecondary: Color(0xFF5C4033),
      textTertiary: Color(0xFF8B7355),
      border: Color(0xFFE8D5B8),
      accent: Color(0xFFC2A366),
      green: Color(0xFF2E7D32),
      greenLight: Color(0xFF43A047),
      arabicText: Color(0xFF2C1810),
      statusBarBrightness: Brightness.dark,
    ),
    dark: IslamicThemeColors(
      background: Color(0xFF000000),
      surface: Color(0xFF111111),
      text: Color(0xFFE8E0D4),
      textSecondary: Color(0xFFA89880),
      textTertiary: Color(0xFF6B6055),
      border: Color(0xFF1A1A1A),
      accent: Color(0xFFC2A366),
      green: Color(0xFFC2A366),
      greenLight: Color(0xFFD4B87A),
      arabicText: Color(0xFFF0E8DC),
      statusBarBrightness: Brightness.light,
    ),
  ),
  QuranReaderTheme.catppuccin: QuranReaderThemeDef(
    label: 'Catppuccin',
    previewColors: [Color(0xFFCBA6F7), Color(0xFF89B4FA), Color(0xFFA6E3A1)],
    light: IslamicThemeColors(
      background: Color(0xFFEFF1F5),
      surface: Color(0xFFDCE0E8),
      text: Color(0xFF4C4F69),
      textSecondary: Color(0xFF5C5F77),
      textTertiary: Color(0xFF8C8FA1),
      border: Color(0xFFCCD0DA),
      accent: Color(0xFF8839EF),
      green: Color(0xFF40A02B),
      greenLight: Color(0xFF179299),
      arabicText: Color(0xFF4C4F69),
      statusBarBrightness: Brightness.dark,
    ),
    dark: IslamicThemeColors(
      background: Color(0xFF1E1E2E),
      surface: Color(0xFF313244),
      text: Color(0xFFCDD6F4),
      textSecondary: Color(0xFFA6ADC8),
      textTertiary: Color(0xFF7F849C),
      border: Color(0xFF45475A),
      accent: Color(0xFFCBA6F7),
      green: Color(0xFFA6E3A1),
      greenLight: Color(0xFF94E2D5),
      arabicText: Color(0xFFCDD6F4),
      statusBarBrightness: Brightness.light,
    ),
  ),
  QuranReaderTheme.tokyoNight: QuranReaderThemeDef(
    label: 'Tokyo Night',
    previewColors: [Color(0xFF7AA2F7), Color(0xFF7DCFFF), Color(0xFF9ECE6A)],
    light: IslamicThemeColors(
      background: Color(0xFFE1E2E7),
      surface: Color(0xFFD0D5E3),
      text: Color(0xFF343B58),
      textSecondary: Color(0xFF6172B0),
      textTertiary: Color(0xFF848CB5),
      border: Color(0xFFC4C8DA),
      accent: Color(0xFF9854F1),
      green: Color(0xFF587539),
      greenLight: Color(0xFF387068),
      arabicText: Color(0xFF343B58),
      statusBarBrightness: Brightness.dark,
    ),
    dark: IslamicThemeColors(
      background: Color(0xFF1A1B26),
      surface: Color(0xFF24283B),
      text: Color(0xFFC0CAF5),
      textSecondary: Color(0xFF9AA5CE),
      textTertiary: Color(0xFF565F89),
      border: Color(0xFF2F3549),
      accent: Color(0xFFBB9AF7),
      green: Color(0xFF9ECE6A),
      greenLight: Color(0xFF73DACA),
      arabicText: Color(0xFFC0CAF5),
      statusBarBrightness: Brightness.light,
    ),
  ),
  QuranReaderTheme.rosePine: QuranReaderThemeDef(
    label: 'Rose Pine',
    previewColors: [Color(0xFF31748F), Color(0xFF9CCFD8), Color(0xFFEBBCBA)],
    light: IslamicThemeColors(
      background: Color(0xFFFAF4ED),
      surface: Color(0xFFFFFAF3),
      text: Color(0xFF575279),
      textSecondary: Color(0xFF797593),
      textTertiary: Color(0xFF9893A5),
      border: Color(0xFFDFDAD9),
      accent: Color(0xFFEA9D34),
      green: Color(0xFF286983),
      greenLight: Color(0xFF56949F),
      arabicText: Color(0xFF575279),
      statusBarBrightness: Brightness.dark,
    ),
    dark: IslamicThemeColors(
      background: Color(0xFF191724),
      surface: Color(0xFF1F1D2E),
      text: Color(0xFFE0DEF4),
      textSecondary: Color(0xFF908CAA),
      textTertiary: Color(0xFF6E6A86),
      border: Color(0xFF26233A),
      accent: Color(0xFFF6C177),
      green: Color(0xFF31748F),
      greenLight: Color(0xFF9CCFD8),
      arabicText: Color(0xFFE0DEF4),
      statusBarBrightness: Brightness.light,
    ),
  ),
  QuranReaderTheme.gruvbox: QuranReaderThemeDef(
    label: 'Gruvbox',
    previewColors: [Color(0xFFB8BB26), Color(0xFFFABD2F), Color(0xFF8EC07C)],
    light: IslamicThemeColors(
      background: Color(0xFFFBF1C7),
      surface: Color(0xFFF2E5BC),
      text: Color(0xFF3C3836),
      textSecondary: Color(0xFF504945),
      textTertiary: Color(0xFF7C6F64),
      border: Color(0xFFEBDBB2),
      accent: Color(0xFFB57614),
      green: Color(0xFF79740E),
      greenLight: Color(0xFF98971A),
      arabicText: Color(0xFF3C3836),
      statusBarBrightness: Brightness.dark,
    ),
    dark: IslamicThemeColors(
      background: Color(0xFF282828),
      surface: Color(0xFF3C3836),
      text: Color(0xFFEBDBB2),
      textSecondary: Color(0xFFBDAE93),
      textTertiary: Color(0xFF928374),
      border: Color(0xFF504945),
      accent: Color(0xFFFABD2F),
      green: Color(0xFFB8BB26),
      greenLight: Color(0xFF8EC07C),
      arabicText: Color(0xFFEBDBB2),
      statusBarBrightness: Brightness.light,
    ),
  ),
  QuranReaderTheme.oneDark: QuranReaderThemeDef(
    label: 'One Dark',
    previewColors: [Color(0xFF61AFEF), Color(0xFFC678DD), Color(0xFF98C379)],
    light: IslamicThemeColors(
      background: Color(0xFFFAFAFA),
      surface: Color(0xFFECECEC),
      text: Color(0xFF383A42),
      textSecondary: Color(0xFF696C77),
      textTertiary: Color(0xFFA0A1A7),
      border: Color(0xFFD4D4D5),
      accent: Color(0xFFC18401),
      green: Color(0xFF50A14F),
      greenLight: Color(0xFF6BBF59),
      arabicText: Color(0xFF383A42),
      statusBarBrightness: Brightness.dark,
    ),
    dark: IslamicThemeColors(
      background: Color(0xFF282C34),
      surface: Color(0xFF21252B),
      text: Color(0xFFABB2BF),
      textSecondary: Color(0xFF828997),
      textTertiary: Color(0xFF5C6370),
      border: Color(0xFF3B4048),
      accent: Color(0xFFE5C07B),
      green: Color(0xFF98C379),
      greenLight: Color(0xFF56B6C2),
      arabicText: Color(0xFFABB2BF),
      statusBarBrightness: Brightness.light,
    ),
  ),
};

extension QuranReaderThemeX on QuranReaderTheme {
  QuranReaderThemeDef get definition => quranReaderThemes[this]!;
}
