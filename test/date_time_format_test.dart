import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:sukoon_launcher/utils/date_time_format.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ar');
  });

  test('Arabic time formatting keeps AM and PM in English', () {
    final morning = DateFormat(
      'h:mm a',
      'ar',
    ).formatWithEnglishDayPeriod(DateTime(2026, 11, 26, 9, 10));
    final evening = DateFormat(
      'h:mm a',
      'ar',
    ).formatWithEnglishDayPeriod(DateTime(2026, 11, 26, 21, 10));

    expect(morning, contains('AM'));
    expect(evening, contains('PM'));
    expect(morning, isNot(contains('ص')));
    expect(evening, isNot(contains('م')));
  });
}
