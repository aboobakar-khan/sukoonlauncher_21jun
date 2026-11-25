import 'package:flutter/material.dart';

/// Shared surfaces and foregrounds for every Sukoon route.
/// A ThemeExtension lets colors interpolate with MaterialApp's AnimatedTheme.
@immutable
class SukoonPalette extends ThemeExtension<SukoonPalette> {
  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color accent;
  final Color accentSoft;
  final Color onAccent;
  final Color success;
  final Color danger;
  final bool isLight;

  const SukoonPalette({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.accent,
    required this.accentSoft,
    required this.onAccent,
    required this.success,
    required this.danger,
    required this.isLight,
  });

  static const light = SukoonPalette(
    background: Color(0xFFF8F6EF),
    surface: Color(0xFFF0F1E9),
    surfaceRaised: Color(0xFFFFFEF9),
    textPrimary: Color(0xFF232E27),
    textSecondary: Color(0xFF505E53),
    textMuted: Color(0xFF637064),
    border: Color(0xFFD8DED3),
    accent: Color(0xFF315742),
    accentSoft: Color(0xFFE2EBDD),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF2F6D43),
    danger: Color(0xFFA43932),
    isLight: true,
  );

  static const dark = SukoonPalette(
    background: Color(0xFF000000),
    surface: Color(0xFF111512),
    surfaceRaised: Color(0xFF1B211D),
    textPrimary: Color(0xFFF2F2ED),
    textSecondary: Color(0xFFBCC4BB),
    textMuted: Color(0xFF919F92),
    border: Color(0xFF303A32),
    accent: Color(0xFFA8C2AE),
    accentSoft: Color(0xFF1D3023),
    onAccent: Color(0xFF122218),
    success: Color(0xFF91C69B),
    danger: Color(0xFFF2A49A),
    isLight: false,
  );

  @override
  SukoonPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceRaised,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? accent,
    Color? accentSoft,
    Color? onAccent,
    Color? success,
    Color? danger,
    bool? isLight,
  }) => SukoonPalette(
    background: background ?? this.background,
    surface: surface ?? this.surface,
    surfaceRaised: surfaceRaised ?? this.surfaceRaised,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    textMuted: textMuted ?? this.textMuted,
    border: border ?? this.border,
    accent: accent ?? this.accent,
    accentSoft: accentSoft ?? this.accentSoft,
    onAccent: onAccent ?? this.onAccent,
    success: success ?? this.success,
    danger: danger ?? this.danger,
    isLight: isLight ?? this.isLight,
  );

  @override
  SukoonPalette lerp(covariant SukoonPalette? other, double t) {
    if (other == null) return this;
    return SukoonPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      success: Color.lerp(success, other.success, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      isLight: t < 0.5 ? isLight : other.isLight,
    );
  }
}

extension SukoonPaletteContext on BuildContext {
  SukoonPalette get sukoonColors {
    final theme = Theme.of(this);
    return theme.extension<SukoonPalette>() ??
        (theme.brightness == Brightness.light
            ? SukoonPalette.light
            : SukoonPalette.dark);
  }
}
