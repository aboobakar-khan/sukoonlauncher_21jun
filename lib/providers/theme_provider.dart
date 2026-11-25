import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

export '../theme/app_palette.dart';

enum AppAppearance { dark, light }

final appearanceProvider =
    StateNotifierProvider<AppearanceNotifier, AppAppearance>(
      (ref) => AppearanceNotifier(),
    );

class AppearanceNotifier extends StateNotifier<AppAppearance> {
  static const storageKey = 'appAppearance';

  AppearanceNotifier() : super(_initialAppearance());

  static AppAppearance _decode(Object? value) =>
      value == 'light' ? AppAppearance.light : AppAppearance.dark;

  static AppAppearance _initialAppearance() {
    // main() opens settings before runApp, so the first frame uses the saved
    // mode. Isolated routes can also render without an initialized local store.
    return Hive.isBoxOpen('settings')
        ? _decode(Hive.box<dynamic>('settings').get(storageKey))
        : AppAppearance.dark;
  }

  Future<void> setAppearance(AppAppearance appearance) async {
    if (!mounted) return;
    // Publish in the tap's frame; persistence does not delay the transition.
    state = appearance;
    if (Hive.isBoxOpen('settings')) {
      await Hive.box<dynamic>('settings').put(storageKey, appearance.name);
    }
  }
}

/// Compatibility for screens that used the former accent-color setting.
/// Global appearance is the only persisted theme preference.
class AppThemeColor {
  final String name;
  final Color color;
  final Color accentColor;
  final bool isLight;
  const AppThemeColor({
    required this.name,
    required this.color,
    required this.accentColor,
    this.isLight = false,
  });
}

class ThemeColors {
  static const dark = AppThemeColor(
    name: 'Dark',
    color: Color(0xFFF2F2ED),
    accentColor: Color(0xFFA8C2AE),
  );
  static const light = AppThemeColor(
    name: 'Light',
    color: Color(0xFF315742),
    accentColor: Color(0xFF315742),
    isLight: true,
  );
  static const white = dark;
  static const sukoon = dark;
  static List<AppThemeColor> get all => [light, dark];
}

final themeColorProvider =
    StateNotifierProvider<ThemeColorNotifier, AppThemeColor>((ref) {
      final appearance = ref.watch(appearanceProvider);
      return ThemeColorNotifier(
        ref.read(appearanceProvider.notifier),
        appearance,
      );
    });

class ThemeColorNotifier extends StateNotifier<AppThemeColor> {
  final AppearanceNotifier _appearance;
  ThemeColorNotifier(this._appearance, AppAppearance appearance)
    : super(
        appearance == AppAppearance.light
            ? ThemeColors.light
            : ThemeColors.dark,
      );

  Future<void> setThemeColor(AppThemeColor theme) => _appearance.setAppearance(
    theme.isLight ? AppAppearance.light : AppAppearance.dark,
  );
}

/// Existing feature accents retained for data visualizations.
class SukoonColors {
  static const Color sandGold = Color(0xFFC2A366);
  static const Color desertWarm = Color(0xFFD4A96A);
  static const Color warmBrown = Color(0xFFA67B5B);
  static const Color sandBeige = Color(0xFFE8D5B7);
  static const Color duneAmber = Color(0xFFDAB87A);
  static const Color oasisGreen = Color(0xFF7BAE6E);
  static const Color desertSunset = Color(0xFFE8915A);
  static const Color nightSky = Color(0xFF1A1A2E);
  static const Color starlight = Color(0xFFE6D5A8);
  static const Color softCream = Color(0xFFF5ECD7);
}
