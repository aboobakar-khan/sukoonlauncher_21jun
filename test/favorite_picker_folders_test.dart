import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/models/favorite_app.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/providers/app_folder_provider.dart';
import 'package:sukoon_launcher/providers/favorite_apps_provider.dart';
import 'package:sukoon_launcher/providers/installed_apps_provider.dart';
import 'package:sukoon_launcher/screens/favorite_picker_screen.dart';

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
  }) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
}
