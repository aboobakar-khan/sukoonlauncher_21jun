import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show LicenseRegistry, LicenseEntryWithLineBreaks;
import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/note.dart';
import 'models/favorite_app.dart';
import 'models/installed_app.dart';
import 'models/prayer_record.dart';
import 'models/qadha_record.dart';
import 'models/productivity_models.dart';
import 'features/prayer_alarm/models/prayer_alarm_config.dart';
import 'features/prayer_alarm/services/prayer_alarm_service.dart';
import 'screens/launcher_shell.dart';
import 'screens/onboarding_screen.dart';
import 'screens/notification_feed_screen.dart';
import 'providers/font_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/font_size_provider.dart';
import 'providers/locale_provider.dart';
import 'l10n/l10n.dart';
import 'utils/hive_box_manager.dart';
import 'utils/smooth_page_route.dart';
import 'widgets/edge_to_edge.dart';

/// Global navigator key so notification taps can push routes from anywhere
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'IBM Plex Sans Arabic',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
  });

  // ── Load environment variables ──
  await dotenv.load(fileName: '.env');

  // ── Global error handler — catch framework errors ──
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    debugPrint('🔴 FlutterError: ${details.exceptionAsString()}');
    // TODO: Send to Sentry / Firebase Crashlytics when integrated
  };

  // Initialize Hive
  await Hive.initFlutter();

  Hive.registerAdapter(NoteAdapter());
  Hive.registerAdapter(FavoriteAppAdapter());
  Hive.registerAdapter(InstalledAppAdapter());
  Hive.registerAdapter(PrayerRecordAdapter()); // Prayer tracking
  Hive.registerAdapter(QadhaRecordAdapter()); // Qadha prayer tracking

  // Prayer Alarm adapters
  Hive.registerAdapter(PrayerAlarmConfigAdapter());
  Hive.registerAdapter(DailyPrayerTimesAdapter());
  Hive.registerAdapter(PrayerReminderSettingsAdapter());

  // Productivity Hub adapters
  Hive.registerAdapter(TodoItemAdapter());
  Hive.registerAdapter(PomodoroSessionAdapter());
  Hive.registerAdapter(AcademicDoubtAdapter());
  Hive.registerAdapter(ProductivityEventAdapter());
  Hive.registerAdapter(AppBlockRuleAdapter());
  Hive.registerAdapter(PomodoroSettingsAdapter());

  // Transparent bars let each route's theme draw behind the system UI.
  final prefs = await SharedPreferences.getInstance();
  final showStatusBar = prefs.getBool('display_show_status_bar') ?? false;

  // Draw content behind the system bars (edge-to-edge). When the user opts to
  // hide the status bar, immersiveSticky keeps the same edge-to-edge canvas
  // while hiding the bars until swiped.
  SystemChrome.setEnabledSystemUIMode(
    showStatusBar ? SystemUiMode.edgeToEdge : SystemUiMode.immersiveSticky,
  );
  // Lock entire app to portrait.
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // Synchronous consumers require these settings before the first frame.
  // Feature providers open their own boxes on first use.
  await Future.wait([
    HiveBoxManager.get('settingsBox'),
    HiveBoxManager.get('wallpaperBox'),
    HiveBoxManager.get('settings'),
    HiveBoxManager.get('zen_mode_box'),
    PrayerAlarmService.initialize(),
  ]);
  final startsLight =
      Hive.box<dynamic>('settings').get(AppearanceNotifier.storageKey) ==
      AppAppearance.light.name;
  SystemChrome.setSystemUIOverlayStyle(
    edgeToEdgeOverlayStyle(
      iconBrightness: startsLight ? Brightness.dark : Brightness.light,
    ),
  );

  await synchronizeStartupLocale();

  // Listen for native "open notification feed" intent (from hint notification tap)
  const notifChannel = MethodChannel('com.sukoon.launcher/notification_filter');
  notifChannel.setMethodCallHandler((call) async {
    if (call.method == 'openNotificationFeed') {
      // Delay briefly to let the navigator finish attaching
      await Future.delayed(const Duration(milliseconds: 500));
      navigatorKey.currentState?.push(
        SmoothForwardRoute(child: const NotificationFeedScreen()),
      );
    }
  });

  // NOTE: checkNativeAlarmPending() is NOT called here because navigatorKey
  // is not yet attached to the widget tree at this point. It runs instead in
  // _LauncherEntryPointState.initState() via addPostFrameCallback so the
  // navigator is guaranteed to be ready.

  runApp(const ProviderScope(child: SukoonLauncherApp()));
}

/// Global scroll behavior: removes ALL overscroll stretch and glow indicators.
///
/// On Android with Material 3, the default [MaterialScrollBehavior] wraps every
/// [Scrollable] in a [StretchingOverscrollIndicator]. This causes:
///   - Visible elastic "stretching" at the first and last pages of [PageView].
///   - Subtle content shift/resize between pages during fast swipes.
///   - A spring-back visual on inner scrollables (lists, grids).
///
/// By overriding [buildOverscrollIndicator] to return [child] directly, we
/// strip the stretch from every scrollable in the app — making page transitions
/// feel rigid and mechanical, like Pixel Launcher / AOSP Launcher3.
class _NoStretchScrollBehavior extends ScrollBehavior {
  const _NoStretchScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child; // No stretch, no glow — just the raw scrollable content.
}

class SukoonLauncherApp extends ConsumerWidget {
  const SukoonLauncherApp({super.key});

  static const String _arabicUiFont = 'IBMPlexSansArabic';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appFont = ref.watch(fontProvider);
    final fontSize = ref.watch(fontSizeProvider);
    final localeState = ref.watch(localeProvider);
    final isArabic = localeState.isArabic;
    final appearance = ref.watch(appearanceProvider);

    final uiFontFamily = isArabic ? _arabicUiFont : appFont.fontFamily;
    final uiHeadingFamily = isArabic ? _arabicUiFont : appFont.headingFamily;
    final uiFallbacks = <String>[
      if (isArabic && appFont.fontFamily != null) appFont.fontFamily!,
      if (!isArabic) _arabicUiFont,
    ];

    TextStyle baseStyle(
      String? family, {
      double? height,
      double? letterSpacing,
    }) => TextStyle(
      fontFamily: family,
      fontFamilyFallback: uiFallbacks,
      decoration: TextDecoration.none,
      height: height,
      letterSpacing: isArabic ? 0.0 : letterSpacing,
    );

    ThemeData buildTheme(SukoonPalette palette) {
      final scheme =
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
          );
      return ThemeData(
        brightness: palette.isLight ? Brightness.light : Brightness.dark,
        scaffoldBackgroundColor: palette.background,
        canvasColor: palette.background,
        colorScheme: scheme,
        extensions: [palette],
        useMaterial3: true,
        fontFamily: uiFontFamily,
        fontFamilyFallback: uiFallbacks,
        // ── Global iOS-style page transitions for ALL MaterialPageRoutes ──
        // This gives every push/pop the smooth Apple slide animation with
        // interactive swipe-back on both Android and iOS — no more janky
        // Android zoom transitions.
        pageTransitionsTheme: PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
            TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
          },
        ),
        // 2-font hierarchy in LTR; crisp IBM Plex Sans Arabic with tuned line heights in AR
        textTheme: TextTheme(
          // Display styles — large headings
          displayLarge: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.22 : null,
          ),
          displayMedium: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.24 : null,
          ),
          displaySmall: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.26 : null,
          ),
          // Headline styles — section headings
          headlineLarge: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.28 : null,
          ),
          headlineMedium: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.30 : null,
          ),
          headlineSmall: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.32 : null,
          ),
          // Title styles — card / appbar titles
          titleLarge: baseStyle(
            uiHeadingFamily,
            height: isArabic ? 1.32 : null,
          ),
          titleMedium: baseStyle(uiFontFamily, height: isArabic ? 1.35 : null),
          titleSmall: baseStyle(uiFontFamily, height: isArabic ? 1.35 : null),
          // Body styles — paragraphs, content
          bodyLarge: baseStyle(uiFontFamily, height: isArabic ? 1.42 : null),
          bodyMedium: baseStyle(uiFontFamily, height: isArabic ? 1.42 : null),
          bodySmall: baseStyle(uiFontFamily, height: isArabic ? 1.40 : null),
          // Label styles — buttons, chips
          labelLarge: baseStyle(uiFontFamily, height: isArabic ? 1.30 : null),
          labelMedium: baseStyle(uiFontFamily, height: isArabic ? 1.30 : null),
          labelSmall: baseStyle(uiFontFamily, height: isArabic ? 1.30 : null),
        ),
        iconTheme: IconThemeData(color: palette.textPrimary),
        appBarTheme: AppBarTheme(
          backgroundColor: palette.background,
          foregroundColor: palette.textPrimary,
          surfaceTintColor: Colors.transparent,
          systemOverlayStyle: edgeToEdgeOverlayStyle(
            iconBrightness: palette.isLight
                ? Brightness.dark
                : Brightness.light,
          ),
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
          dragHandleColor: palette.border,
        ),
        popupMenuTheme: PopupMenuThemeData(
          color: palette.surfaceRaised,
          textStyle: TextStyle(
            color: palette.textPrimary,
            fontFamily: uiFontFamily,
          ),
          surfaceTintColor: Colors.transparent,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: palette.surfaceRaised,
          contentTextStyle: TextStyle(
            color: palette.textPrimary,
            fontFamily: uiFontFamily,
          ),
          actionTextColor: palette.accent,
          behavior: SnackBarBehavior.floating,
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: palette.accent,
          selectionColor: palette.accent.withValues(alpha: 0.2),
          selectionHandleColor: palette.accent,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: palette.accent,
            foregroundColor: palette.onAccent,
            minimumSize: const Size(44, 48),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        dividerTheme: DividerThemeData(color: palette.border, thickness: 1),
      );
    }

    return MaterialApp(
      navigatorKey: navigatorKey,
      onGenerateTitle: (ctx) => ctx.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      locale: localeState.effectiveLocale,
      supportedLocales: kSupportedAppLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      localeResolutionCallback: (deviceLocale, _) =>
          localeState.effectiveLocale,
      // ── Global scroll behavior: kill ALL overscroll stretch/glow ──
      //
      // On Android with Material 3 the default MaterialScrollBehavior wraps
      // every Scrollable in a StretchingOverscrollIndicator.  This applies
      // to the PageView itself, producing the elastic "page stretching"
      // effect at the first/last page, and a subtle stretch between any
      // two pages when the user drags past the settling point.
      //
      // By returning `child` unmodified from buildOverscrollIndicator we
      // strip the stretch from every scrollable in the widget tree — the
      // PageView, inner ScrollViews, ListViews, GridViews, etc. — globally.
      scrollBehavior: const _NoStretchScrollBehavior(),
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final systemScale = mq.textScaler.scale(1.0);
        final combinedScale = (systemScale * fontSize).clamp(0.8, 1.8);
        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.linear(combinedScale)),
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: edgeToEdgeOverlayStyle(
              iconBrightness: Theme.of(context).brightness == Brightness.light
                  ? Brightness.dark
                  : Brightness.light,
            ),
            child: child!,
          ),
        );
      },
      theme: buildTheme(SukoonPalette.light),
      darkTheme: buildTheme(SukoonPalette.dark),
      themeMode: appearance == AppAppearance.light
          ? ThemeMode.light
          : ThemeMode.dark,
      themeAnimationDuration:
          WidgetsBinding
              .instance
              .platformDispatcher
              .accessibilityFeatures
              .disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 280),
      themeAnimationCurve: Curves.easeInOutCubic,
      home: const _LauncherEntryPoint(),
    );
  }
}

/// Entry point that checks onboarding + manages app lifecycle
class _LauncherEntryPoint extends StatelessWidget {
  const _LauncherEntryPoint();

  @override
  Widget build(BuildContext context) {
    // Synchronous read — settingsBox is already pre-opened in main()
    final box = Hive.box('settingsBox');
    final onboardingCompleted =
        box.get('onboarding_completed', defaultValue: false) as bool;
    return onboardingCompleted
        ? const LauncherShell()
        : const OnboardingScreen();
  }
}
