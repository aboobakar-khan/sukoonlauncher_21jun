import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/features/islamic_library/library_localizations.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';
import 'package:sukoon_launcher/l10n/app_localizations_ar.dart';
import 'package:sukoon_launcher/l10n/app_localizations_en.dart';
import 'package:sukoon_launcher/utils/arabic_text_utils.dart';

void main() {
  final ar = AppLocalizationsAr();
  final en = AppLocalizationsEn();

  test('Arabic dua count implements all six plural categories', () {
    expect(ar.libraryDuaCount(0), 'لا أدعية');
    expect(ar.libraryDuaCount(1), 'دعاء واحد');
    expect(ar.libraryDuaCount(2), 'دعاءان');
    expect(ar.libraryDuaCount(3), contains('أدعية'));
    expect(ar.libraryDuaCount(11), contains('دعاءً'));
    expect(ar.libraryDuaCount(100), contains('دعاء'));
    expect(en.libraryDuaCount(1), '1 supplication');
    expect(en.libraryDuaCount(2), '2 supplications');
  });

  test('legacy category IDs translate at display boundary only', () {
    const storedCategory = 'Morning Adhkar';
    expect(ar.libraryLabel(storedCategory), 'أذكار الصباح');
    expect(en.libraryLabel(storedCategory), storedCategory);
    expect(storedCategory, 'Morning Adhkar');
    expect(ar.libraryLabel('My custom collection'), 'My custom collection');
  });

  test('all bundled dua metadata titles have an Arabic label', () {
    final entries = jsonDecode(File('assets/hisnul_muslim.json').readAsStringSync())
        as List<dynamic>;
    for (final raw in entries) {
      final title = (raw as Map<String, dynamic>)['title'] as String;
      expect(ar.libraryLabel(title), isNot(title), reason: title);
      expect(ar.libraryLabel(title), matches(RegExp(r'[\u0600-\u06ff]')));
      expect(en.libraryLabel(title), title);
    }
  });

  test('Quran numeric references accept Arabic and Eastern Arabic numerals', () {
    expect(ArabicTextUtils.normalizeForSearch('٢:١٨٨'), '2:188');
    expect(ArabicTextUtils.normalizeForSearch('۲:۱۸۸'), '2:188');
    expect(ArabicTextUtils.normalizeForSearch('الْكَهْف'),
        ArabicTextUtils.normalizeForSearch('الكهف'));
  });

  testWidgets('Arabic interface typography preserves English and font scaling',
      (tester) async {
    late TextStyle arabicStyle;
    late TextStyle englishStyle;
    Future<void> render(Locale locale) async {
      await tester.pumpWidget(MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(builder: (context) {
          const source = TextStyle(
            fontFamily: 'OriginalFont',
            fontSize: 18,
            letterSpacing: 1.3,
          );
          final style = libraryUiStyle(context, source);
          if (locale.languageCode == 'ar') {
            arabicStyle = style;
            expect(Directionality.of(context), TextDirection.rtl);
          } else {
            englishStyle = style;
          }
          return Text('أذكار الصباح', style: style);
        }),
      ));
      await tester.pumpAndSettle();
    }

    await render(const Locale('ar'));
    await render(const Locale('en'));
    expect(arabicStyle.fontFamily, 'IBMPlexSansArabic');
    expect(arabicStyle.letterSpacing, 0);
    expect(arabicStyle.fontSize, 18);
    expect(arabicStyle.height, greaterThanOrEqualTo(1.35));
    expect(englishStyle.fontFamily, 'OriginalFont');
    expect(englishStyle.letterSpacing, 1.3);
  });
}
