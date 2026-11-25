import 'package:flutter/material.dart';
import '../../../screens/theme_color_picker_screen.dart';

/// Every appearance entry point edits the same two global modes.
class AppThemeScreen extends StatelessWidget {
  const AppThemeScreen({super.key});

  @override
  Widget build(BuildContext context) => const ThemeColorPickerScreen();
}
