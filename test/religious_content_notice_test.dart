import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/widgets/religious_content_notice.dart';

void main() {
  test('source language direction remains independent of the UI locale', () {
    expect(religiousSourceDirection('ur-PK'), TextDirection.rtl);
    expect(religiousSourceDirection('arabic'), TextDirection.rtl);
    expect(religiousSourceDirection('id'), TextDirection.ltr);
    expect(religiousSourceDirection('en'), TextDirection.ltr);
    expect(religiousSourceDirection(null), TextDirection.ltr);
  });

  Future<void> showNotice(
    WidgetTester tester,
    String language,
    ReligiousContentNotice notice, {
    double textScale = 1,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(language),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(body: SingleChildScrollView(child: notice)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Indonesian identifies the unchanged English source', (
    tester,
  ) async {
    const source = 'Original source text — kept exactly.';
    await showNotice(
      tester,
      'id',
      const ReligiousContentNotice.english(child: Text(source)),
    );
    final l10n = AppLocalizations.of(
      tester.element(find.byType(ReligiousContentNotice)),
    );
    expect(find.text(l10n.contentEnglishFallback), findsOneWidget);
    expect(find.text(source), findsOneWidget);
  });

  testWidgets('selected Urdu source is not described as English', (
    tester,
  ) async {
    await showNotice(
      tester,
      'id',
      const ReligiousContentNotice.source(language: 'urdu'),
    );
    final l10n = AppLocalizations.of(
      tester.element(find.byType(ReligiousContentNotice)),
    );
    expect(find.text(l10n.contentLanguageNotice('Urdu')), findsOneWidget);
    expect(find.text(l10n.contentEnglishFallback), findsNothing);
  });

  testWidgets('untagged legacy source does not invent a language', (
    tester,
  ) async {
    await showNotice(tester, 'id', const ReligiousContentNotice.source());
    final l10n = AppLocalizations.of(
      tester.element(find.byType(ReligiousContentNotice)),
    );
    expect(
      find.text(l10n.contentLanguageNotice(l10n.contentSourceLanguage)),
      findsOneWidget,
    );
  });

  for (final language in ['en', 'ar']) {
    testWidgets('$language keeps the existing child and adds no notice', (
      tester,
    ) async {
      const source = 'النص العربي الأصلي';
      await showNotice(
        tester,
        language,
        const ReligiousContentNotice.english(
          child: Text(source, textDirection: TextDirection.rtl),
        ),
      );
      expect(find.byType(Text), findsOneWidget);
      final text = tester.widget<Text>(find.text(source));
      expect(text.textDirection, TextDirection.rtl);
      expect(text.data, source);
    });
  }

  testWidgets('notice wraps at small widths and large text scales', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await showNotice(
      tester,
      'id',
      const ReligiousContentNotice.english(
        child: Text('Existing English source text.'),
      ),
      textScale: 1.8,
    );
    expect(tester.takeException(), isNull);
  });
}
