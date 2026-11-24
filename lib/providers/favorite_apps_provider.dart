import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/favorite_app.dart';
import '../utils/hive_box_manager.dart';

/// Provider for favorite apps stored permanently with app name
/// No cache, no expiration - instant minimalist performance
class FavoriteAppsNotifier extends StateNotifier<List<FavoriteApp>> {
  FavoriteAppsNotifier() : super([]) {
    ready = _loadFavorites();
  }

  late final Future<void> ready;
  Box<FavoriteApp>? _box;

  Future<void> _loadFavorites() async {
    _box ??= await HiveBoxManager.get<FavoriteApp>('favorite_apps_v2');
    _publish();
  }

  void _publish() {
    if (!mounted) return;
    state = _box!.values.toList()
      ..sort((a, b) => a.addedAt.compareTo(b.addedAt));
  }

  Future<bool> toggleFavorite(String packageName, String appName) async {
    await ready;
    final keys = _box!.keys.where((key) => _box!.get(key)?.packageName == packageName).toList();
    if (keys.isNotEmpty) {
      await _box!.deleteAll(keys);
      _publish();
      return true;
    } else {
      // Check if already at maximum limit (7 apps)
      if (_box!.length >= 7) {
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
  }

  Future<void> pruneMissing(bool Function(String) missing) async {
    await ready;
    final keys = _box!.keys.where((key) => missing(_box!.get(key)!.packageName)).toList();
    if (keys.isEmpty) return;
    await _box!.deleteAll(keys);
    _publish();
  }

  bool isFavorite(String packageName) {
    return state.any((app) => app.packageName == packageName);
  }

  /// Get favorite app names for instant display - no API calls needed
  List<String> getFavoritePackages() {
    return state.map((app) => app.packageName).toList();
  }
}

final favoriteAppsProvider =
    StateNotifierProvider<FavoriteAppsNotifier, List<FavoriteApp>>(
      (ref) => FavoriteAppsNotifier(),
    );
