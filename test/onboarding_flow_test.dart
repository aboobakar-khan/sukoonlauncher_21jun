import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/models/productivity_models.dart';
import 'package:sukoon_launcher/providers/locale_provider.dart';
import 'package:sukoon_launcher/screens/onboarding_screen.dart';
import 'package:sukoon_launcher/theme/app_palette.dart';

import 'support/hive_cleanup.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;
  var storageClosed = false;
  var containerDisposed = false;

  setUp(() async {
    storageClosed = false;
    containerDisposed = false;
    directory = await Directory.systemTemp.createTemp('sukoon-onboarding-');
    Hive.init(directory.path);
    Hive.registerAdapter(PomodoroSettingsAdapter());
    await Hive.openBox('settingsBox');
    await Hive.openBox('settings');
    await Hive.openBox<PomodoroSettings>('pomodoro_settings');
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer();
  });

  tearDown(() async {
    if (!containerDisposed) container.dispose();
    if (!storageClosed) await Hive.close().timeout(const Duration(seconds: 10));
    await directory.delete(recursive: true);
  });

  testWidgets(
    'focus choice applies and language is the final onboarding step',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      try {
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: Consumer(
              builder: (context, ref, _) => MaterialApp(
                locale: ref.watch(localeProvider).effectiveLocale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                theme: ThemeData(
                  brightness: Brightness.light,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: SukoonPalette.light.accent,
                  ),
                  extensions: const [SukoonPalette.light],
                ),
                home: const OnboardingScreen(),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 400));

        expect(
          find.text(contextL10n(tester).onboardingIntroTitle),
          findsOneWidget,
        );
        await tester.tap(find.text(contextL10n(tester).onboardingNext));
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          find.text(contextL10n(tester).onboardingFocusQuestion),
          findsOneWidget,
        );

        final selectedDuration = contextL10n(tester).commonMinutesShort(45);
        final selectedDurationFinder = find.text(selectedDuration);
        await tester.ensureVisible(selectedDurationFinder);
        await tester.pump();
        await tester.tap(selectedDurationFinder);
        await tester.pump(const Duration(milliseconds: 200));
        expect(
          Hive.box<PomodoroSettings>(
            'pomodoro_settings',
          ).getAt(0)!.focusMinutes,
          45,
        );

        await tester.tap(find.text(contextL10n(tester).onboardingNext));
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          find.text(contextL10n(tester).onboardingHomeTitle),
          findsOneWidget,
        );

        await tester.tap(find.text(contextL10n(tester).commonSkip));
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          find.text(contextL10n(tester).onboardingLanguageTitle),
          findsOneWidget,
        );
        expect(find.text('English'), findsOneWidget);
        expect(find.text('العربية'), findsOneWidget);
        expect(find.text('Bahasa Indonesia'), findsOneWidget);
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        container.dispose();
        containerDisposed = true;
        await tester.pump();
        await closeHiveForWidgetTest(tester);
        storageClosed = true;
      }
    },
  );
}

AppLocalizations contextL10n(WidgetTester tester) =>
    tester.element(find.byType(OnboardingScreen)).l10n;
