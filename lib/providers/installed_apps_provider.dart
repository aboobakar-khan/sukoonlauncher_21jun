import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/installed_app.dart';
import 'favorite_apps_provider.dart';
import '../utils/app_filter_utils.dart';
import '../utils/arabic_text_utils.dart';
import '../utils/hive_box_manager.dart';

/// Provider for installed apps stored permanently in Hive
/// Loaded into memory, no cache, instant filtering
/// True minimalist architecture
class InstalledAppsNotifier extends StateNotifier<List<InstalledApp>> {
  InstalledAppsNotifier(this._favorites) : super([]) {
    _listenForChanges();
    _cacheReady = _loadApps();
    unawaited(refreshApps());
  }

  late final Future<void> _cacheReady;
  Box<InstalledApp>? _box;
  Box<String>? _riBox;
  Future<void>? _refresh;
  static const _events = MethodChannel('com.sukoon.launcher/package_changes');
  final FavoriteAppsNotifier _favorites;
  final _changedPackages = <String>{};
  bool _needsRefresh = false;
  final _searchEntries = Expando<_SearchEntry>();

  void _listenForChanges() {
    _events.setMethodCallHandler((call) async {
      if (call.method != 'changed') return;
      final package = call.arguments;
      if (package is String && package.isNotEmpty) {
        _changedPackages.add(package);
      } else {
        _needsRefresh = true;
      }
      await _drain();

    });
  }

  @override
  void dispose() {
    _events.setMethodCallHandler(null);
    super.dispose();
  }

  /// Recently installed apps (detected on refresh)
  List<InstalledApp> _recentlyInstalled = [];
  List<InstalledApp> get recentlyInstalled => _recentlyInstalled
      .where((app) => !isHidden(app.packageName)).toList();

  /// Hidden apps — persisted in SharedPreferences
  static const _kHiddenAppsKey = 'hidden_app_packages';
  Set<String> _hiddenPackages = {};
  Set<String> get hiddenPackages => _hiddenPackages;

  /// Load apps from Hive into memory
  Future<void> _loadApps() async {
    _box ??= await HiveBoxManager.get<InstalledApp>('installed_apps');

    // Load hidden apps set
    await _loadHiddenApps();

    if (!mounted) return;
    await _openRecentApps();
    if (mounted && _box!.isNotEmpty) {
      _publishApps();
    }
  }

  void _publishApps() {
    final apps = _box!.values.toList()
      ..sort((a, b) => a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));
    final recentPackages = _riBox?.values.toSet() ?? const <String>{};
    _recentlyInstalled = apps.where((app) => recentPackages.contains(app.packageName)).toList();
    state = apps;
  }

  /// Load hidden app packages from SharedPreferences
  Future<void> _loadHiddenApps() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(_kHiddenAppsKey) ?? [];
      _hiddenPackages = list.toSet();
    } catch (_) {}
  }

  /// Save hidden app packages to SharedPreferences
  Future<void> _saveHiddenApps() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_kHiddenAppsKey, _hiddenPackages.toList());
    } catch (_) {}
  }

  /// Hide an app from the app list
  Future<void> hideApp(String packageName) async {
    await _cacheReady;
    if (!mounted) return;
    _hiddenPackages.add(packageName);
    await _saveHiddenApps();
    // Trigger state rebuild so listeners update
    if (mounted) state = [...state];
  }

  /// Unhide an app — make it visible again in the app list
  Future<void> unhideApp(String packageName) async {
    await _cacheReady;
    if (!mounted) return;
    _hiddenPackages.remove(packageName);
    await _saveHiddenApps();
    // Trigger state rebuild so listeners update
    if (mounted) state = [...state];
  }

  /// Check if an app is hidden
  bool isHidden(String packageName) => _hiddenPackages.contains(packageName);

  /// Get all hidden apps (for settings screen)
  List<InstalledApp> get hiddenApps =>
      state.where((app) => _hiddenPackages.contains(app.packageName)).toList();

  Future<void> _openRecentApps() async {
    try {
      _riBox ??= await HiveBoxManager.get<String>('recently_installed_apps');
    } catch (error) {
      debugPrint('Could not open recently installed apps: $error');
    }
  }

  /// Save recently installed apps to Hive
  Future<void> _saveRecentlyInstalled(List<String> packages) async {
    try {
      final staleKeys = _riBox!.keys.where((key) => key is! int || key >= packages.length).toList();
      // Batch write instead of sequential adds
      final map = <int, String>{};
      for (var i = 0; i < packages.length; i++) {
        map[i] = packages[i];
      }
      await _riBox!.putAll(map);
      if (staleKeys.isNotEmpty) await _riBox!.deleteAll(staleKeys);
    } catch (_) {}
  }

  Future<void> refreshApps() {
    if (_refresh != null && _needsRefresh) return _refresh!;
    _needsRefresh = true;
    return _drain();
  }

  Future<void> _drain() => _refresh ??= _refreshUntilCurrent().whenComplete(() => _refresh = null);

  Future<void> _refreshUntilCurrent() async {
    await _cacheReady;
    while (mounted && (_needsRefresh || _changedPackages.isNotEmpty)) {
      String? package;
      if (_needsRefresh) {
        _needsRefresh = false;
        _changedPackages.clear();
      } else {
        package = _changedPackages.first;
        _changedPackages.remove(package);
      }
      await _refreshOnce(package);
    }
  }

  Future<void> _refreshOnce(String? packageName) async {
    final List<AppInfo> systemApps;
    try {
      systemApps = await AppFilterUtils.getFilteredAppsAlternative(packageName: packageName);
    } catch (error) {
      debugPrint('Package discovery failed: $error');
      return;
    }
    if (!mounted) return;
    final box = _box!;
    final oldKeys = <String, dynamic>{};
    final obsolete = <dynamic>[];
    for (final key in box.keys) {
      final package = box.get(key)!.packageName;
      if (packageName != null && package != packageName) continue;
      if (oldKeys.containsKey(package)) {
        obsolete.add(key);
      } else {
        oldKeys[package] = key;
      }
    }
    final hadCatalog = box.isNotEmpty;
    final writes = <dynamic, InstalledApp>{};
    final added = <String>[];
    for (final app in systemApps) {
      final key = oldKeys.remove(app.packageName);
      final old = key == null ? null : box.get(key);
      if (old?.appName == app.name) continue;
      writes[key ?? app.packageName] = InstalledApp(
        packageName: app.packageName, appName: app.name, customName: old?.customName,
      );
      if (old == null) added.add(app.packageName);
    }
    obsolete.addAll(oldKeys.values);
    final found = systemApps.map((app) => app.packageName).toSet();
    await _favorites.pruneMissing((pkg) => (packageName == null || packageName == pkg) && !found.contains(pkg));
    if (writes.isEmpty && obsolete.isEmpty) return;
    if (writes.isNotEmpty) await box.putAll(writes);
    if (obsolete.isNotEmpty) await box.deleteAll(obsolete);
    if (_riBox == null) await _openRecentApps();
    if (hadCatalog && _riBox != null) {
      final packages = box.values.map((app) => app.packageName).toSet();
      final recent = {...added, ..._riBox!.values.where(packages.contains)}.take(10).toList();
      if (!listEquals(recent, _riBox!.values.toList())) await _saveRecentlyInstalled(recent);
    }
    if (mounted) _publishApps();
  }

  _SearchEntry _entry(InstalledApp app) =>
      _searchEntries[app] ??= _SearchEntry(app);

  /// Filter apps in memory — instant, zero allocations for common cases.
  ///
  /// Returns ONLY apps whose name has a meaningful connection to the query
  /// (exact / starts-with / acronym / word-start). Loose substring matches
  /// are intentionally excluded to keep the list clean.
  ///
  /// Examples:
  ///   "insta" → Instagram (tier 1) only — Kotak, Threads are NOT shown
  ///   "wa"    → WhatsApp (tier 2 initials), Waze (tier 1) — NOT "Amazon"
  ///   "tube"  → YouTube (tier 3, word "tube") — NOT unrelated apps
  List<InstalledApp> filterApps(String query) {
    final normalized = ArabicTextUtils.normalizeForSearch(query);
    final tiers = List.generate(4, (_) => <InstalledApp>[]);
    for (final app in state) {
      if (isHidden(app.packageName)) continue;
      final score = normalized.isEmpty ? 0 : _entry(app).score(normalized);
      if (score >= 0) tiers[score].add(app);
    }
    return normalized.isEmpty ? tiers.first : tiers.expand((tier) => tier).toList();
  }

  /// Returns the best-scoring app for auto-launch purposes.
  ///
  /// Rules:
  ///   • Only considers tier 0 (exact) or tier 1 (starts-with) results.
  ///   • Auto-launches if exactly ONE app reaches tier 0 or 1.
  ///   • If multiple apps share the top tier, no auto-launch (ambiguous).
  InstalledApp? bestAutoLaunchMatch(String query) {
    final lq = ArabicTextUtils.normalizeForSearch(query);
    if (lq.length < 2) return null;

    InstalledApp? best;
    int bestTier = 99;
    int bestCount = 0; // how many apps share the best tier

    for (final app in state) {
      if (isHidden(app.packageName)) continue;
      final s = _entry(app).prefixScore(lq);
      if (s < 0 || s > 1) continue; // only tier 0 & 1 qualify
      if (s < bestTier) {
        bestTier = s;
        best = app;
        bestCount = 1;
      } else if (s == bestTier) {
        bestCount++;
      }
    }

    // Unambiguous single match at tier 0 or 1
    return (bestCount == 1) ? best : null;
  }

  /// Rename an app with a custom name
  Future<void> renameApp(String packageName, String newName) async {
    try {
      await _cacheReady;
      if (!mounted) return;
      
      // Find and update the app in Hive
      final key = _box!.keys.firstWhere(
        (k) => _box!.get(k)?.packageName == packageName,
        orElse: () => null,
      );
      
      if (key != null) {
        final app = _box!.get(key)!;
        final updatedApp = InstalledApp(packageName: app.packageName, appName: app.appName,
          lastUpdated: app.lastUpdated, customName: newName.isEmpty ? null : newName);
        await _box!.put(key, updatedApp);
        
        if (mounted) _publishApps();
      }
    } catch (e) {
      // Silently fail
    }
  }

  /// Remove an app from the installed apps list (for hide/uninstall)
  void removeApp(String packageName) {
    final updatedApps = state
        .where((app) => app.packageName != packageName)
        .toList();
    state = updatedApps;
  }

  /// Check if refresh is in progress
  bool get isRefreshing => _refresh != null;
}

class _SearchEntry {
  _SearchEntry(InstalledApp app)
    : names = {
        ArabicTextUtils.normalizeForSearch(app.displayName),
        ArabicTextUtils.normalizeForSearch(app.appName),
      };

  final Set<String> names;
  static final _whitespace = RegExp(r'\s+');
  static final _wordBoundary = RegExp(r'[\s\-_]+');
  late final initials = names.map((name) => name.trim().split(_whitespace)
      .where((word) => word.isNotEmpty).map((word) => word[0]).join()).toList();
  late final words = names.expand((name) => name.split(_wordBoundary)).toList();

  int prefixScore(String query) {
    if (names.contains(query)) return 0;
    return names.any((name) => name.startsWith(query)) ? 1 : -1;
  }

  int score(String query) {
    final prefix = prefixScore(query);
    if (prefix >= 0) return prefix;
    if (initials.any((text) => text.startsWith(query))) return 2;
    return words.any((word) => word.startsWith(query)) ? 3 : -1;
  }
}

final installedAppsProvider =
    StateNotifierProvider<InstalledAppsNotifier, List<InstalledApp>>(
      (ref) => InstalledAppsNotifier(ref.read(favoriteAppsProvider.notifier)),
    );

final visibleInstalledAppsProvider = Provider<List<InstalledApp>>((ref) {
  final apps = ref.watch(installedAppsProvider);
  final notifier = ref.read(installedAppsProvider.notifier);
  return apps.where((app) => !notifier.isHidden(app.packageName)).toList();
});

/// Provider that exposes hidden apps for the settings screen.
/// Re-reads whenever the installed apps list changes (which fires on hide/unhide).
final hiddenAppsProvider = Provider<List<InstalledApp>>((ref) {
  // Watch the main provider so this re-evaluates on state changes
  ref.watch(installedAppsProvider);
  return ref.read(installedAppsProvider.notifier).hiddenApps;
});

/// Provider that exposes the count of hidden apps.
final hiddenAppsCountProvider = Provider<int>((ref) {
  ref.watch(installedAppsProvider);
  return ref.read(installedAppsProvider.notifier).hiddenPackages.length;
});
