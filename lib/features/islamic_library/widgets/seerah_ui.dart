import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../library_localizations.dart';
import '../providers/reader_settings_provider.dart';

/// The Seerah's editorial type system. Source prose keeps its own direction;
/// translated controls use the app's Arabic typography when appropriate.
abstract final class SeerahType {
  static TextStyle display(
    BuildContext context,
    ReaderPalette palette, {
    double size = 40,
  }) => libraryUiStyle(
    context,
    TextStyle(
      fontFamily: 'SeerahDisplay',
      fontSize: size,
      fontWeight: FontWeight.w500,
      height: 1.05,
      letterSpacing: -1.2,
      color: palette.text,
    ),
  );

  static TextStyle title(
    BuildContext context,
    ReaderPalette palette, {
    double size = 24,
  }) => libraryUiStyle(
    context,
    TextStyle(
      fontFamily: 'SeerahProse',
      fontFamilyFallback: const ['IBMPlexSansArabic'],
      fontSize: size,
      height: 1.3,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.35,
      color: palette.text,
    ),
  );

  static TextStyle label(
    BuildContext context,
    ReaderPalette palette, {
    double size = 13,
    Color? color,
    FontWeight weight = FontWeight.w500,
  }) => libraryUiStyle(
    context,
    TextStyle(
      fontFamily: 'SeerahUI',
      fontSize: size,
      height: 1.45,
      fontWeight: weight,
      color: color ?? palette.textMuted,
    ),
  );

  static TextStyle body(
    ReaderPalette palette, {
    double size = 19,
    double height = 1.75,
  }) => TextStyle(
    fontFamily: 'SeerahProse',
    fontFamilyFallback: const ['IBMPlexSansArabic'],
    fontSize: size,
    height: height,
    fontWeight: FontWeight.w400,
    color: palette.text,
  );
}

class SeerahIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final ReaderPalette palette;

  const SeerahIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.palette,
  });

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    icon: Icon(icon, size: 22),
    color: palette.text,
    disabledColor: palette.textMuted,
    constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
    splashRadius: 24,
  );
}

SystemUiOverlayStyle seerahSystemUi(ReaderPalette palette) =>
    (palette.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
        .copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: palette.bg,
          systemNavigationBarIconBrightness: palette.isDark
              ? Brightness.light
              : Brightness.dark,
        );

ButtonStyle seerahPrimaryStyle(ReaderPalette palette) => FilledButton.styleFrom(
  backgroundColor: palette.accent,
  foregroundColor: palette.bg,
  minimumSize: const Size(48, 56),
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  elevation: 0,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
);
