import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_localizations.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_id.dart';
import 'locale_support.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';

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
    var mode = canonicalLanguageCode(
      prefs.getString('app_locale_mode') ?? 'system',
    );
    var systemTag = PlatformDispatcher.instance.locale.toLanguageTag();
    try {
      final native = await const MethodChannel(
        'com.sukoon.launcher/locale',
      ).invokeMapMethod<String, dynamic>('getLocaleState');
      // Android Settings can change the per-app language while Flutter is not
      // running. Its current selection takes precedence over cached preferences
      // for background notifications as well as the mounted app tree.
      final nativeMode = native?['mode'];
      if (nativeMode is String) mode = canonicalLanguageCode(nativeMode);
      final tag = native?['systemLanguageTag'];
      if (tag is String && tag.isNotEmpty) systemTag = tag;
    } catch (_) {
      // Other platforms and headless engines may not register this channel.
    }
    if (mode == 'id') {
      await initializeDateFormatting('id');
      return AppLocalizationsId();
    }
    if (mode == 'ar') return AppLocalizationsAr();
    if (mode == 'en') return _fallbackEn;
    final sysCode = canonicalLanguageCode(systemTag);
    if (sysCode == 'id') {
      await initializeDateFormatting('id');
      return AppLocalizationsId();
    }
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
