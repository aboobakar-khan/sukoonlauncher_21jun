import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';
import 'package:sukoon_launcher/l10n/kahf_reminders.dart';

Map<String, dynamic> _catalogue(String language) =>
    jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
        as Map<String, dynamic>;

void main() {
  for (final locale in AppLocalizations.supportedLocales) {
    test('${locale.languageCode} has all 50 local Kahf reflections', () async {
      final l10n = await AppLocalizations.delegate.load(locale);
      final catalogue = _catalogue(locale.languageCode);
      final reminders = kahfReminders(l10n);
      expect(reminders, hasLength(50));
      expect(reminders.toSet(), hasLength(50));
      expect(
        catalogue.keys.where((key) => RegExp(r'^zenQuote\d+$').hasMatch(key)),
        unorderedEquals([for (var i = 1; i <= 50; i++) 'zenQuote$i']),
      );
      for (var i = 0; i < reminders.length; i++) {
        final reminder = reminders[i];
        expect(reminder, catalogue['zenQuote${i + 1}']);
        expect(reminder.trim(), isNotEmpty);
        expect(reminder, reminder.trim());
        expect(reminder, isNot(contains(r'\n')));
        expect(reminder, isNot(contains('\n')));
        expect(reminder, isNot(contains('ﷺ')));
        expect(
          RegExp(
            r'\b(quran|surah|hadith|narrated|sahih|bukhari)\b|قال الله|قال رسول|رواه',
            caseSensitive: false,
          ).hasMatch(reminder),
          isFalse,
          reason: 'Reflections must not be presented as sourced quotations.',
        );
      }
    });

    test('${locale.languageCode} localizes timer and folder actions', () async {
      final l10n = await AppLocalizations.delegate.load(locale);
      final catalogue = _catalogue(locale.languageCode);
      expect(catalogue.containsKey('sessionTimerNoLimit'), isFalse);
      expect(l10n.sessionTimerIntention.split('\n'), hasLength(2));
      expect(l10n.sessionTimerIntention, isNot(contains(r'\n')));
      expect(l10n.sessionTimerCloseApp.trim(), isNotEmpty);
      expect(l10n.favoritesAppsTab.trim(), isNotEmpty);
      expect(l10n.favoritesFoldersTab.trim(), isNotEmpty);
      expect(l10n.favoritesSearchHint.trim(), isNotEmpty);
      expect(l10n.favoritesEmptyFolder.trim(), isNotEmpty);
      expect(l10n.favoritesNoFolders.trim(), isNotEmpty);
      for (final count in [0, 1, 2, 3, 11, 100]) {
        expect(l10n.favoritesFolderAppCount(count).trim(), isNotEmpty);
        expect(l10n.favoritesFolderAppCount(count), isNot(contains('{count}')));
      }
    });
  }

  test('Kahf copy replaces generic affirmations in every language', () {
    final genericMessages = {
      'en': ['Rest your mind', 'You chose this', 'You are enough'],
      'ar': ['أرح ذهنك', 'أنتَ من اختار هذا', 'أنتَ كافٍ'],
      'id': [
        'Istirahatkan pikiran',
        'Anda yang memilih ini',
        'Diri Anda berharga',
      ],
    };
    final english = _catalogue('en');
    for (final locale in AppLocalizations.supportedLocales) {
      final catalogue = _catalogue(locale.languageCode);
      final reminders = [for (var i = 1; i <= 50; i++) catalogue['zenQuote$i']];
      for (final old in genericMessages[locale.languageCode] ?? <String>[]) {
        expect(reminders, isNot(contains(old)));
      }
      if (locale.languageCode != 'en') {
        for (var i = 1; i <= 50; i++) {
          expect(catalogue['zenQuote$i'], isNot(english['zenQuote$i']));
        }
      }
    }
  });
}
