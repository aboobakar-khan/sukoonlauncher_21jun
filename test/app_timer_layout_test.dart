import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/providers/screen_time_provider.dart';
import 'package:sukoon_launcher/screens/app_timer_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory hiveDir;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    hiveDir = await Directory.systemTemp.createTemp('app-timer-layout-');
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(8)) {
      Hive.registerAdapter(FavoriteAppAdapter());
    }
    if (!Hive.isAdapterRegistered(9)) {
      Hive.registerAdapter(InstalledAppAdapter());
    }

    final config = await Hive.openBox('screen_time_config');
    await config.put('featureEnabled', false);
    await config.put('appConfigs', {
      'org.example.salahapp': {
        'pkg': 'org.example.salahapp',
        'on': true,
        'mins': 15,
        'ask': true,
      },
    });

    final apps = await Hive.openBox<InstalledApp>('installed_apps');
    await apps.add(
      InstalledApp(
        packageName: 'org.example.salahapp',
        appName: 'A long app name that needs to truncate cleanly',
      ),
    );
    await apps.add(
      InstalledApp(packageName: 'com.google.youtube', appName: 'YouTube'),
    );
    await Hive.openBox<String>('recently_installed_apps');
    await Hive.openBox<FavoriteApp>('favorite_apps_v2');
  });

  tearDown(() async {
    await Hive.close();
    await hiveDir.delete(recursive: true);
  });

  testWidgets('limits fit a narrow Arabic screen without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(tester.view.resetPhysicalSize);

    const blockerChannel = MethodChannel('com.sukoon.launcher/app_blocker');
    const permissionsChannel = MethodChannel('app_settings');
    const usageChannel = MethodChannel('com.sukoon.launcher/usage_stats');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(blockerChannel, (call) async {
      if (call.method == 'hasUsageStatsPermission' ||
          call.method == 'hasNotificationPermission') {
        return true;
      }
      return false;
    });
    messenger.setMockMethodCallHandler(
      permissionsChannel,
      (call) async => true,
    );
    messenger.setMockMethodCallHandler(
      usageChannel,
      (call) async => <dynamic>[],
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(blockerChannel, null);
      messenger.setMockMethodCallHandler(permissionsChannel, null);
      messenger.setMockMethodCallHandler(usageChannel, null);
    });

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.4)),
            child: child!,
          ),
          home: const AppTimerScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = tester.element(find.byType(AppTimerScreen)).l10n;
    expect(find.text(l10n.appTimerMonitoredApps), findsOneWidget);
    expect(find.text(l10n.appTimerAskEachTime), findsOneWidget);
    expect(
      find.text('A long app name that needs to truncate cleanly'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  for (final locale in ['en', 'ar', 'id']) {
    testWidgets('usage fits a narrow $locale screen with larger text', (
      tester,
    ) async {
      await _pumpTimer(tester, locale: Locale(locale), scale: 1.4);
      final l10n = tester.element(find.byType(AppTimerScreen)).l10n;
      await tester.tap(find.text(l10n.appTimerTabUsage));
      await tester.pumpAndSettle();
      expect(find.text(l10n.appTimerMostUsed), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.drag(find.byType(ListView).first, const Offset(0, -500));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets(
    'search and monitor selection survive sheet dismissal and reopen',
    (tester) async {
      final config = Hive.box('screen_time_config');
      await tester.runAsync(
        () => config.put('appConfigs', <String, dynamic>{}),
      );
      await _pumpTimer(tester);
      final timer = find.byType(AppTimerScreen);
      final l10n = tester.element(timer).l10n;
      final container = ProviderScope.containerOf(tester.element(timer));
      await tester.tap(find.text(l10n.appTimerAddApp));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'You');
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        await tester.tap(find.text('YouTube'));
        await config.flush();
      });
      await tester.pumpAndSettle();
      expect(
        container.read(screenTimeProvider).hasTimerFor('com.google.youtube'),
        isTrue,
      );
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);

      // A popped route remains mounted during its reverse transition. In
      // particular, its focused TextField must keep a live controller.
      Navigator.of(tester.element(find.byType(TextField))).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('YouTube'), findsOneWidget);

      await tester.tap(find.text(l10n.appTimerAddApp));
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
      await tester.enterText(find.byType(TextField), 'You');
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        await tester.tap(find.text('YouTube').last);
        await config.flush();
      });
      await tester.pumpAndSettle();
      expect(
        container.read(screenTimeProvider).hasTimerFor('com.google.youtube'),
        isFalse,
      );
      Navigator.of(tester.element(find.byType(TextField))).pop();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(AppTimerScreen), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('app search fits above the keyboard and handles no matches', (
    tester,
  ) async {
    await _pumpTimer(tester, locale: const Locale('ar'), scale: 1.4);
    final l10n = tester.element(find.byType(AppTimerScreen)).l10n;
    await tester.tap(find.text(l10n.appTimerAddApp));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'no-matching-app');
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    expect(find.text(l10n.appListNoAppsFound), findsOneWidget);
    expect(tester.getBottomLeft(find.byType(TextField)).dy, lessThan(420));
    expect(tester.takeException(), isNull);
    await tester.enterText(find.byType(TextField), 'You');
    await tester.pumpAndSettle();
    expect(find.text('YouTube').last, findsOneWidget);
    await tester.tap(find.byTooltip(l10n.commonDone));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('a limit can be edited and disabled on a small screen', (
    tester,
  ) async {
    await _pumpTimer(tester, scale: 1.4, size: const Size(320, 560));
    final timer = find.byType(AppTimerScreen);
    final l10n = tester.element(timer).l10n;
    final container = ProviderScope.containerOf(tester.element(timer));
    final config = Hive.box('screen_time_config');
    await tester.ensureVisible(find.text(l10n.appTimerAskEachTime));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.appTimerAskEachTime));
    await tester.pumpAndSettle();
    final preset = find.text(l10n.commonMinutesSpaced(30));
    await tester.ensureVisible(preset);
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(preset);
      await config.flush();
    });
    await tester.pumpAndSettle();
    final updated = container
        .read(screenTimeProvider)
        .appConfigs['org.example.salahapp']!;
    expect(updated.defaultMinutes, 30);
    expect(updated.alwaysAsk, isFalse);
    expect(find.text(l10n.commonMinutesShort(30)), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await tester.tap(find.byType(Switch).last);
      await config.flush();
    });
    await tester.pumpAndSettle();
    expect(
      container.read(screenTimeProvider).hasTimerFor('org.example.salahapp'),
      isFalse,
    );
    expect(tester.takeException(), isNull);
  });
}

Future<void> _pumpTimer(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double scale = 1,
  Size size = const Size(320, 720),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const blocker = MethodChannel('com.sukoon.launcher/app_blocker');
  const permissions = MethodChannel('app_settings');
  const usage = MethodChannel('com.sukoon.launcher/usage_stats');
  const apps = MethodChannel('com.sukoon.launcher/apps');
  messenger.setMockMethodCallHandler(blocker, (call) async => true);
  messenger.setMockMethodCallHandler(permissions, (call) async => false);
  messenger.setMockMethodCallHandler(
    apps,
    (call) async => [
      for (final app in Hive.box<InstalledApp>('installed_apps').values)
        {'package': app.packageName, 'name': app.appName},
    ],
  );
  messenger.setMockMethodCallHandler(usage, (call) async {
    if (call.method != 'getDailyUsageStats') return <dynamic>[];
    return [
      for (var i = 0; i < 7; i++)
        {
          'date': DateTime(2026, 11, 26 - i).toIso8601String().split('T').first,
          'totalMs': Duration(
            hours: i == 0 ? 3 : 4,
            minutes: 48,
          ).inMilliseconds,
          'apps': [
            {
              'packageName': 'org.example.salahapp',
              'appName': 'A long app name that needs to truncate cleanly',
              'usageTime': const Duration(hours: 2, minutes: 16).inMilliseconds,
            },
            {
              'packageName': 'com.google.youtube',
              'appName': 'YouTube',
              'usageTime': const Duration(hours: 1, minutes: 32).inMilliseconds,
            },
          ],
        },
    ];
  });
  addTearDown(() {
    for (final channel in [blocker, permissions, usage, apps]) {
      messenger.setMockMethodCallHandler(channel, null);
    }
  });
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AppTimerScreen()),
              ),
              child: const Text('Open timer'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open timer'));
  await tester.pumpAndSettle();
}
