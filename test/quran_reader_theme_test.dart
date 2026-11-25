import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/features/quran/providers/quran_reader_theme.dart';
import 'package:sukoon_launcher/features/quran/providers/quran_settings_provider.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('quran-reader-theme-');
    Hive.init(directory.path);
    await Hive.openBox<dynamic>('settings');
    await Hive.openBox<String>('quran_settings');
    container = ProviderContainer();
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('Quran palettes persist independently from app appearance', () async {
    final notifier = container.read(quranSettingsProvider.notifier);
    await notifier.ready;

    await notifier.setReaderTheme(QuranReaderTheme.catppuccin);
    expect(
      container.read(quranSettingsProvider).readerTheme,
      QuranReaderTheme.catppuccin,
    );
    expect(container.read(appearanceProvider), AppAppearance.dark);
    expect(
      container.read(quranReaderColorsProvider).background,
      quranReaderThemes[QuranReaderTheme.catppuccin]!.dark.background,
    );

    await container
        .read(appearanceProvider.notifier)
        .setAppearance(AppAppearance.light);
    expect(
      container.read(quranSettingsProvider).readerTheme,
      QuranReaderTheme.catppuccin,
    );
    expect(
      container.read(quranReaderColorsProvider).background,
      quranReaderThemes[QuranReaderTheme.catppuccin]!.light.background,
    );
    expect(
      Hive.box<String>('quran_settings').get('settings'),
      contains('catppuccin'),
    );
  });

  test('six named palettes provide distinct light and dark colors', () {
    expect(QuranReaderTheme.values, hasLength(6));
    for (final theme in QuranReaderTheme.values) {
      final definition = quranReaderThemes[theme]!;
      expect(definition.light.background, isNot(definition.dark.background));
      expect(definition.previewColors, hasLength(3));
    }
  });

  test('migrates a previously saved Quran master palette', () async {
    await Hive.box<dynamic>('settings').put('islamicMasterTheme', 'rosePine');
    final notifier = container.read(quranSettingsProvider.notifier);
    await notifier.ready;

    expect(
      container.read(quranSettingsProvider).readerTheme,
      QuranReaderTheme.rosePine,
    );
    expect(
      Hive.box<String>('quran_settings').get('settings'),
      contains('rosePine'),
    );
  });
}
