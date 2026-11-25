import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/providers/locale_provider.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.sukoon.launcher/locale');
  final messenger = binding.defaultBinaryMessenger;
  late Directory directory;
  var nativeMode = 'system';
  var systemTag = 'en-US';
  Future<void> Function(String mode)? beforeNativeWrite;
  final nativeWrites = <String>[];

  Future<void> settle() async {
    for (var i = 0; i < 4; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-locale-');
    Hive.init(directory.path);
    await Hive.openBox('settings');
    SharedPreferences.setMockInitialValues({});
    nativeMode = 'system';
    systemTag = 'en-US';
    beforeNativeWrite = null;
    nativeWrites.clear();
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'setAppLocale') {
        final mode = (call.arguments as Map)['mode'] as String;
        await beforeNativeWrite?.call(mode);
        nativeMode = mode;
        nativeWrites.add(mode);
      }
      return {'mode': nativeMode, 'systemLanguageTag': systemTag};
    });
  });

  tearDown(() async {
    messenger.setMockMethodCallHandler(channel, null);
    binding.platformDispatcher.clearLocaleTestValue();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('resolves regions and unsupported system languages safely', () {
    expect(
      resolveSupportedLocale(const Locale('ar', 'EG')),
      const Locale('ar'),
    );
    expect(
      resolveSupportedLocale(const Locale('en', 'GB')),
      const Locale('en'),
    );
    expect(resolveSupportedLocale(const Locale('fr')), const Locale('en'));
    expect(resolveSupportedLocale(null), const Locale('en'));
    expect(AppLocaleMode.fromStorage('invalid'), AppLocaleMode.system);
  });

  test(
    'startup restores Android per-app language changed outside Flutter',
    () async {
      nativeMode = 'ar';
      await synchronizeStartupLocale();
      expect(Hive.box('settings').get('app_locale_mode'), 'ar');
      final notifier = LocaleNotifier();
      addTearDown(notifier.dispose);
      expect(notifier.state.effectiveLocale, const Locale('ar'));
      await settle();
      expect(notifier.state.textDirection, TextDirection.rtl);
    },
  );

  test(
    'switches immediately and persists mode without changing other settings',
    () async {
      final box = Hive.box('settings');
      await box.put('unrelated_setting', 'preserve');
      final notifier = LocaleNotifier();
      addTearDown(notifier.dispose);
      await settle();
      final switching = notifier.setLocaleMode(AppLocaleMode.arabic);
      expect(notifier.state.effectiveLocale, const Locale('ar'));
      await switching;
      expect(box.get('app_locale_mode'), 'ar');
      expect(box.get('unrelated_setting'), 'preserve');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('app_locale_mode'), 'ar');
      expect(prefs.getString('app_resolved_locale'), 'ar');
      expect(nativeWrites, ['ar']);
      expect(HijriCalendar.language, 'ar');
    },
  );

  test(
    'system default uses device locale instead of stale app locale',
    () async {
      nativeMode = 'ar';
      binding.platformDispatcher.localeTestValue = const Locale('ar');
      final notifier = LocaleNotifier();
      addTearDown(notifier.dispose);
      await settle();
      await notifier.setLocaleMode(AppLocaleMode.system);
      expect(nativeMode, 'system');
      expect(notifier.state.effectiveLocale, const Locale('en'));
      systemTag = 'ar-SA';
      notifier.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await settle();
      expect(notifier.state.effectiveLocale, const Locale('ar'));
      systemTag = 'fr-FR';
      notifier.didChangeLocales([const Locale('fr')]);
      await settle();
      expect(notifier.state.effectiveLocale, const Locale('en'));
    },
  );

  test(
    'rapid selections serialize native writes and retain final choice',
    () async {
      final notifier = LocaleNotifier();
      addTearDown(notifier.dispose);
      await settle();
      final gate = Completer<void>();
      beforeNativeWrite = (mode) async {
        if (mode == 'ar') await gate.future;
      };
      final arabic = notifier.setLocaleMode(AppLocaleMode.arabic);
      final english = notifier.setLocaleMode(AppLocaleMode.english);
      expect(notifier.state.effectiveLocale, const Locale('en'));
      await settle();
      expect(nativeWrites, isEmpty);
      gate.complete();
      await Future.wait([arabic, english]);
      expect(nativeWrites, ['ar', 'en']);
      expect(nativeMode, 'en');
      expect(HijriCalendar.language, 'en');
      expect(Hive.box('settings').get('app_locale_mode'), 'en');
      expect(notifier.state.effectiveLocale, const Locale('en'));
    },
  );

  test('resuming observes externally cleared per-app language', () async {
    nativeMode = 'ar';
    final notifier = LocaleNotifier();
    addTearDown(notifier.dispose);
    await settle();
    expect(notifier.state.mode, AppLocaleMode.arabic);
    nativeMode = 'system';
    notifier.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await settle();
    expect(notifier.state.mode, AppLocaleMode.system);
    expect(notifier.state.effectiveLocale, const Locale('en'));
    expect(Hive.box('settings').get('app_locale_mode'), 'system');
  });

  test('background system mode ignores stale resolved preference', () async {
    SharedPreferences.setMockInitialValues({
      'app_locale_mode': 'system',
      'app_resolved_locale': 'ar',
    });
    binding.platformDispatcher.localeTestValue = const Locale('en');
    final strings = await loadSavedLocalizations();
    expect(strings.localeName, 'en');
  });

  for (final selection in [
    (saved: 'en', native: 'in-ID', system: 'ar-SA', expected: 'id'),
    (saved: 'id', native: 'en', system: 'ar-SA', expected: 'en'),
    (saved: 'id', native: 'system', system: 'ar-SA', expected: 'ar'),
  ]) {
    test('background reload observes Android selection ${selection.native} '
        'instead of saved ${selection.saved}', () async {
      SharedPreferences.setMockInitialValues({
        'app_locale_mode': selection.saved,
        'app_resolved_locale': selection.saved,
      });
      nativeMode = selection.native;
      systemTag = selection.system;

      expect((await loadSavedLocalizations()).localeName, selection.expected);
    });
  }

  test(
    'background reload retains saved language without native channel',
    () async {
      SharedPreferences.setMockInitialValues({'app_locale_mode': 'id'});
      messenger.setMockMethodCallHandler(channel, null);
      binding.platformDispatcher.localeTestValue = const Locale('en');

      expect((await loadSavedLocalizations()).localeName, 'id');
    },
  );

  test(
    'Indonesian choice survives a new notifier and background reload',
    () async {
      final notifier = LocaleNotifier();
      await settle();
      await notifier.setLocaleMode(AppLocaleMode.indonesian);
      expect(notifier.state.effectiveLocale, const Locale('id'));
      expect(notifier.state.textDirection, TextDirection.ltr);
      expect(Hive.box('settings').get('app_locale_mode'), 'id');
      expect((await loadSavedLocalizations()).localeName, 'id');
      expect(HijriCalendar.language, 'en');
      notifier.dispose();
      final restored = LocaleNotifier();
      addTearDown(restored.dispose);
      expect(restored.state.mode, AppLocaleMode.indonesian);
      await settle();
      expect(restored.state.effectiveLocale, const Locale('id'));
    },
  );

  test('legacy native Indonesian selection is persisted canonically', () async {
    nativeMode = 'in-ID';
    systemTag = 'ar-SA';
    await synchronizeStartupLocale();
    expect(Hive.box('settings').get('app_locale_mode'), 'id');
    final notifier = LocaleNotifier();
    addTearDown(notifier.dispose);
    await settle();
    expect(notifier.state.mode, AppLocaleMode.indonesian);
    expect(notifier.state.effectiveLocale, const Locale('id'));
    await notifier.setLocaleMode(AppLocaleMode.system);
    expect(notifier.state.effectiveLocale, const Locale('ar'));
    systemTag = 'in-ID';
    notifier.didChangeLocales([const Locale('id', 'ID')]);
    await settle();
    expect(notifier.state.effectiveLocale, const Locale('id'));
    expect((await loadSavedLocalizations()).localeName, 'id');
  });

  test(
    'Arabic to Indonesian to English persists only the final mode',
    () async {
      final notifier = LocaleNotifier();
      addTearDown(notifier.dispose);
      await settle();
      await notifier.setLocaleMode(AppLocaleMode.arabic);
      final id = notifier.setLocaleMode(AppLocaleMode.indonesian);
      expect(notifier.state.textDirection, TextDirection.ltr);
      final en = notifier.setLocaleMode(AppLocaleMode.english);
      await Future.wait([id, en]);
      expect(nativeWrites, ['ar', 'id', 'en']);
      expect(notifier.state.effectiveLocale, const Locale('en'));
      expect(Hive.box('settings').get('app_locale_mode'), 'en');
    },
  );
}
