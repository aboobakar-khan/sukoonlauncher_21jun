import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/models/productivity_models.dart';
import 'package:sukoon_launcher/providers/app_folder_provider.dart';
import 'package:sukoon_launcher/providers/favorite_apps_provider.dart';
import 'package:sukoon_launcher/providers/installed_apps_provider.dart';
import 'package:sukoon_launcher/providers/productivity_provider.dart';
import 'package:sukoon_launcher/providers/screen_time_provider.dart';
import 'package:sukoon_launcher/screens/favorite_picker_screen.dart';
import 'package:sukoon_launcher/screens/home_clock_screen.dart';
import 'package:sukoon_launcher/widgets/app_session_timer_sheet.dart';
import 'package:sukoon_launcher/widgets/favorite_folder_sheet.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp(
      'sukoon-favorite-folders-',
    );
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(8)) {
      Hive.registerAdapter(FavoriteAppAdapter());
    }
    await Hive.openBox('settings');
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer(
      overrides: [
        visibleInstalledAppsProvider.overrideWithValue([
          InstalledApp(packageName: 'org.quran', appName: 'Quran'),
          InstalledApp(
            packageName: 'com.whatsapp',
            appName: 'WhatsApp',
            customName: 'Family',
          ),
          InstalledApp(packageName: 'example.reader', appName: 'Reader'),
        ]),
      ],
    );
    await container.read(favoriteAppsProvider.notifier).ready;
    await container
        .read(favoriteAppsProvider.notifier)
        .toggleFavorite('org.quran', 'Quran');
    final folders = container.read(appFolderProvider.notifier);
    // Wait for persisted folder preferences before making test assignments.
    await Future<void>.delayed(Duration.zero);
    await folders.createFolder('Study');
    await folders.moveAppToFolder('example.reader', 'Study');
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  Future<void> showFavorites(
    WidgetTester tester, {
    String locale = 'en',
    double scale = 1,
  }) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const FavoritePickerScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder appNamed(String name) =>
      find.descendant(of: find.byType(ListView), matching: find.text(name));

  testWidgets('folders filter favorites independently from the app drawer', (
    tester,
  ) async {
    final folders = container.read(appFolderProvider.notifier);
    folders.selectFolder('Social');
    await showFavorites(tester);
    expect(appNamed('Quran'), findsOneWidget);
    expect(appNamed('Family'), findsOneWidget);
    expect(appNamed('Reader'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Social · 1'));
    await tester.pumpAndSettle();
    expect(appNamed('Family'), findsOneWidget);
    expect(appNamed('Quran'), findsNothing);
    expect(appNamed('Reader'), findsNothing);
    expect(container.read(appFolderProvider).activeFolder, 'Social');

    await tester.enterText(find.byType(TextField), 'WhatsApp');
    await tester.pumpAndSettle();
    expect(appNamed('Family'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Quran');
    await tester.pumpAndSettle();
    expect(appNamed('Family'), findsNothing);
    expect(appNamed('Quran'), findsNothing);
    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.pumpAndSettle();
    expect(appNamed('Quran'), findsOneWidget);
    expect(
      container.read(favoriteAppsProvider).single.packageName,
      'org.quran',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('custom assignments and disabled folders are respected', (
    tester,
  ) async {
    await showFavorites(tester);
    final chip = find.widgetWithText(ChoiceChip, 'Study · 1');
    await tester.ensureVisible(chip);
    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(appNamed('Reader'), findsOneWidget);
    expect(appNamed('Quran'), findsNothing);
    expect(appNamed('Family'), findsNothing);

    await container.read(appFolderProvider.notifier).setEnabled(false);
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceChip), findsNothing);
    expect(appNamed('Quran'), findsOneWidget);
    expect(appNamed('Family'), findsOneWidget);
    expect(appNamed('Reader'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Arabic folder controls retain localized labels and RTL', (
    tester,
  ) async {
    await showFavorites(tester, locale: 'ar');
    final context = tester.element(find.byType(FavoritePickerScreen));
    final all = find.widgetWithText(ChoiceChip, context.l10n.commonAll);
    expect(all, findsOneWidget);
    expect(Directionality.of(tester.element(all)), TextDirection.rtl);
    expect(
      find.widgetWithText(
        ChoiceChip,
        '${context.l10n.folderName('Islamic')} · 1',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('a whole folder is selectable as one favorite slot', (
    tester,
  ) async {
    await showFavorites(tester);
    final l10n = tester.element(find.byType(FavoritePickerScreen)).l10n;
    await tester.tap(find.text(l10n.favoritesFoldersTab));
    await tester.pumpAndSettle();
    final study = find.byKey(const ValueKey('favorite-folder-Study'));
    expect(study, findsOneWidget);
    await tester.runAsync(() async {
      await tester.tap(study);
      await Hive.box<FavoriteApp>('favorite_apps_v2').flush();
    });
    await tester.pumpAndSettle();
    final favorites = container.read(favoriteAppsProvider);
    expect(favorites.length, 2);
    expect(
      favorites.where((favorite) => favorite.isFolder).single.folderName,
      'Study',
    );
    expect(
      favorites.where((favorite) => !favorite.isFolder).single.packageName,
      'org.quran',
    );
    expect(
      tester
          .widget<Checkbox>(
            find.descendant(of: study, matching: find.byType(Checkbox)),
          )
          .value,
      isTrue,
    );
    await tester.enterText(find.byType(TextField), 'Study');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('favorite-folder-Social')), findsNothing);
    expect(study, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'opened folders reflect membership changes and launch selected apps',
    (tester) async {
      final launched = <String>[];
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => FavoriteFolderSheet(
                      folderName: 'Study',
                      onLaunchApp: launched.add,
                    ),
                  ),
                  child: const Text('Open folder'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open folder'));
      await tester.pumpAndSettle();
      expect(find.text('Reader'), findsOneWidget);
      expect(find.text('Family'), findsNothing);
      await tester.runAsync(
        () => container
            .read(appFolderProvider.notifier)
            .moveAppToFolder('com.whatsapp', 'Study'),
      );
      await tester.pumpAndSettle();
      expect(find.text('Family'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey('favorite-folder-app-example.reader')),
      );
      await tester.pumpAndSettle();
      expect(launched, ['example.reader']);
      expect(find.byType(FavoriteFolderSheet), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Arabic folder selection fits narrow screens with larger text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await showFavorites(tester, locale: 'ar', scale: 1.4);
    final l10n = tester.element(find.byType(FavoritePickerScreen)).l10n;
    await tester.tap(find.text(l10n.favoritesFoldersTab));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('favorite-folder-Social')),
      findsOneWidget,
    );
    expect(
      Directionality.of(tester.element(find.text(l10n.favoritesFoldersTab))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'a home folder launches its app through the existing timer prompt',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      const appsChannel = MethodChannel('com.sukoon.launcher/apps');
      const blocker = MethodChannel('com.sukoon.launcher/app_blocker');
      const usage = MethodChannel('com.sukoon.launcher/usage_stats');
      final launched = <String>[];
      final visibleApps = container.read(visibleInstalledAppsProvider);
      messenger.setMockMethodCallHandler(appsChannel, (call) async {
        if (call.method == 'launchApp') {
          launched.add(call.arguments['packageName'] as String);
          return true;
        }
        return [
          for (final app in visibleApps)
            {'package': app.packageName, 'name': app.appName},
        ];
      });
      messenger.setMockMethodCallHandler(blocker, (_) async => true);
      messenger.setMockMethodCallHandler(usage, (_) async => <dynamic>[]);
      addTearDown(() {
        messenger.setMockMethodCallHandler(appsChannel, null);
        messenger.setMockMethodCallHandler(blocker, null);
        messenger.setMockMethodCallHandler(usage, null);
      });
      await tester.runAsync(() async {
        if (!Hive.isAdapterRegistered(9)) {
          Hive.registerAdapter(InstalledAppAdapter());
        }
        if (!Hive.isAdapterRegistered(24)) {
          Hive.registerAdapter(AppBlockRuleAdapter());
        }
        final installed = await Hive.openBox<InstalledApp>('installed_apps');
        await installed.addAll(visibleApps);
        await Hive.openBox<String>('recently_installed_apps');
        final config = await Hive.openBox('screen_time_config');
        await config.putAll({
          'featureEnabled': true,
          'appConfigs': {
            'example.reader': {
              'pkg': 'example.reader',
              'on': true,
              'mins': 15,
              'ask': true,
            },
          },
        });
        await container
            .read(favoriteAppsProvider.notifier)
            .toggleFolderFavorite('Study');
        await container.read(installedAppsProvider.notifier).refreshApps();
        container.read(screenTimeProvider);
        container.read(appBlockRuleProvider);
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: HomeClockScreen()),
          ),
        ),
      );
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 30));
      });
      await tester.pumpAndSettle();
      await tester.tap(find.text('Study'));
      await tester.pumpAndSettle();
      expect(find.byType(FavoriteFolderSheet), findsOneWidget);
      expect(find.text('Reader'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey('favorite-folder-app-example.reader')),
      );
      await tester.pumpAndSettle();
      expect(find.byType(AppSessionPrompt), findsOneWidget);
      expect(launched, isEmpty);
      final l10n = tester.element(find.byType(AppSessionPrompt)).l10n;
      await tester.tap(find.text(l10n.commonMinutesShort(15)));
      await tester.pumpAndSettle();
      expect(launched, ['example.reader']);
      expect(
        container.read(screenTimeProvider).activeSession?.packageName,
        'example.reader',
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 400));
    },
  );
}
