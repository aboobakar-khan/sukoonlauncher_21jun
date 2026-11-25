import 'package:intl/intl.dart';

/// Keeps AM/PM readable in English in the Arabic interface, while retaining
/// the formatter's localized dates, digits, punctuation and time ordering.
extension EnglishDayPeriodFormat on DateFormat {
  String formatWithEnglishDayPeriod(DateTime time) {
    if (locale.toLowerCase().split(RegExp('[-_]')).first != 'ar') {
      return format(time);
    }
    final sourcePattern = pattern;
    if (sourcePattern == null) return format(time);
    final marker = time.hour < 12 ? 'AM' : 'PM';
    // Replace the pattern token, not the output: Arabic's one-letter markers
    // can also occur inside month names and must never alter those names.
    final englishPattern = sourcePattern.replaceAllMapped(
      RegExp(r"('(?:[^']|'')*')|a+"),
      (match) => match.group(1) ?? "'$marker'",
    );
    return DateFormat(englishPattern, locale).format(time);
  }
}
