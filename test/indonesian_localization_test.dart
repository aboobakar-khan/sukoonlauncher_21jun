import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:sukoon_launcher/features/prayer_alarm/utils/prayer_time_utils.dart';
import 'package:sukoon_launcher/l10n/app_localizations_id.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/l10n/locale_formats.dart';
import 'package:sukoon_launcher/l10n/locale_support.dart';
import 'package:sukoon_launcher/providers/locale_provider.dart';
import 'package:sukoon_launcher/utils/app_alphabet.dart';
import 'package:sukoon_launcher/utils/arabic_text_utils.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

void main() {
  final id = AppLocalizationsId();
  setUpAll(() async {
    await initializeDateFormatting('id');
    tzdata.initializeTimeZones();
  });

  test('canonicalizes regional and legacy Indonesian language tags', () {
    for (final tag in ['id', 'id-ID', 'id_ID', 'in', 'in-ID', 'IN_id']) {
      expect(canonicalLanguageCode(tag), 'id');
      expect(AppLocaleMode.fromStorage(tag), AppLocaleMode.indonesian);
    }
    expect(
      resolveSupportedLocale(const Locale('id', 'SG')),
      const Locale('id'),
    );
    expect(
      resolveSupportedLocale(const Locale('in', 'ID')),
      const Locale('id'),
    );
    expect(AppLocaleMode.indonesian.storageValue, 'id');
    expect(kSupportedAppLocales, contains(const Locale('id')));
  });

  test('Indonesian resources have no silent missing or extra messages', () {
    Map<String, dynamic> catalogue(String language) =>
        jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
            as Map<String, dynamic>;
    final source = catalogue('en');
    final target = catalogue('id');
    final keys = source.keys.where((key) => !key.startsWith('@')).toSet();
    expect(target.keys.where((key) => !key.startsWith('@')).toSet(), keys);
    expect(target['@@locale'], 'id');
    for (final key in keys) {
      expect((target[key] as String).trim(), isNotEmpty, reason: key);
    }
  });

  test('uses Indonesian dates, separators, percentages and duration copy', () {
    expect(
      DateFormat('EEEE, d MMMM y', 'id').format(DateTime(2026, 11, 25)),
      'Rabu, 25 November 2026',
    );
    expect(id.decimal(1250.5, digits: 2), '1.250,50');
    expect(id.percentage(.125, digits: 1), '12,5%');
    // This message is shared by compact timer cards; prose uses long units.
    expect(id.commonHoursMinutes(2, 30), '2 j 30 mnt');
    expect(id.commonMinutesLong(5), '5 menit');
    expect(id.hijriMonth(1), 'Muharam');
    expect(id.hijriMonth(12), 'Zulhijah');
    expect(() => id.hijriMonth(13), throwsRangeError);
    // Currency identity remains an input, never inferred from UI language.
    expect(
      NumberFormat.currency(locale: 'id', name: 'USD').format(5),
      contains('USD'),
    );
  });

  test(
    'common religious search variants match without changing source text',
    () {
      for (final pair in [
        ['sholat', 'salat'],
        ['shalat', 'salat'],
        ['dzikir', 'zikir'],
        ['dzuhur', 'Zuhur'],
        ['maghrib', 'Magrib'],
        ['qadha', 'qada'],
      ]) {
        expect(
          ArabicTextUtils.normalizeForSearch(pair[0]),
          ArabicTextUtils.normalizeForSearch(pair[1]),
        );
      }
      expect(ArabicTextUtils.normalizeForSearch('WhatsApp'), 'whatsapp');
      expect(ArabicTextUtils.normalizeForSearch('الْكَهْف'), 'الكهف');
      expect(ArabicTextUtils.normalizeForSearch('٢:١٨٨'), '2:188');
      expect(AppAlphabet.letter('WhatsApp'), 'W');
      expect(AppAlphabet.letter('Dzikir Harian'), 'D');
      expect(AppAlphabet.letter('Dhuhr Reminder'), 'D');
    },
  );

  test('WIB, WITA and WIT keep their own date at the same instant', () {
    final instant = DateTime.utc(2026, 11, 24, 16, 30);
    final expected = {
      'Asia/Jakarta': (7, '2026-11-24', 23),
      'Asia/Makassar': (8, '2026-11-25', 0),
      'Asia/Jayapura': (9, '2026-11-25', 1),
    };
    for (final entry in expected.entries) {
      final local = tz.TZDateTime.from(instant, tz.getLocation(entry.key));
      expect(local.timeZoneOffset, Duration(hours: entry.value.$1));
      expect(dateKeyFor(local), entry.value.$2);
      expect(local.hour, entry.value.$3);
      // Formatting locale cannot shift an instant or change a calculation key.
      final before = local.millisecondsSinceEpoch;
      DateFormat('EEEE, d MMMM y HH:mm', 'id').format(local);
      expect(local.millisecondsSinceEpoch, before);
    }
  });

  testWidgets('all language directions restore correctly on the mounted tree', (
    tester,
  ) async {
    for (final language in ['en', 'id', 'ar', 'id', 'en']) {
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(language),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Builder(
            builder: (context) {
              expect(
                Directionality.of(context),
                language == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              );
              expect(context.l10n.localeName, language);
              return Text(context.l10n.settingsTitle);
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
