import 'arabic_text_utils.dart';

/// Alphabet indexing is derived from a name; the installed name itself is never
/// changed. Canonical letters match the Arabic normalization used by search.
class AppAlphabet {
  AppAlphabet._();

  static const latin = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
  ];
  static const arabic = [
    'ء',
    'ا',
    'ب',
    'ت',
    'ث',
    'ج',
    'ح',
    'خ',
    'د',
    'ذ',
    'ر',
    'ز',
    'س',
    'ش',
    'ص',
    'ض',
    'ط',
    'ظ',
    'ع',
    'غ',
    'ف',
    'ق',
    'ك',
    'ل',
    'م',
    'ن',
    'ه',
    'و',
    'ي',
  ];
  static final _leadingFormatMarks = RegExp(
    r'^[\s\u200E\u200F\u202A-\u202E\u2066-\u2069]+',
  );

  static String letter(String name) {
    final normalized = ArabicTextUtils.normalizeForSearch(
      name,
      foldIndonesianAliases: false,
    ).replaceFirst(_leadingFormatMarks, '');
    if (normalized.isEmpty) return '#';
    final first = String.fromCharCode(normalized.runes.first);
    if (arabic.contains(first)) return first;
    final upper = first.toUpperCase();
    return latin.contains(upper) ? upper : '#';
  }

  /// Use the same order for the visible app groups and their alphabet strip.
  static List<String> ordered(
    Iterable<String> available, {
    required bool arabicFirst,
  }) {
    final present = available.toSet();
    final scripts = arabicFirst ? [...arabic, ...latin] : [...latin, ...arabic];
    return [...scripts.where(present.contains), if (present.contains('#')) '#'];
  }

  static List<String> sidebar(
    Iterable<String> available, {
    required bool arabicFirst,
  }) {
    final present = available.toSet();
    final hasArabic = arabic.any(present.contains);
    final hasLatin = latin.any(present.contains);
    if (hasArabic && hasLatin) {
      // A full 55-letter strip is too small to read on a compact phone. In a
      // mixed catalog show its present letters, in the same order as the list.
      return [
        ...ordered(
          present.where((letter) => letter != '#'),
          arabicFirst: arabicFirst,
        ),
        '#',
      ];
    }
    return [...(hasArabic ? arabic : latin), '#'];
  }
}
