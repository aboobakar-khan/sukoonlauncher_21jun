import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/l10n/dashboard_labels.dart';
import 'package:sukoon_launcher/l10n/app_localizations_ar.dart';
import 'package:sukoon_launcher/l10n/app_localizations_en.dart';
import 'package:sukoon_launcher/screens/minimalist_duas_screen.dart';
import 'package:sukoon_launcher/screens/minimalist_hadiths_screen.dart';

Widget localizedTestApp(Locale locale, Widget child) => MaterialApp(
  locale: locale,
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: child,
);

void main() {
  test(
    'dashboard labels localize identifiers without replacing unknown data',
    () {
      final ar = AppLocalizationsAr();
      final en = AppLocalizationsEn();
      expect(ar.dashboardLabel('Sadaqah'), 'صدقة');
      expect(en.dashboardLabel('Sadaqah'), 'Sadaqah');
      expect(ar.dashboardLabel('faith'), 'الإيمان');
      expect(ar.dashboardLabel('My custom category'), 'My custom category');
      expect(ar.dashboardLabel('WhatsApp'), 'WhatsApp');
    },
  );

  test('Arabic saved verse counts use distinct plural forms', () {
    final ar = AppLocalizationsAr();
    expect(ar.dashboardSavedVersesCount(0), 'لا توجد آيات محفوظة');
    expect(ar.dashboardSavedVersesCount(1), 'آية واحدة محفوظة');
    expect(ar.dashboardSavedVersesCount(2), 'آيتان محفوظتان');
    expect(ar.dashboardSavedVersesCount(3), contains('آيات محفوظة'));
    expect(ar.dashboardSavedVersesCount(11), contains('آية محفوظة'));
  });

  testWidgets(
    'legacy Dua reader switches its interface and direction instantly',
    (tester) async {
      await tester.pumpWidget(
        localizedTestApp(const Locale('en'), const MinimalistDuasScreen()),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(AppLocalizationsEn().dashboardFortyDuas),
        findsOneWidget,
      );
      await tester.pumpWidget(
        localizedTestApp(const Locale('ar'), const MinimalistDuasScreen()),
      );
      await tester.pumpAndSettle();
      final title = find.text(AppLocalizationsAr().dashboardFortyDuas);
      expect(title, findsOneWidget);
      expect(Directionality.of(tester.element(title)), TextDirection.rtl);
      expect(find.text('MORNING'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('translated Hadith categories continue filtering by stable IDs', (
    tester,
  ) async {
    final ar = AppLocalizationsAr();
    await tester.pumpWidget(
      localizedTestApp(const Locale('ar'), const MinimalistHadithsScreen()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(ar.dashboardLabel('faith')).first);
    await tester.pumpAndSettle();
    expect(find.text(ar.settingsHadithsCount(5)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
