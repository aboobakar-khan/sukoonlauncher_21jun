import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/providers/app_folder_provider.dart';
import 'package:sukoon_launcher/providers/favorite_apps_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp(
      'sukoon-folder-shortcuts-',
    );
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(8)) {
      Hive.registerAdapter(FavoriteAppAdapter());
    }
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer();
    await container.read(favoriteAppsProvider.notifier).ready;
    await container.read(appFolderProvider.notifier).ready;
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test(
    'existing app favorites and Unicode folder favorites persist together',
    () async {
      final favorites = container.read(favoriteAppsProvider.notifier);
      await favorites.toggleFavorite('org.quran', 'Quran');
      const folderName = 'تركيز / Study';
      await favorites.toggleFolderFavorite(folderName);
      final before = container.read(favoriteAppsProvider);
      expect(before.length, 2);
      expect(before.first.isFolder, isFalse);
      expect(before.last.folderName, folderName);
      expect(
        before.last.packageName,
        FavoriteApp.folderPackageName(folderName),
      );

      container.dispose();
      await Hive.close();
      container = ProviderContainer();
      await container.read(favoriteAppsProvider.notifier).ready;
      final restored = container.read(favoriteAppsProvider);
      expect(restored.first.packageName, 'org.quran');
      expect(restored.last.folderName, folderName);
      // Hive's existing DateTime adapter persists millisecond precision.
      expect(
        restored.last.addedAt.millisecondsSinceEpoch,
        before.last.addedAt.millisecondsSinceEpoch,
      );
      expect(
        container.read(favoriteAppsProvider.notifier).getFavoritePackages(),
        ['org.quran'],
      );
    },
  );

  test(
    'app favorites stay above folders regardless of selection order',
    () async {
      final favorites = container.read(favoriteAppsProvider.notifier);
      await favorites.toggleFolderFavorite('Study');
      await favorites.toggleFavorite('org.quran', 'Quran');

      final ordered = container.read(favoriteAppsProvider);
      expect(ordered.map((favorite) => favorite.isFolder), [false, true]);
      expect(ordered.first.appName, 'Quran');
      expect(ordered.last.folderName, 'Study');
    },
  );

  test(
    'catalog pruning removes missing apps but preserves folder shortcuts',
    () async {
      final favorites = container.read(favoriteAppsProvider.notifier);
      await favorites.toggleFavorite('missing.app', 'Missing');
      await favorites.toggleFolderFavorite('Social');
      final examinedPackages = <String>[];
      await favorites.pruneMissing((packageName) {
        examinedPackages.add(packageName);
        return true;
      });
      expect(examinedPackages, ['missing.app']);
      expect(container.read(favoriteAppsProvider).single.folderName, 'Social');
    },
  );

  test(
    'app and folder additions share seven slots even on concurrent taps',
    () async {
      final favorites = container.read(favoriteAppsProvider.notifier);
      for (var index = 0; index < 6; index++) {
        await favorites.toggleFavorite('app.$index', 'App $index');
      }
      final accepted = await Future.wait([
        favorites.toggleFolderFavorite('Social'),
        favorites.toggleFavorite('app.extra', 'Extra'),
      ]);
      expect(accepted.where((value) => value).length, 1);
      expect(container.read(favoriteAppsProvider).length, 7);
      await favorites.toggleFolderFavorite('Social');
      expect(container.read(favoriteAppsProvider).length, 6);
      expect(await favorites.toggleFavorite('app.extra', 'Extra'), isTrue);
    },
  );

  test(
    'renaming and deleting a folder keeps its home shortcut in sync',
    () async {
      final folders = container.read(appFolderProvider.notifier);
      final favorites = container.read(favoriteAppsProvider.notifier);
      await folders.createFolder('Study');
      await folders.moveAppToFolder('example.reader', 'Study');
      await favorites.toggleFolderFavorite('Study');
      final addedAt = container.read(favoriteAppsProvider).single.addedAt;

      await folders.renameFolder('Study', 'Reading');
      final renamed = container.read(favoriteAppsProvider).single;
      expect(renamed.folderName, 'Reading');
      expect(renamed.packageName, FavoriteApp.folderPackageName('Reading'));
      expect(renamed.addedAt, addedAt);
      expect(folders.getCategoryFor('example.reader'), 'Reading');
      await folders.renameFolder('Reading', 'Social');
      expect(container.read(favoriteAppsProvider).single.folderName, 'Reading');
      await folders.deleteFolder('Reading');
      expect(container.read(favoriteAppsProvider), isEmpty);
      expect(container.read(appFolderProvider).customFolders, isEmpty);
      expect(folders.getCategoryFor('example.reader'), 'Productivity');
    },
  );
}
