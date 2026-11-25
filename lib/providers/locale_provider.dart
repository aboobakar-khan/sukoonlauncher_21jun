import 'dart:async';
import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart' show Intl;
import 'package:hijri/hijri_calendar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/locale_support.dart';

/// Supported user-facing locale modes.
/// - [system]: follows device OS language (falls back to English when unsupported)
/// - [english]: explicit English (`en`)
/// - [arabic]: explicit Arabic (`ar`)
enum AppLocaleMode {
  system,
  english,
  arabic,
  indonesian;

  String get storageValue {
    switch (this) {
      case AppLocaleMode.system:
        return 'system';
      case AppLocaleMode.english:
        return 'en';
      case AppLocaleMode.arabic:
        return 'ar';
      case AppLocaleMode.indonesian:
        return 'id';
    }
  }

  static AppLocaleMode fromStorage(Object? raw) {
    switch (raw is String ? canonicalLanguageCode(raw) : raw) {
      case 'en':
        return AppLocaleMode.english;
      case 'ar':
        return AppLocaleMode.arabic;
      case 'id':
        return AppLocaleMode.indonesian;
      case 'system':
      default:
        return AppLocaleMode.system;
    }
  }
}

/// Supported app locales in Sukoon Launcher.
const List<Locale> kSupportedAppLocales = [
  Locale('en'),
  Locale('ar'),
  Locale('id'),
];

/// Resolves an arbitrary platform [Locale] to a supported locale, falling back
/// to English (`en`) for unsupported languages.
Locale resolveSupportedLocale(Locale? deviceLocale) {
  if (deviceLocale == null) return const Locale('en');
  for (final supported in kSupportedAppLocales) {
    if (supported.languageCode ==
        canonicalLanguageCode(deviceLocale.languageCode)) {
      return supported;
    }
  }
  return const Locale('en');
}

class AppLocaleState {
  final AppLocaleMode mode;
  final Locale platformLocale;

  const AppLocaleState({required this.mode, required this.platformLocale});

  /// The effective [Locale] currently active in the Flutter tree.
  Locale get effectiveLocale {
    switch (mode) {
      case AppLocaleMode.english:
        return const Locale('en');
      case AppLocaleMode.arabic:
        return const Locale('ar');
      case AppLocaleMode.indonesian:
        return const Locale('id');
      case AppLocaleMode.system:
        return resolveSupportedLocale(platformLocale);
    }
  }

  bool get isArabic => effectiveLocale.languageCode == 'ar';
  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  AppLocaleState copyWith({AppLocaleMode? mode, Locale? platformLocale}) {
    return AppLocaleState(
      mode: mode ?? this.mode,
      platformLocale: platformLocale ?? this.platformLocale,
    );
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, AppLocaleState>((
  ref,
) {
  return LocaleNotifier();
});

/// Synchronize the OS per-app selection before the first Flutter frame. On
/// older Android versions the native side reads the existing saved preference.
Future<void> synchronizeStartupLocale() async {
  try {
    final native = await LocaleNotifier._localeChannel
        .invokeMapMethod<String, dynamic>('getLocaleState');
    final raw = native?['mode'];
    if (raw is String && Hive.isBoxOpen(LocaleNotifier._boxName)) {
      await Hive.box(LocaleNotifier._boxName).put(
        LocaleNotifier._hiveKey,
        AppLocaleMode.fromStorage(raw).storageValue,
      );
    }
  } catch (_) {
    // Other platforms and test hosts retain their existing Hive preference.
  }
}

class LocaleNotifier extends StateNotifier<AppLocaleState>
    with WidgetsBindingObserver {
  static const _boxName = 'settings';
  static const _hiveKey = 'app_locale_mode';
  static const _prefsKey = 'app_locale_mode';
  static const _prefsResolvedKey = 'app_resolved_locale';
  static const _localeChannel = MethodChannel('com.sukoon.launcher/locale');

  Future<void> _writeQueue = Future<void>.value();
  int _revision = 0;
  int _pendingWrites = 0;
  bool _disposed = false;

  LocaleNotifier()
    : super(
        AppLocaleState(
          mode: _readInitialMode(),
          platformLocale: PlatformDispatcher.instance.locale,
        ),
      ) {
    WidgetsBinding.instance.addObserver(this);
    _applyFormattingLocale();
    unawaited(syncFromPlatformIfNeeded());
  }

  static AppLocaleMode _readInitialMode() {
    try {
      if (Hive.isBoxOpen(_boxName)) {
        return AppLocaleMode.fromStorage(Hive.box(_boxName).get(_hiveKey));
      }
    } catch (_) {}
    return AppLocaleMode.system;
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    // Android's app locale is not necessarily the device locale. The native
    // bridge reads LocaleManager.systemLocales so “System default” cannot get
    // stuck in the previously selected app language.
    unawaited(syncFromPlatformIfNeeded());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (lifecycleState == AppLifecycleState.resumed) {
      unawaited(syncFromPlatformIfNeeded());
    }
  }

  /// Rebuild the localized tree immediately, then serialize persistence and
  /// native updates so rapid taps cannot leave an older language on disk.
  Future<void> setLocaleMode(AppLocaleMode mode) {
    if (state.mode == mode || _disposed) return Future<void>.value();
    final revision = ++_revision;
    state = state.copyWith(mode: mode);
    _applyFormattingLocale();
    final next = state;
    _pendingWrites++;
    final operation = _writeQueue.then((_) async {
      await _persist(next);
      try {
        final native = await _localeChannel.invokeMapMethod<String, dynamic>(
          'setAppLocale',
          {'mode': mode.storageValue},
        );
        if (!_disposed && revision == _revision) {
          final systemTag = native?['systemLanguageTag'];
          if (systemTag is String && systemTag.isNotEmpty) {
            state = state.copyWith(platformLocale: _localeFromTag(systemTag));
            await _persist(state);
          }
        }
      } catch (_) {
        // Flutter localization also works on platforms without this channel.
      } finally {
        _pendingWrites--;
        if (!_disposed) {
          _applyFormattingLocale();
        }
      }
    });
    // Keep the queue usable after storage/plugin failures.
    _writeQueue = operation.catchError((Object _) {});
    return operation;
  }

  /// Observe changes made in Android Settings, including returning to system.
  Future<void> syncFromPlatformIfNeeded() async {
    if (_disposed || _pendingWrites > 0) return;
    final revision = _revision;
    Map<String, dynamic>? native;
    try {
      native = await _localeChannel.invokeMapMethod<String, dynamic>(
        'getLocaleState',
      );
    } catch (_) {}
    if (_disposed || revision != _revision || _pendingWrites > 0) return;
    final systemTag = native?['systemLanguageTag'];
    final platform = systemTag is String && systemTag.isNotEmpty
        ? _localeFromTag(systemTag)
        : PlatformDispatcher.instance.locale;
    final rawMode = native?['mode'];
    state = state.copyWith(
      mode: rawMode is String ? AppLocaleMode.fromStorage(rawMode) : state.mode,
      platformLocale: platform,
    );
    _applyFormattingLocale();
    await _persist(state);
  }

  void _applyFormattingLocale() {
    final language = state.effectiveLocale.languageCode;
    Intl.defaultLocale = language;
    // The hijri package only has English and Arabic symbol tables.
    // Indonesian month labels are rendered separately without changing dates.
    HijriCalendar.setLocal(language == 'ar' ? 'ar' : 'en');
  }

  static Locale _localeFromTag(String tag) {
    // Supported UI locales are language-based; region is unnecessary here.
    return Locale(canonicalLanguageCode(tag));
  }

  Future<void> _persist(AppLocaleState current) async {
    try {
      if (Hive.isBoxOpen(_boxName)) {
        await Hive.box(_boxName).put(_hiveKey, current.mode.storageValue);
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, current.mode.storageValue);
      await prefs.setString(
        _prefsResolvedKey,
        current.effectiveLocale.languageCode,
      );
    } catch (_) {
      // A preference write failure must not break the active launcher tree.
    }
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
