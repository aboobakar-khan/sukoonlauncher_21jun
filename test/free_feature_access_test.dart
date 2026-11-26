import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/providers/clock_style_provider.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';
import 'package:sukoon_launcher/providers/time_format_provider.dart';
import 'package:sukoon_launcher/screens/clock_style_picker_screen.dart';

import 'support/hive_cleanup.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late Box settings;
  late ProviderContainer container;
  var storageClosed = false;
  var containerDisposed = false;

  setUp(() async {
    storageClosed = false;
    containerDisposed = false;
    directory = await Directory.systemTemp.createTemp('sukoon-free-access-');
    Hive.init(directory.path);
    settings = await Hive.openBox('settings');
    await settings.putAll({
      'clockStyle': ClockStyle.word.name,
      'timeFormat': TimeFormat.hour24.name,
      AppearanceNotifier.storageKey: AppAppearance.light.name,
    });
    container = ProviderContainer();
    container.read(clockStyleProvider);
    container.read(timeFormatProvider);
    await Future<void>.delayed(Duration.zero);
  });

  tearDown(() async {
    if (!containerDisposed) container.dispose();
    if (!storageClosed) await Hive.close().timeout(const Duration(seconds: 10));
    await directory.delete(recursive: true);
  });

  for (final locale in ['en', 'ar', 'id']) {
    testWidgets(
      'every clock style is freely selectable with existing settings ($locale)',
      (tester) async {
        try {
          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: MaterialApp(
                locale: Locale(locale),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                theme: ThemeData(extensions: const [SukoonPalette.light]),
                home: const ClockStylePickerScreen(),
              ),
            ),
          );
          await tester.pump();
          // A saved style beyond the former three free clocks stays selected.
          expect(container.read(clockStyleProvider), ClockStyle.word);
          final context = tester.element(find.byType(ClockStylePickerScreen));
          final l10n = context.l10n;

          for (final style in ClockStyle.values) {
            final label = find.text(l10n.clockStyleName(style));
            await tester.scrollUntilVisible(
              label,
              180,
              scrollable: find.byType(Scrollable).first,
            );
            // Begin and drain persistence in real time, rather than creating a
            // Hive write in the fake widget zone and awaiting it from runAsync.
            await tester.runAsync(() async {
              await tester.tap(label);
              await settings.flush();
            });
            await tester.pump(const Duration(milliseconds: 250));
            expect(container.read(clockStyleProvider), style);
            expect(settings.get('clockStyle'), style.name);
            expect(find.byType(ClockStylePickerScreen), findsOneWidget);
            expect(find.byIcon(Icons.lock_rounded), findsNothing);
            expect(tester.takeException(), isNull);
          }

          expect(settings.get('timeFormat'), TimeFormat.hour24.name);
          expect(
            settings.get(AppearanceNotifier.storageKey),
            AppAppearance.light.name,
          );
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
}
