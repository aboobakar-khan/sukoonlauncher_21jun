import 'package:flutter/material.dart';

/// Utilities for Arabic text normalization, diacritics-insensitive search,
/// RTL-safe typography, and localized digit/duration formatting.
class ArabicTextUtils {
  ArabicTextUtils._();

  static const _indonesianAliases = {
    'sholat': 'salat',
    'shalat': 'salat',
    'dzikir': 'zikir',
    'dhikr': 'zikir',
    'dzuhur': 'zuhur',
    'dhuhr': 'zuhur',
    'maghrib': 'magrib',
    'ashar': 'asar',
    'asr': 'asar',
    'isha': 'isya',
    'qadha': 'qada',
    'sunnah': 'sunah',
  };
  static final _indonesianSpellings = RegExp(
    r'\b(?:sholat|shalat|dzikir|dhikr|dzuhur|dhuhr|maghrib|ashar|asr|isha|qadha|sunnah)\b',
  );

  // Arabic tashkeel / harakat, Quranic annotation marks, and tatweel
  static final RegExp _arabicDiacritics = RegExp(
    r'[\u0610-\u061A\u0640\u064B-\u065F\u0670\u06D6-\u06DC\u06DF-\u06E4\u06E7\u06E8\u06EA-\u06ED]',
  );

  static const Map<String, String> _charMap = {
    'أ': 'ا',
    'إ': 'ا',
    'آ': 'ا',
    'ٱ': 'ا',
    'ى': 'ي',
    'ة': 'ه',
    'ؤ': 'و',
    'ئ': 'ي',
    '٠': '0',
    '١': '1',
    '٢': '2',
    '٣': '3',
    '٤': '4',
    '٥': '5',
    '٦': '6',
    '٧': '7',
    '٨': '8',
    '٩': '9',
    '۰': '0',
    '۱': '1',
    '۲': '2',
    '۳': '3',
    '۴': '4',
    '۵': '5',
    '۶': '6',
    '۷': '7',
    '۸': '8',
    '۹': '9',
  };

  static const List<String> _arabicIndicDigits = [
    '٠',
    '١',
    '٢',
    '٣',
    '٤',
    '٥',
    '٦',
    '٧',
    '٨',
    '٩',
  ];

  /// Normalizes Arabic & Latin strings for search matching:
  /// - Strips Arabic diacritics (tashkeel) and tatweel
  /// - Unifies alef forms (أ إ آ ٱ → ا), ى → ي, ة → ه, ؤ → و, ئ → ي
  /// - Normalizes Arabic-Indic & Eastern Arabic-Indic digits to ASCII 0-9
  /// - Lowercases and trims
  static String normalizeForSearch(
    String input, {
    bool foldIndonesianAliases = true,
  }) {
    if (input.isEmpty) return '';
    final stripped = input.replaceAll(_arabicDiacritics, '');
    final buffer = StringBuffer();
    for (final rune in stripped.runes) {
      final ch = String.fromCharCode(rune);
      buffer.write(_charMap[ch] ?? ch.toLowerCase());
    }
    // Fold common Indonesian spellings only at the search boundary. Stored
    // app names, religious text and the consistent UI terminology stay intact.
    var normalized = buffer.toString().trim();
    if (!foldIndonesianAliases) return normalized;
    return normalized.replaceAllMapped(
      _indonesianSpellings,
      (match) => _indonesianAliases[match.group(0)]!,
    );
  }

  /// True when [input] contains any Arabic script character.
  static bool containsArabic(String input) {
    for (final rune in input.runes) {
      if ((rune >= 0x0600 && rune <= 0x06FF) ||
          (rune >= 0x0750 && rune <= 0x077F) ||
          (rune >= 0x08A0 && rune <= 0x08FF) ||
          (rune >= 0xFB50 && rune <= 0xFDFF) ||
          (rune >= 0xFE70 && rune <= 0xFEFF)) {
        return true;
      }
    }
    return false;
  }

  /// Converts ASCII digits in [input] to Arabic-Indic digits (`٠-٩`).
  static String toArabicIndicDigits(String input) {
    final buffer = StringBuffer();
    for (int i = 0; i < input.length; i++) {
      final code = input.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        buffer.write(_arabicIndicDigits[code - 48]);
      } else {
        buffer.writeCharCode(code);
      }
    }
    return buffer.toString();
  }

  /// Formats [input] using Arabic-Indic numerals when running in Arabic locale,
  /// or returns [input] unchanged for LTR/Latin locales.
  static String localizeDigits(
    BuildContext context,
    String input, {
    bool useArabicIndic = false,
  }) {
    if (!useArabicIndic) return input;
    return isRtl(context) ? toArabicIndicDigits(input) : input;
  }

  /// Returns true when the current [Directionality] is RTL.
  static bool isRtl(BuildContext context) =>
      Directionality.of(context) == TextDirection.rtl;

  /// Arabic script MUST NOT have positive letter-spacing or glyphs disconnect.
  /// Returns `0.0` in RTL mode and [ltrSpacing] in LTR mode.
  static double safeLetterSpacing(BuildContext context, double ltrSpacing) =>
      isRtl(context) ? 0.0 : ltrSpacing;

  /// Normalizes a single letter for Arabic alphabet indexing.
  static String arabicIndexLetter(String char) {
    final norm = normalizeForSearch(char);
    return norm.isEmpty ? '#' : norm[0];
  }

  /// Applies IBM Plex Sans Arabic + safe line heights + zero letter-spacing
  /// to local Material 3 [ThemeData] overrides (e.g. Focus, Notification Filter,
  /// App Timer) when running in Arabic.
  static ThemeData applyLocalizedTypography(
    ThemeData theme, {
    required bool isArabic,
  }) {
    if (!isArabic) return theme;
    const font = 'IBMPlexSansArabic';
    TextStyle? fix(TextStyle? s, double height) => s?.copyWith(
      fontFamily: font,
      height: s.height ?? height,
      letterSpacing: 0.0,
    );
    final t = theme.textTheme;
    return theme.copyWith(
      textTheme: t.copyWith(
        displayLarge: fix(t.displayLarge, 1.22),
        displayMedium: fix(t.displayMedium, 1.24),
        displaySmall: fix(t.displaySmall, 1.26),
        headlineLarge: fix(t.headlineLarge, 1.28),
        headlineMedium: fix(t.headlineMedium, 1.30),
        headlineSmall: fix(t.headlineSmall, 1.32),
        titleLarge: fix(t.titleLarge, 1.32),
        titleMedium: fix(t.titleMedium, 1.35),
        titleSmall: fix(t.titleSmall, 1.35),
        bodyLarge: fix(t.bodyLarge, 1.42),
        bodyMedium: fix(t.bodyMedium, 1.42),
        bodySmall: fix(t.bodySmall, 1.40),
        labelLarge: fix(t.labelLarge, 1.30),
        labelMedium: fix(t.labelMedium, 1.30),
        labelSmall: fix(t.labelSmall, 1.30),
      ),
    );
  }
}
