import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/favorite_app.dart';
import '../utils/hive_box_manager.dart';

/// Provider for favorite apps stored permanently with app name
/// No cache, no expiration - instant minimalist performance
class FavoriteAppsNotifier extends StateNotifier<List<FavoriteApp>> {
  static const maxFavorites = 7;

  FavoriteAppsNotifier() : super([]) {
    ready = _loadFavorites();
  }

  late final Future<void> ready;
  Box<FavoriteApp>? _box;
  Future<void> _pendingMutation = Future<void>.value();

  // App and folder choices share one limit, including fast consecutive taps.
  Future<T> _mutate<T>(Future<T> Function() mutation) {
    final result = _pendingMutation.then((_) => mutation());
    _pendingMutation = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return result;
  }

  Future<void> _loadFavorites() async {
    _box ??= await HiveBoxManager.get<FavoriteApp>('favorite_apps_v2');
    _publish();
  }

  void _publish() {
    if (!mounted) return;
    state = _box!.values.toList()
      ..sort((a, b) {
        if (a.isFolder != b.isFolder) return a.isFolder ? 1 : -1;
        return a.addedAt.compareTo(b.addedAt);
      });
  }

  Future<bool> toggleFavorite(String packageName, String appName) =>
      _mutate(() async {
        await ready;
        final keys = _box!.keys
            .where((key) => _box!.get(key)?.packageName == packageName)
            .toList();
        if (keys.isNotEmpty) {
          await _box!.deleteAll(keys);
          _publish();
          return true;
        } else {
          // Apps and folders each occupy one of the seven favorite slots.
          if (_box!.length >= maxFavorites) {
            return false; // Deny adding more than 7 favorites
          }

          // Add to favorites with app name stored permanently
          final favoriteApp = FavoriteApp(
            packageName: packageName,
            appName: appName,
          );
          await _box!.add(favoriteApp);
          _publish();
          return true;
        }
      });

  Future<bool> toggleFolderFavorite(String name) {
    if (name.trim().isEmpty) return Future<bool>.value(false);
    return toggleFavorite(FavoriteApp.folderPackageName(name), name);
  }

  Future<void> renameFolderFavorite(String oldName, String newName) =>
      _mutate(() async {
        await ready;
        final oldId = FavoriteApp.folderPackageName(oldName);
        final newId = FavoriteApp.folderPackageName(newName);
        final matches = _box!.keys
            .where((key) => _box!.get(key)?.packageName == oldId)
            .toList();
        for (final key in matches) {
          final favorite = _box!.get(key)!;
          await _box!.put(
            key,
            favorite.copyWith(packageName: newId, appName: newName),
          );
        }
        if (matches.isNotEmpty) _publish();
      });

  Future<void> removeFolderFavorite(String name) => _mutate(() async {
    await ready;
    final id = FavoriteApp.folderPackageName(name);
    final keys = _box!.keys
        .where((key) => _box!.get(key)?.packageName == id)
        .toList();
    if (keys.isEmpty) return;
    await _box!.deleteAll(keys);
    _publish();
  });

  Future<void> pruneMissing(bool Function(String) missing) => _mutate(() async {
    await ready;
    final keys = _box!.keys.where((key) {
      final favorite = _box!.get(key)!;
      return !favorite.isFolder && missing(favorite.packageName);
    }).toList();
    if (keys.isEmpty) return;
    await _box!.deleteAll(keys);
    _publish();
  });

  bool isFavorite(String packageName) {
    return state.any((app) => app.packageName == packageName);
  }

  /// Get favorite app names for instant display - no API calls needed
  List<String> getFavoritePackages() {
    return state
        .where((app) => !app.isFolder)
        .map((app) => app.packageName)
        .toList();
  }
}

final favoriteAppsProvider =
    StateNotifierProvider<FavoriteAppsNotifier, List<FavoriteApp>>(
      (ref) => FavoriteAppsNotifier(),
    );
