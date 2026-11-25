// Actual Flutter widget captures, not Android/device screenshots.
// Run with --dart-define=UPDATE_INDONESIAN_CAPTURES=true to write review images.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
// Test-only font fixture; production font configuration is not changed.
// ignore: implementation_imports
import 'package:google_fonts/src/google_fonts_base.dart' as google_fonts_base;
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/hadith_dua/screens/dua_category_screen.dart';
import 'package:sukoon_launcher/features/quran/models/surah.dart';
import 'package:sukoon_launcher/features/quran/providers/quran_provider.dart';
import 'package:sukoon_launcher/features/quran/screens/surah_list_screen.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/models/productivity_models.dart';
import 'package:sukoon_launcher/providers/locale_provider.dart';
import 'package:sukoon_launcher/providers/productivity_provider.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';
import 'package:sukoon_launcher/screens/app_list_screen.dart';
import 'package:sukoon_launcher/screens/app_permissions_screen.dart';
import 'package:sukoon_launcher/screens/donation_screen.dart';
import 'package:sukoon_launcher/screens/home_clock_screen.dart';
import 'package:sukoon_launcher/screens/notification_feed_screen.dart';
import 'package:sukoon_launcher/screens/onboarding_screen.dart';
import 'package:sukoon_launcher/screens/pomodoro_screen.dart';
import 'package:sukoon_launcher/screens/privacy_policy_screen.dart';
import 'package:sukoon_launcher/screens/settings_screen.dart';

const _writeCaptures = bool.fromEnvironment('UPDATE_INDONESIAN_CAPTURES');
const _captureRoot = String.fromEnvironment(
  'INDONESIAN_CAPTURE_ROOT',
  defaultValue: 'docs/localization/screenshots',
);
const _fontFamily = 'IBMPlexSansArabic';
const _fontAliases = ['Inter', 'NotoSerif', 'Montserrat'];
const _apps = [
  {'package': 'com.google.android.calendar', 'name': 'Kalender'},
  {'package': 'com.android.camera', 'name': 'Kamera'},
  {'package': 'com.example.notes', 'name': 'Catatan harian'},
  {'package': 'com.google.android.apps.messaging', 'name': 'Pesan'},
  {'package': 'com.google.android.dialer', 'name': 'Telepon'},
];

ThemeData _captureTheme(SukoonPalette palette) => ThemeData(
  brightness: palette.isLight ? Brightness.light : Brightness.dark,
  fontFamily: _fontFamily,
  scaffoldBackgroundColor: palette.background,
  canvasColor: palette.background,
  extensions: [palette],
  colorScheme:
      ColorScheme.fromSeed(
        seedColor: const Color(0xFF315742),
        brightness: palette.isLight ? Brightness.light : Brightness.dark,
      ).copyWith(
        primary: palette.accent,
        onPrimary: palette.onAccent,
        secondary: palette.accent,
        onSecondary: palette.onAccent,
        surface: palette.surface,
        onSurface: palette.textPrimary,
        onSurfaceVariant: palette.textSecondary,
        outline: palette.border,
        error: palette.danger,
      ),
  iconTheme: IconThemeData(color: palette.textPrimary),
  appBarTheme: AppBarTheme(
    backgroundColor: palette.background,
    foregroundColor: palette.textPrimary,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: palette.surfaceRaised,
    surfaceTintColor: Colors.transparent,
  ),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: palette.surfaceRaised,
    modalBackgroundColor: palette.surfaceRaised,
    surfaceTintColor: Colors.transparent,
  ),
);

class _CaptureCase {
  const _CaptureCase(
    this.name,
    this.screen, {
    this.width = 390,
    this.scale = 1,
    this.light = false,
    this.languageDialog = false,
    this.onboardingPages = false,
  });
  final String name;
  final Widget Function() screen;
  final double width;
  final double scale;
  final bool light;
  final bool languageDialog;
  final bool onboardingPages;
}

/// Google Fonts uses explicit families in the Quran list and saved app font.
/// For reproducible offline layout checks, map those test-only requests to the bundled IBM font.
/// This checks real text metrics rather than the test framework's Ahem squares.
/// It does not claim fidelity to downloadable Inter/Noto fonts on a device.
class _CaptureFontManifest implements AssetManifest {
  _CaptureFontManifest(this.original);
  final AssetManifest original;
  @override
  List<String> listAssets() => [
    ...original.listAssets(),
    for (final family in _fontAliases)
      for (final variant in [
        'Thin',
        'ThinItalic',
        'ExtraLight',
        'ExtraLightItalic',
        'Light',
        'LightItalic',
        'Regular',
        'Italic',
        'Medium',
        'MediumItalic',
        'SemiBold',
        'SemiBoldItalic',
        'Bold',
        'BoldItalic',
        'ExtraBold',
        'ExtraBoldItalic',
        'Black',
        'BlackItalic',
      ])
        '__capture_fonts/$family-$variant.ttf',
  ];
  @override
  List<AssetMetadata>? getAssetVariants(String key) =>
      original.getAssetVariants(key);
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  late Directory directory;
  late List<Surah> catalog;
  late ByteData regularFont;
  late AssetManifest originalManifest;
  var storageClosed = false;

  setUpAll(() async {
    originalManifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    regularFont = await rootBundle.load(
      'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    );
    for (final family in [_fontFamily, 'Roboto']) {
      final loader = FontLoader(family);
      for (final variant in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
        loader.addFont(
          rootBundle.load('assets/fonts/IBMPlexSansArabic-$variant.ttf'),
        );
      }
      await loader.load();
    }
    final icons = FontLoader('MaterialIcons');
    icons.addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await icons.load();
    final raw =
        jsonDecode(await rootBundle.loadString('assets/quran/surah_index.json'))
            as List;
    catalog = raw
        .map((row) => Surah.fromJson(Map<String, dynamic>.from(row as Map)))
        .toList();
    if (!Hive.isAdapterRegistered(8)) {
      Hive.registerAdapter(FavoriteAppAdapter());
    }
    if (!Hive.isAdapterRegistered(9)) {
      Hive.registerAdapter(InstalledAppAdapter());
    }
    final settingsAdapter = PomodoroSettingsAdapter();
    if (!Hive.isAdapterRegistered(settingsAdapter.typeId)) {
      Hive.registerAdapter(settingsAdapter);
    }
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() async {
    storageClosed = false;
    directory = await Directory.systemTemp.createTemp(
      'sukoon-id-widget-review-',
    );
    Hive.init(directory.path);
    await Future.wait([
      Hive.openBox('settings'),
      Hive.openBox('settingsBox'),
      Hive.openBox('wallpaperBox'),
      Hive.openBox('zen_mode_box'),
      Hive.openBox('notification_filter_config'),
      Hive.openBox('pomodoro_daily_stats'),
      Hive.openBox<InstalledApp>('installed_apps'),
      Hive.openBox<FavoriteApp>('favorite_apps_v2'),
      Hive.openBox<String>('recently_installed_apps'),
      Hive.openBox<PomodoroSettings>('pomodoro_settings'),
      // Settings creates the offline-content provider when its row scrolls
      // into view. Open its real fixture boxes before entering fake test time.
      Hive.openBox<String>('offline_content_v2'),
      Hive.openLazyBox<String>('hadith_offline_v2'),
    ]);
    await Hive.box('settings').putAll({
      'app_locale_mode': 'id',
      AppearanceNotifier.storageKey: AppAppearance.dark.name,
    });
    await Hive.box(
      'notification_filter_config',
    ).putAll({'featureEnabled': true, 'allowedPackages': <String>[]});
    await Hive.box<InstalledApp>('installed_apps').addAll([
      for (final app in _apps)
        InstalledApp(packageName: app['package']!, appName: app['name']!),
    ]);
    await Hive.box<FavoriteApp>('favorite_apps_v2').addAll([
      for (final app in _apps.take(3))
        FavoriteApp(packageName: app['package']!, appName: app['name']!),
    ]);
    SharedPreferences.setMockInitialValues({
      'app_locale_mode': 'id',
      'app_resolved_locale': 'id',
      'display_prayer_widget': false,
      'display_fasting_widget': false,
      'display_dua_widget': false,
      'display_use_24hour_format': true,
      'app_folders_enabled': false,
    });
    messenger.setMockMessageHandler('flutter/assets', (message) async {
      final asset = const StringCodec().decodeMessage(message);
      if (asset?.startsWith('__capture_fonts/') == true) return regularFont;
      return messenger.delegate.send('flutter/assets', message);
    });
    google_fonts_base.assetManifest = _CaptureFontManifest(originalManifest);
    for (final channel in [
      'com.sukoon.launcher/apps',
      'com.sukoon.launcher/locale',
      'com.sukoon.launcher/app_blocker',
      'com.sukoon.launcher/notification_filter',
      'com.sukoon.launcher/notification_changes',
      'com.sukoon.launcher/launcher',
      'app_settings',
      'flutter.baseflow.com/permissions/methods',
      'plugins.flutter.io/path_provider',
      'dev.fluttercommunity.plus/connectivity_status',
    ]) {
      messenger.setMockMethodCallHandler(MethodChannel(channel), (call) async {
        switch (call.method) {
          case 'listen':
          case 'cancel':
            return null;
          case 'getInstalledApps':
          case 'getLauncherApps':
            return _apps;
          case 'getAppIcon':
            return null;
          case 'getLocaleState':
            return {
              'mode': 'id',
              'systemLanguage': 'id',
              'systemCountry': 'ID',
            };
          case 'getTotalSuppressed':
            return 1;
          case 'getCachedNotifications':
            return [
              {
                'key': 'capture-example',
                'packageName': 'com.example.notes',
                'appName': 'Catatan harian',
                'title': 'Waktu istirahat',
                'text':
                    'Contoh notifikasi untuk memeriksa tampilan bahasa Indonesia.',
                'postedAt': DateTime.now()
                    .subtract(const Duration(minutes: 5))
                    .millisecondsSinceEpoch,
                'wasSuppressed': true,
              },
            ];
          case 'checkPermissionStatus':
            return 1;
          case 'checkServiceStatus':
            return 1;
          case 'requestPermissions':
            return {
              for (final permission in call.arguments as List) permission: 1,
            };
          case 'getApplicationSupportDirectory':
          case 'getApplicationDocumentsDirectory':
          case 'getTemporaryDirectory':
            return directory.path;
          case 'getDailyUsageStats':
            return <dynamic>[];
          default:
            return true;
        }
      });
    }
  });

  tearDown(() async {
    // Normal cleanup runs inside the widget test so Hive watch subscriptions
    // can deliver their final events in the fake-async zone that created them.
    if (!storageClosed) {
      await Hive.close().timeout(const Duration(seconds: 10));
    }
    await directory.delete(recursive: true);
    google_fonts_base.assetManifest = originalManifest;
  });

  final cases = [
    _CaptureCase('settings', () => const SettingsScreen()),
    _CaptureCase(
      'language',
      () => const SettingsScreen(),
      languageDialog: true,
    ),
    _CaptureCase(
      'onboarding',
      () => const OnboardingScreen(),
      onboardingPages: true,
    ),
    _CaptureCase('home', () => const HomeClockScreen()),
    _CaptureCase(
      'apps',
      () => const AppListScreen(isOverlay: true, autoOpenSearch: true),
    ),
    _CaptureCase('focus', () => const PomodoroScreen()),
    _CaptureCase('quran', () => const SurahListScreen()),
    _CaptureCase('duas', () => const DuaCategoryScreen()),
    _CaptureCase('notifications', () => const NotificationFeedScreen()),
    _CaptureCase('permissions', () => const AppPermissionsScreen()),
    _CaptureCase('donation', () => const DonationScreen()),
    _CaptureCase('privacy', () => const PrivacyPolicyScreen()),
    _CaptureCase('settings', () => const SettingsScreen(), light: true),
    _CaptureCase('home', () => const HomeClockScreen(), light: true),
    _CaptureCase(
      'apps',
      () => const AppListScreen(isOverlay: true, autoOpenSearch: true),
      light: true,
    ),
    _CaptureCase('donation', () => const DonationScreen(), light: true),
    for (final light in [false, true]) ...[
      _CaptureCase(
        'focus',
        () => const PomodoroScreen(),
        width: 320,
        scale: 1.8,
        light: light,
      ),
      _CaptureCase(
        'quran',
        () => const SurahListScreen(),
        width: 320,
        scale: 1.5,
        light: light,
      ),
      _CaptureCase(
        'duas',
        () => const DuaCategoryScreen(),
        width: 320,
        scale: 1.5,
        light: light,
      ),
      _CaptureCase(
        'notifications',
        () => const NotificationFeedScreen(),
        width: 320,
        scale: 1.5,
        light: light,
      ),
    ],
    _CaptureCase(
      'settings',
      () => const SettingsScreen(),
      width: 320,
      scale: 1.8,
    ),
    _CaptureCase(
      'language',
      () => const SettingsScreen(),
      width: 320,
      scale: 1.5,
      languageDialog: true,
    ),
    _CaptureCase(
      'onboarding',
      () => const OnboardingScreen(),
      width: 320,
      scale: 1.5,
      onboardingPages: true,
    ),
    _CaptureCase(
      'permissions',
      () => const AppPermissionsScreen(),
      width: 320,
      scale: 1.8,
    ),
    _CaptureCase(
      'donation',
      () => const DonationScreen(),
      width: 320,
      scale: 1.8,
    ),
    _CaptureCase(
      'privacy',
      () => const PrivacyPolicyScreen(),
      width: 320,
      scale: 1.8,
    ),
  ];

  for (final capture in cases) {
    final palette = capture.light ? SukoonPalette.light : SukoonPalette.dark;
    final paletteName = capture.light ? 'light' : 'dark';
    final label =
        '${capture.name}_${capture.width.toInt()}_${paletteName}_${(capture.scale * 100).round()}';
    testWidgets(
      'Indonesian widget render $label',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(capture.width, 844);
        addTearDown(tester.view.reset);
        await tester.runAsync(
          () => Hive.box('settings').putAll({
            AppearanceNotifier.storageKey: capture.light
                ? AppAppearance.light.name
                : AppAppearance.dark.name,
          }),
        );
        final container = ProviderContainer(
          overrides: [surahsProvider.overrideWith((_) async => catalog)],
        );
        var containerDisposed = false;
        void disposeContainer() {
          if (!containerDisposed) {
            container.dispose();
            containerDisposed = true;
          }
        }

        addTearDown(disposeContainer);
        final boundaryKey = GlobalKey();
        final screenKey = GlobalKey();
        try {
          if (capture.name == 'focus') {
            // Create and restore the provider in the same real-I/O zone; awaiting
            // a restoration begun in fake async from runAsync would deadlock.
            await tester.runAsync(
              () => container.read(pomodoroProvider.notifier).ready,
            );
          }
          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: RepaintBoundary(
                key: boundaryKey,
                child: MaterialApp(
                  locale: const Locale('id'),
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  debugShowCheckedModeBanner: false,
                  theme: _captureTheme(palette),
                  builder: (context, child) => MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: TextScaler.linear(capture.scale)),
                    child: child!,
                  ),
                  home: Material(
                    child: KeyedSubtree(
                      key: screenKey,
                      child: capture.screen(),
                    ),
                  ),
                ),
              ),
            ),
          );
          // Providers use real temporary Hive I/O; resolve it outside fake time.
          await tester.runAsync(() async {
            await Future<void>.delayed(const Duration(milliseconds: 200));
            await GoogleFonts.pendingFonts();
          });
          for (var i = 0; i < 12; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
          expect(
            container.read(localeProvider).effectiveLocale.languageCode,
            'id',
          );
          expect(
            Directionality.of(screenKey.currentContext!),
            TextDirection.ltr,
          );
          if (capture.languageDialog) {
            await tester.ensureVisible(find.text('Bahasa').first);
            await tester.tap(find.text('Bahasa').first);
            await tester.pump(const Duration(milliseconds: 400));
            expect(
              find.descendant(
                of: find.byType(AlertDialog),
                matching: find.text('Bahasa Indonesia'),
              ),
              findsOneWidget,
            );
          }
          Future<void> save(String name) async {
            expect(
              tester.takeException(),
              isNull,
              reason: 'No layout/async errors in $name',
            );
            if (_writeCaptures) {
              await tester.runAsync(() async {
                final boundary =
                    boundaryKey.currentContext!.findRenderObject()!
                        as RenderRepaintBoundary;
                final image = await boundary.toImage(pixelRatio: 1);
                final bytes = await image.toByteData(
                  format: ui.ImageByteFormat.png,
                );
                image.dispose();
                final output = File('$_captureRoot/id_widget_$name.png');
                await output.parent.create(recursive: true);
                await output.writeAsBytes(bytes!.buffer.asUint8List());
              });
            }
          }

          await save(label);
          if (capture.name == 'apps') {
            // A query mounts the animated action strip; clearing it disposes the
            // ticker. The empty-search capture alone cannot exercise its lifecycle.
            final search = find.byType(TextField).first;
            await tester.enterText(search, 'zzzz');
            await tester.pump();
            expect(tester.takeException(), isNull);
            expect(find.text('Cari di'), findsOneWidget);
            expect(find.text('Kontak'), findsOneWidget);
            expect(find.text('Peta'), findsOneWidget);
            // Sample intermediate frames too: the scale curve deliberately
            // overshoots 1.0, while opacity must stay within its valid range.
            for (var i = 0; i < 6; i++) {
              await tester.pump(const Duration(milliseconds: 100));
              expect(tester.takeException(), isNull);
            }
            await tester.enterText(search, '');
            await tester.pump();
            expect(find.text('Cari di'), findsNothing);
            await tester.enterText(search, 'zzzz');
            await tester.pump(const Duration(milliseconds: 50));
            expect(tester.takeException(), isNull);
            await tester.enterText(search, '');
            await tester.pump(const Duration(milliseconds: 600));
            expect(tester.takeException(), isNull);
          }
          if (capture.onboardingPages) {
            for (var page = 1; page < 7; page++) {
              await tester.tap(find.text('Berikutnya'));
              await tester.pump(const Duration(milliseconds: 900));
              await save('${label}_page${page + 1}');
            }
          }
          if (capture.name == 'settings' && !capture.languageDialog) {
            await tester.drag(
              find.byType(ListView).first,
              const Offset(0, -550),
            );
            await tester.pump(const Duration(milliseconds: 400));
            await save('${label}_scrolled');
          }
          expect(tester.takeException(), isNull);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          disposeContainer();
          await tester.pump(const Duration(milliseconds: 500));
          var closed = false;
          final closing = Hive.close().whenComplete(() => closed = true);
          // Hive closes both a stream (whose events run in fake async) and
          // real files. Progress both queues before awaiting the close future.
          for (var i = 0; i < 100 && !closed; i++) {
            await tester.pump(const Duration(milliseconds: 10));
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
          }
          expect(closed, isTrue, reason: 'Temporary Hive boxes must close');
          await closing;
          storageClosed = true;
        }
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );
  }
}
