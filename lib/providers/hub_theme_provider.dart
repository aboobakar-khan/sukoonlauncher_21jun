import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme_provider.dart';

/// Legacy hub controls delegate to the app's single appearance preference.
final hubThemeLightModeProvider = StateNotifierProvider<HubThemeNotifier, bool>(
  (ref) {
    return HubThemeNotifier(
      ref.read(appearanceProvider.notifier),
      ref.watch(appearanceProvider) == AppAppearance.light,
    );
  },
);

class HubThemeNotifier extends StateNotifier<bool> {
  final AppearanceNotifier _appearance;
  HubThemeNotifier(this._appearance, bool light) : super(light);

  void toggle() => set(!state);
  void set(bool value) {
    _appearance.setAppearance(value ? AppAppearance.light : AppAppearance.dark);
  }
}
