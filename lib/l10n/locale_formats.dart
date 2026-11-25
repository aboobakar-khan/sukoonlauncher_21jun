import '../utils/date_time_format.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'l10n.dart';

/// Locale-specific presentation only; never used for dates/keys sent to APIs,
/// prayer calculations, time zones, persisted numbers or payment amounts.
extension LocaleFormats on AppLocalizations {
  String decimal(num value, {int? digits}) {
    final format = NumberFormat.decimalPattern(localeName);
    if (digits != null) {
      format.minimumFractionDigits = digits;
      format.maximumFractionDigits = digits;
    }
    return format.format(value);
  }

  String percentage(num fraction, {int digits = 0}) =>
      (NumberFormat.percentPattern(localeName)
            ..minimumFractionDigits = digits
            ..maximumFractionDigits = digits)
          .format(fraction);

  String hijriMonth(int month) => switch (month) {
    1 => hijriMonth1,
    2 => hijriMonth2,
    3 => hijriMonth3,
    4 => hijriMonth4,
    5 => hijriMonth5,
    6 => hijriMonth6,
    7 => hijriMonth7,
    8 => hijriMonth8,
    9 => hijriMonth9,
    10 => hijriMonth10,
    11 => hijriMonth11,
    12 => hijriMonth12,
    _ => throw RangeError.range(month, 1, 12, 'month'),
  };
}

/// Uses the system time convention unless the user has explicitly selected a
/// Sukoon time format. Language selection must never change that preference.
String localeTime(BuildContext context, DateTime time, {bool? use24Hour}) {
  final use24 = use24Hour ?? MediaQuery.alwaysUse24HourFormatOf(context);
  final locale = context.l10n.localeName;
  return (use24 ? DateFormat.Hm(locale) : DateFormat('h:mm a', locale)).formatWithEnglishDayPeriod(
    time,
  );
}
