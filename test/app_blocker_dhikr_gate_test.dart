import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/widgets/app_blocker_dhikr_gate.dart';

void main() {
  testWidgets('pause confirmation requires 100 dhikr taps', (tester) async {
    bool? confirmed;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                showDialog<bool>(
                  context: context,
                  builder: (_) => const AppBlockerDhikrGate(
                    action: AppBlockerDhikrAction.pause,
                  ),
                ).then((value) => confirmed = value);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    final confirmFinder = find.byKey(
      const ValueKey('app-blocker-dhikr-confirm'),
    );
    expect(tester.widget<FilledButton>(confirmFinder).onPressed, isNull);

    final counterFinder = find.byKey(const ValueKey('app-blocker-dhikr-tap'));
    for (var i = 0; i < 100; i++) {
      await tester.tap(counterFinder);
      await tester.pump();
    }

    expect(find.text('100 / 100'), findsOneWidget);
    expect(tester.widget<FilledButton>(confirmFinder).onPressed, isNotNull);
    await tester.tap(confirmFinder);
    await tester.pumpAndSettle();
    expect(confirmed, isTrue);
  });

  testWidgets('delete uses the same 100-count gate', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showDialog<bool>(
                context: context,
                builder: (_) => const AppBlockerDhikrGate(
                  action: AppBlockerDhikrAction.delete,
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this block rule?'), findsOneWidget);
    expect(find.text('Delete rule'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.byKey(const ValueKey('app-blocker-dhikr-confirm')),
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('Arabic gate fits a narrow screen with larger text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1.5)),
          child: child!,
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showDialog<bool>(
                context: context,
                builder: (_) => const AppBlockerDhikrGate(
                  action: AppBlockerDhikrAction.pause,
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('إيقاف الحجب مؤقتاً؟'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
