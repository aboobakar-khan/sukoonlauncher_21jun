import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/providers/installed_apps_provider.dart';
import 'package:sukoon_launcher/utils/arabic_text_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Arabic normalization handles diacritics, letters and both digit sets', () {
    expect(ArabicTextUtils.normalizeForSearch('أَذْكَـار'), 'اذكار');
    expect(ArabicTextUtils.normalizeForSearch('إِلَى مَكَّة'), 'الي مكه');
    expect(ArabicTextUtils.normalizeForSearch('آيات ٱلْقُرْآن'), 'ايات القران');
    expect(ArabicTextUtils.normalizeForSearch('١٢٣ ۴۵۶'), '123 456');
  });

  test('installed app search matches Arabic variants without mutating names', () async {
    final directory = await Directory.systemTemp.createTemp('sukoon-arabic-search-');
    Hive.init(directory.path);
    Hive.registerAdapter(InstalledAppAdapter());
    Hive.registerAdapter(FavoriteAppAdapter());
    SharedPreferences.setMockInitialValues({});
    final box = await Hive.openBox<InstalledApp>('installed_apps');
    await Hive.openBox<String>('recently_installed_apps');
    final names = {
      'example.quran': 'القُرْآن الكريم',
      'example.adhkar': 'أَذْكَارِي',
      'example.makkah': 'مَكَّة',
      'example.counter': 'تسبيح ١٢٣',
      'example.reader': 'English Reader',
    };
    await box.addAll(names.entries.map((entry) => InstalledApp(
      packageName: entry.key, appName: entry.value,
    )));
    const channel = MethodChannel('com.sukoon.launcher/apps');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => [
      for (final entry in names.entries) {'package': entry.key, 'name': entry.value},
    ]);
    final container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      messenger.setMockMethodCallHandler(channel, null);
      await Hive.close();
      await directory.delete(recursive: true);
    });
    final notifier = container.read(installedAppsProvider.notifier);
    await notifier.refreshApps();
    expect(notifier.filterApps('القران').single.packageName, 'example.quran');
    expect(notifier.filterApps('اذكاري').single.packageName, 'example.adhkar');
    expect(notifier.filterApps('مكه').single.packageName, 'example.makkah');
    expect(notifier.filterApps('123').single.packageName, 'example.counter');
    expect(notifier.filterApps('۱۲۳').single.packageName, 'example.counter');
    expect(notifier.filterApps('english').single.packageName, 'example.reader');
    expect(notifier.bestAutoLaunchMatch('القران')?.packageName, 'example.quran');
    for (final app in box.values) {
      expect(app.appName, names[app.packageName]);
      expect(app.customName, isNull);
    }
  });
}
