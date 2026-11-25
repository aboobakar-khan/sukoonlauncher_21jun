import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme_provider.dart';

/// Theme mode for Islamic content screens (Quran, Hadith, Dua)
enum IslamicThemeMode { light, dark }

extension IslamicThemeModeExtension on IslamicThemeMode {
  String get label => this == IslamicThemeMode.light ? 'Light' : 'Dark';
  IconData get icon => this == IslamicThemeMode.light
      ? Icons.light_mode_rounded
      : Icons.dark_mode_rounded;
}

/// Colors for Islamic content screens
class IslamicThemeColors {
  final Color background;
  final Color surface;
  final Color text;
  final Color textSecondary;
  final Color textTertiary;
  final Color border;
  final Color accent; // gold
  final Color green; // islamic green
  final Color greenLight; // lighter green variant
  final Color arabicText;
  final Brightness statusBarBrightness;

  const IslamicThemeColors({
    required this.background,
    required this.surface,
    required this.text,
    required this.textSecondary,
    required this.textTertiary,
    required this.border,
    required this.accent,
    required this.green,
    required this.greenLight,
    required this.arabicText,
    required this.statusBarBrightness,
  });

  static final light = IslamicThemeColors.fromPalette(SukoonPalette.light);
  static final dark = IslamicThemeColors.fromPalette(SukoonPalette.dark);

  factory IslamicThemeColors.fromPalette(SukoonPalette p) => IslamicThemeColors(
    background: p.background,
    surface: p.surface,
    text: p.textPrimary,
    textSecondary: p.textSecondary,
    textTertiary: p.textMuted,
    border: p.border,
    accent: p.accent,
    green: p.accent,
    greenLight: p.success,
    arabicText: p.textPrimary,
    statusBarBrightness: p.isLight ? Brightness.dark : Brightness.light,
  );

  static IslamicThemeColors fromMode(IslamicThemeMode mode) {
    return mode == IslamicThemeMode.light ? light : dark;
  }
}

final islamicThemeProvider =
    StateNotifierProvider<IslamicThemeNotifier, IslamicThemeMode>((ref) {
      return IslamicThemeNotifier(
        ref.read(appearanceProvider.notifier),
        ref.watch(appearanceProvider),
      );
    });

final islamicThemeColorsProvider = Provider<IslamicThemeColors>(
  (ref) => IslamicThemeColors.fromMode(ref.watch(islamicThemeProvider)),
);

class IslamicThemeNotifier extends StateNotifier<IslamicThemeMode> {
  final AppearanceNotifier _appearance;
  IslamicThemeNotifier(this._appearance, AppAppearance appearance)
    : super(
        appearance == AppAppearance.light
            ? IslamicThemeMode.light
            : IslamicThemeMode.dark,
      );

  Future<void> toggle() => _appearance.setAppearance(
    state == IslamicThemeMode.light ? AppAppearance.dark : AppAppearance.light,
  );

  Future<void> setMode(IslamicThemeMode mode) => _appearance.setAppearance(
    mode == IslamicThemeMode.light ? AppAppearance.light : AppAppearance.dark,
  );
}
