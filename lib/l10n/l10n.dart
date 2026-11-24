import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_localizations.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

export 'app_localizations.dart';
export 'l10n_labels.dart';

final AppLocalizations _fallbackEn = AppLocalizationsEn();

/// Loads [AppLocalizations] from persisted user preferences for background
/// isolates and non-BuildContext notification/alarm services.
Future<AppLocalizations> loadSavedLocalizations() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    // Background isolates may hold an older SharedPreferences cache.
    await prefs.reload();
    final mode = prefs.getString('app_locale_mode');
    if (mode == 'ar') return AppLocalizationsAr();
    if (mode == 'en') return _fallbackEn;
    final sysCode = PlatformDispatcher.instance.locale.languageCode
        .toLowerCase();
    if (sysCode == 'ar') return AppLocalizationsAr();
  } catch (_) {}
  return _fallbackEn;
}

/// Concise accessor for [AppLocalizations] across all widgets and screens.
/// Falls back cleanly to English if called outside a localized [MaterialApp]
/// (e.g. isolated widget tests or raw overlays).
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? _fallbackEn;
}
