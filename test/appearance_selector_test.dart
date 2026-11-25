import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';
import 'package:sukoon_launcher/screens/donation_screen.dart';
import 'package:sukoon_launcher/screens/rate_sukoon_screen.dart';
import 'package:sukoon_launcher/screens/theme_color_picker_screen.dart';
import 'package:sukoon_launcher/screens/zen_mode_entry_screen.dart';

ThemeData _theme(SukoonPalette colors) => ThemeData(
  brightness: colors.isLight ? Brightness.light : Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: colors.accent,
    brightness: colors.isLight ? Brightness.light : Brightness.dark,
    surface: colors.background,
  ),
  scaffoldBackgroundColor: colors.background,
  extensions: [colors],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-appearance-ui-');
    Hive.init(directory.path);
    await Hive.openBox('settings');
    container = ProviderContainer();
    container.read(appearanceProvider);
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  testWidgets(
    'two appearance choices persist and interpolate the route colors',
    (tester) async {
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Consumer(
            builder: (context, ref, _) {
              final appearance = ref.watch(appearanceProvider);
              return MaterialApp(
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                theme: _theme(SukoonPalette.light),
                darkTheme: _theme(SukoonPalette.dark),
                themeMode: appearance == AppAppearance.light
                    ? ThemeMode.light
                    : ThemeMode.dark,
                themeAnimationDuration: const Duration(milliseconds: 260),
                home: Builder(
                  builder: (context) => Scaffold(
                    backgroundColor: context.sukoonColors.background,
                    body: const Padding(
                      padding: EdgeInsets.all(24),
                      child: AppearanceSelector(),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      expect(find.byType(InkWell), findsNWidgets(2));
      Color background() =>
          tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor!;
      expect(background(), SukoonPalette.dark.background);

      // The tap starts a Hive write; allow real I/O while the widget clock
      // remains available for sampling the AnimatedTheme below.
      await tester.runAsync(() => tester.tap(find.text('Light')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(background(), isNot(SukoonPalette.dark.background));
      expect(background(), isNot(SukoonPalette.light.background));
      await tester.pumpAndSettle();
      expect(background(), SukoonPalette.light.background);
      expect(container.read(appearanceProvider), AppAppearance.light);
      expect(Hive.box('settings').get(AppearanceNotifier.storageKey), 'light');
      expect(tester.takeException(), isNull);

      await tester.runAsync(() => tester.tap(find.text('Dark')));
      await tester.pumpAndSettle();
      expect(background(), SukoonPalette.dark.background);
      expect(Hive.box('settings').get(AppearanceNotifier.storageKey), 'dark');
    },
  );

  testWidgets(
    'Arabic appearance choices fit narrow screens and enlarged text',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('ar'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: _theme(SukoonPalette.light),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.8)),
              child: child!,
            ),
            home: const ThemeColorPickerScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = tester.element(find.byType(ThemeColorPickerScreen)).l10n;
      expect(find.text(l10n.appearanceLight), findsOneWidget);
      expect(find.text(l10n.appearanceDark), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  for (final colors in [SukoonPalette.light, SukoonPalette.dark]) {
    for (final screen in <Widget>[
      const DonationScreen(),
      const RateSukoonScreen(),
      const ZenModeEntryScreen(),
    ]) {
      testWidgets(
        '${screen.runtimeType} uses ${colors.isLight ? 'light' : 'dark'} surfaces and readable text',
        (tester) async {
          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: MaterialApp(
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                theme: _theme(colors),
                home: screen,
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(
            tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor,
            colors.background,
          );
          if (screen is DonationScreen || screen is RateSukoonScreen) {
            expect(
              tester.widget<AppBar>(find.byType(AppBar)).foregroundColor,
              colors.textPrimary,
            );
          }
          final styles = tester
              .widgetList<Text>(find.byType(Text))
              .map((text) => text.style?.color)
              .whereType<Color>();
          expect(styles, contains(colors.textPrimary));
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
