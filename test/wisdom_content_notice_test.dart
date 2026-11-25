import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';
import 'package:sukoon_launcher/l10n/app_localizations_id.dart';
import 'package:sukoon_launcher/screens/launcher_shell.dart';
import 'package:sukoon_launcher/services/wisdom_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-wisdom-notice-');
    Hive.init(directory.path);
    final settings = await Hive.openBox('settings');
    await settings.putAll({
      'islamicAppearanceMode': 'dark',
      'islamicThemeMode': 'dark',
    });
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  final notice = AppLocalizationsId().contentLanguageNotice('Inggris');
  for (final language in ['id', 'en', 'ar']) {
    testWidgets('$language wisdom card and detail retain labeled source text', (
      tester,
    ) async {
      // Exercise the real bundled WisdomService and IslamicHubScreen rather
      // than replacing the private card with an artificial test component.
      final entry = await tester.runAsync(WisdomService.todaysWisdom);
      expect(entry, isNotNull);
      final controller = PageController();
      final container = ProviderContainer();
      addTearDown(controller.dispose);
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: Locale(language),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: IslamicHubScreen(pageController: controller),
          ),
        ),
      );
      // The list builds its card after the first frame. Let its real asset I/O
      // and decoding isolate finish before asserting the rendered source text.
      await tester.runAsync(WisdomService.todaysWisdom);
      await tester.pumpAndSettle();
      expect(find.text(entry!.wisdom), findsOneWidget);
      expect(find.text('— ${entry.attributedTo}'), findsOneWidget);
      expect(
        find.text(notice),
        language == 'id' ? findsOneWidget : findsNothing,
      );

      await tester.tap(find.text(entry.wisdom));
      await tester.pumpAndSettle();
      final detail = find.byType(DraggableScrollableSheet);
      expect(detail, findsOneWidget);
      expect(
        find.descendant(of: detail, matching: find.text(notice)),
        language == 'id' ? findsOneWidget : findsNothing,
      );
      expect(
        find.descendant(of: detail, matching: find.text('“${entry.wisdom}”')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: detail,
          matching: find.text('— ${entry.attributedTo}'),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    });
  }
}
