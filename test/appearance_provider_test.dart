import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/providers/hub_theme_provider.dart';
import 'package:sukoon_launcher/providers/islamic_theme_provider.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-appearance-');
    Hive.init(directory.path);
    await Hive.openBox<dynamic>('settings');
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer();
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test(
    'appearance persists across a new provider and reopened settings',
    () async {
      final notifier = container.read(appearanceProvider.notifier);
      expect(container.read(appearanceProvider), AppAppearance.dark);
      await notifier.setAppearance(AppAppearance.light);
      expect(
        Hive.box<dynamic>('settings').get(AppearanceNotifier.storageKey),
        'light',
      );

      container.dispose();
      await Hive.close();
      await Hive.openBox<dynamic>('settings');
      container = ProviderContainer();
      expect(container.read(appearanceProvider), AppAppearance.light);
    },
  );

  test(
    'feature controls share one appearance and preserve reader typography',
    () async {
      container.read(themeColorProvider);
      container.read(hubThemeLightModeProvider);
      container.read(islamicThemeProvider);
      container.read(readerSettingsProvider);
      await Future<void>.delayed(Duration.zero);
      await container.read(readerSettingsProvider.notifier).setFontSize(22);
      await container
          .read(readerSettingsProvider.notifier)
          .setLineSpacing(LineSpacingMode.relaxed);

      await container
          .read(appearanceProvider.notifier)
          .setAppearance(AppAppearance.light);
      expect(container.read(themeColorProvider).isLight, isTrue);
      expect(container.read(hubThemeLightModeProvider), isTrue);
      expect(container.read(islamicThemeProvider), IslamicThemeMode.light);
      expect(container.read(readerSettingsProvider).theme, ReaderTheme.paper);

      await container.read(islamicThemeProvider.notifier).toggle();
      expect(container.read(appearanceProvider), AppAppearance.dark);
      expect(container.read(hubThemeLightModeProvider), isFalse);
      expect(container.read(readerSettingsProvider).theme, ReaderTheme.night);
      expect(container.read(readerSettingsProvider).fontSize, 22);
      expect(
        container.read(readerSettingsProvider).lineSpacing,
        LineSpacingMode.relaxed,
      );
      expect(
        Hive.box<dynamic>('settings').get(AppearanceNotifier.storageKey),
        'dark',
      );
    },
  );
}
