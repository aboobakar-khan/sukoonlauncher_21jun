import 'dart:io';
import 'dart:async';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/providers/favorite_apps_provider.dart';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/providers/installed_apps_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('search a 500-app catalog through the installed-app provider', () async {
    final directory = await Directory.systemTemp.createTemp('sukoon-search');
    Hive.init(directory.path);
    Hive.registerAdapter(InstalledAppAdapter());
    Hive.registerAdapter(FavoriteAppAdapter());
    addTearDown(() async {
      await Hive.close();
      await directory.delete(recursive: true);
    });
    SharedPreferences.setMockInitialValues({});
    final box = await Hive.openBox<InstalledApp>('installed_apps');
    await box.addAll(List.generate(500, (i) => InstalledApp(
      packageName: 'example.app$i', appName: 'Example Reader $i',
    )));
    await Hive.openBox<String>('recently_installed_apps');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('com.sukoon.launcher/apps');
    var packages = box.values.map((app) => {'package': app.packageName, 'name': app.appName}).toList();
    var fail = false;
    var discoveries = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      discoveries++;
      if (fail) throw PlatformException(code: 'PACKAGE_MANAGER_UNAVAILABLE');
      final target = call.arguments?['packageName'];
      return packages.where((app) => target == null || app['package'] == target).toList();
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(installedAppsProvider.notifier);
    await notifier.refreshApps();
    expect(discoveries, 1);
    var matches = 0;
    const queries = ['e', 'ex', 'read', 'er', 'no match'];
    for (final q in queries) {
      notifier.filterApps(q);
    }
    final elapsed = Stopwatch()..start();
    for (var i = 0; i < 200; i++) {
      for (final q in queries) {
        matches += notifier.filterApps(q).length;
      }
    }
    elapsed.stop();
    expect(matches, 400000);
    print('500 apps, 1000 queries: ${elapsed.elapsedMilliseconds} ms');
    await notifier.refreshApps();
    final original = box.get(0)!;
    expect(identical(original, box.get(0)), isTrue);
    await notifier.renameApp(original.packageName, 'Personal');
    final favorites = container.read(favoriteAppsProvider.notifier);
    await favorites.toggleFavorite(original.packageName, 'Keep me');
    await favorites.toggleFavorite('example.app99', 'Remove me');
    packages = [
      {'package': original.packageName, 'name': 'Updated label'},
      {'package': 'new.app', 'name': 'New Arrival'},
    ];
    await notifier.refreshApps();
    expect(favorites.getFavoritePackages(), [original.packageName]);
    expect(box.length, 2);
    expect(box.get(0)!.displayName, 'Personal');
    await notifier.renameApp('new.app', 'Recently Added');
    expect(notifier.recentlyInstalled.single.displayName, 'Recently Added');
    expect(notifier.filterApps('updated').single.packageName, original.packageName);
    final unchanged = box.get(0);
    await notifier.refreshApps();
    expect(identical(unchanged, box.get(0)), isTrue);
    await notifier.hideApp(original.packageName);
    expect(notifier.filterApps('personal'), isEmpty);
    expect(notifier.bestAutoLaunchMatch('personal'), isNull);
    await notifier.unhideApp(original.packageName);
    await notifier.renameApp(original.packageName, '');
    expect(notifier.bestAutoLaunchMatch('updated')?.displayName, 'Updated label');
    Future<void> changed(String package) async {
      final done = Completer<void>();
      await messenger.handlePlatformMessage('com.sukoon.launcher/package_changes',
        const StandardMethodCodec().encodeMethodCall(MethodCall('changed', package)), (_) => done.complete());
      await done.future;
    }
    packages.add({'package':'installed.now','name':'Just Installed'});
    await changed('installed.now');
    expect(notifier.filterApps('just').single.packageName, 'installed.now');
    expect(box.length, 3);
    await favorites.toggleFavorite('installed.now', 'Just Installed');
    await notifier.hideApp('installed.now');
    expect(container.read(visibleInstalledAppsProvider).any((a) => a.packageName == 'installed.now'), false);
    expect(notifier.bestAutoLaunchMatch('just'), isNull);
    packages.removeWhere((p) => p['package'] == 'installed.now');
    await changed('installed.now');
    expect(favorites.getFavoritePackages(), [original.packageName]);
    expect(box.length, 2);
    fail = true;
    await notifier.refreshApps();
    expect(box.length, 2);
    expect(notifier.filterApps('arrival').single.packageName, 'new.app');
  });
}
