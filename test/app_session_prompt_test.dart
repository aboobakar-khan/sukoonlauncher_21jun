import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/providers/screen_time_provider.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';
import 'package:sukoon_launcher/widgets/app_session_timer_sheet.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;
  int? chosenMinutes;
  var completed = false;

  setUpAll(() async {
    final font = FontLoader('IBMPlexSansArabic')
      ..addFont(rootBundle.load('assets/fonts/IBMPlexSansArabic-Regular.ttf'));
    await font.load();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-session-prompt-');
    Hive.init(directory.path);
    await Hive.openBox('screen_time_config');
    container = ProviderContainer();
    container.read(screenTimeProvider);
    await Future<void>.delayed(Duration.zero);
    chosenMinutes = null;
    completed = false;
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  Future<void> openPrompt(
    WidgetTester tester, {
    String locale = 'en',
    bool light = false,
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final palette = light ? SukoonPalette.light : SukoonPalette.dark;
    await container
        .read(appearanceProvider.notifier)
        .setAppearance(light ? AppAppearance.light : AppAppearance.dark);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(
            fontFamily: 'IBMPlexSansArabic',
            brightness: light ? Brightness.light : Brightness.dark,
            extensions: [palette],
            colorScheme: ColorScheme.fromSeed(
              seedColor: palette.accent,
              brightness: light ? Brightness.light : Brightness.dark,
            ),
          ),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  chosenMinutes = await AppSessionPrompt.show(
                    context,
                    packageName: 'com.instagram.android',
                    appName: 'Instagram',
                  );
                  completed = true;
                },
                child: const Text('Open prompt'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open prompt'));
    await tester.pumpAndSettle();
  }

  testWidgets('closing keeps the user in Sukoon without an unlimited result', (
    tester,
  ) async {
    await openPrompt(tester);
    final l10n = tester.element(find.byType(AppSessionPrompt)).l10n;
    expect(find.text('Open without a limit'), findsNothing);
    expect(find.text(l10n.sessionTimerIntention), findsOneWidget);
    await tester.tap(find.text(l10n.sessionTimerCloseApp));
    await tester.pumpAndSettle();
    expect(completed, isTrue);
    expect(chosenMinutes, isNull);
    expect(container.read(screenTimeProvider).activeSession, isNull);
    expect(find.byType(AppSessionPrompt), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final minutes in [5, 15, 30, 60]) {
    testWidgets('choosing $minutes minutes returns only the selected limit', (
      tester,
    ) async {
      await openPrompt(tester);
      final l10n = tester.element(find.byType(AppSessionPrompt)).l10n;
      final label = minutes < 60
          ? l10n.commonMinutesShort(minutes)
          : l10n.commonHoursShort(minutes ~/ 60);
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(completed, isTrue);
      expect(chosenMinutes, minutes);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets(
    'system back dismisses instead of returning an unlimited choice',
    (tester) async {
      await openPrompt(tester);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(completed, isTrue);
      expect(chosenMinutes, isNull);
      expect(tester.takeException(), isNull);
    },
  );

  for (final locale in ['en', 'ar', 'id']) {
    for (final light in [false, true]) {
      testWidgets(
        '$locale prompt fits larger text in ${light ? 'light' : 'dark'} mode',
        (tester) async {
          await openPrompt(
            tester,
            locale: locale,
            light: light,
            textScale: 1.5,
          );
          final prompt = find.byType(AppSessionPrompt);
          final l10n = tester.element(prompt).l10n;
          expect(find.text(l10n.sessionTimerIntention), findsOneWidget);
          expect(
            Directionality.of(tester.element(prompt)),
            locale == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          );
          expect(tester.takeException(), isNull);
          final close = find.text(l10n.sessionTimerCloseApp);
          await tester.ensureVisible(close);
          await tester.pumpAndSettle();
          await tester.tap(close);
          await tester.pumpAndSettle();
          expect(chosenMinutes, isNull);
          expect(completed, isTrue);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
