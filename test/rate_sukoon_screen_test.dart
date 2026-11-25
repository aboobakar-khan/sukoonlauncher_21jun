import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';
import 'package:sukoon_launcher/screens/rate_sukoon_screen.dart';

void main() {
  Future<void> pumpEntry(
    WidgetTester tester, {
    String locale = 'en',
    double textScale = 1,
    Size? size,
  }) async {
    if (size != null) {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
    }

    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => showRateSukoonPage(context),
                child: const Text('Open rate page'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('rate page matches the support page flow and returns cleanly', (
    tester,
  ) async {
    await pumpEntry(tester);
    await tester.tap(find.text('Open rate page'));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(RateSukoonScreen));
    final l10n = AppLocalizations.of(context);
    expect(find.text(l10n.dashboardThanksSukoon), findsOneWidget);
    expect(find.text(l10n.dashboardRatingExplanation), findsOneWidget);
    expect(find.text(l10n.dashboardConstantlyImproving), findsOneWidget);
    expect(find.text(l10n.dashboardShareFeedback), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Open rate page'), findsOneWidget);
  });

  testWidgets('large Arabic text stays within a narrow phone viewport', (
    tester,
  ) async {
    await pumpEntry(
      tester,
      locale: 'ar',
      textScale: 1.8,
      size: const Size(320, 640),
    );
    await tester.tap(find.text('Open rate page'));
    await tester.pumpAndSettle();

    expect(find.byType(RateSukoonScreen), findsOneWidget);
    expect(find.byType(OutlinedButton), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
