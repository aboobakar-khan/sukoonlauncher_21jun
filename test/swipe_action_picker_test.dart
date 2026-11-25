import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/models/installed_app.dart';
import 'package:sukoon_launcher/providers/installed_apps_provider.dart';
import 'package:sukoon_launcher/providers/swipe_gesture_provider.dart';
import 'package:sukoon_launcher/widgets/swipe_action_picker.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-swipes-');
    Hive.init(directory.path);
    await Hive.openBox('settings');
    container = ProviderContainer(
      overrides: [
        visibleInstalledAppsProvider.overrideWithValue([
          InstalledApp(packageName: 'example.reader', appName: 'Reader'),
        ]),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  Future<void> showPicker(
    WidgetTester tester,
    void Function(BuildContext, SwipeAction, String?) selected,
  ) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Consumer(
            builder: (context, ref, _) => Scaffold(
              body: TextButton(
                onPressed: () => showSwipeActionPicker(
                  context,
                  ref,
                  direction: 'Test swipe',
                  current: SwipeAction.quickAccess,
                  onSelect: (action, {appPackage}) =>
                      selected(context, action, appPackage),
                ),
                child: const Text('Choose gesture'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Choose gesture'));
    await tester.pumpAndSettle();
  }

  testWidgets('Quick Access stays open after the action picker is dismissed', (
    tester,
  ) async {
    await showPicker(tester, (context, action, package) {
      expect(action, SwipeAction.quickAccess);
      expect(find.byType(BottomSheet), findsNothing);
      showModalBottomSheet<void>(
        context: context,
        builder: (_) => const Text('Quick Access opened'),
      );
    });
    await tester.tap(find.text('Quick Access'));
    await tester.pumpAndSettle();
    expect(find.text('Test swipe'), findsNothing);
    expect(find.text('Quick Access opened'), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final action in [SwipeAction.notifications, SwipeAction.none]) {
    testWidgets('${action.name} runs only after the picker closes', (
      tester,
    ) async {
      var calls = 0;
      await showPicker(tester, (context, selected, package) {
        calls++;
        expect(selected, action);
        expect(find.byType(BottomSheet), findsNothing);
      });
      final l10n = tester.element(find.text('Test swipe')).l10n;
      await tester.tap(find.text(l10n.swipeActionLabel(action)));
      await tester.pumpAndSettle();
      expect(calls, 1);
      expect(find.byType(BottomSheet), findsNothing);
    });
  }

  testWidgets('Open App waits for an app and dismisses both pickers', (
    tester,
  ) async {
    var calls = 0;
    await showPicker(tester, (context, action, package) {
      calls++;
      expect(action, SwipeAction.openApp);
      expect(package, 'example.reader');
      expect(find.byType(BottomSheet), findsNothing);
    });
    await tester.tap(find.text('Open App'));
    await tester.pumpAndSettle();
    expect(calls, 0);
    expect(find.text('Test swipe'), findsNothing);
    await tester.enterText(find.byType(TextField), 'Read');
    await tester.pump();
    await tester.tap(find.text('Reader'));
    await tester.pumpAndSettle();
    expect(calls, 1);
    expect(find.byType(BottomSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('cancelling the app picker does not choose a gesture', (
    tester,
  ) async {
    var calls = 0;
    await showPicker(tester, (_, _, _) => calls++);
    await tester.tap(find.text('Open App'));
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byType(TextField))).pop();
    await tester.pumpAndSettle();
    expect(calls, 0);
    expect(find.byType(BottomSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('gesture choices survive restart and do not prompt again', () async {
    final notifier = container.read(swipeGestureProvider.notifier);
    // Selecting before initialization finishes must still persist the choice.
    await notifier.setSwipeUp(
      SwipeAction.openApp,
      appPackage: 'example.reader',
    );
    await notifier.setSwipeDown(SwipeAction.none);
    container.invalidate(swipeGestureProvider);
    await container.read(swipeGestureProvider.notifier).ready;
    final state = container.read(swipeGestureProvider);
    expect(state.swipeUp, SwipeAction.openApp);
    expect(state.swipeUpApp, 'example.reader');
    expect(state.swipeDown, SwipeAction.none);
    expect(state.hasPromptedSwipeUp, isTrue);
    expect(state.hasPromptedSwipeDown, isTrue);

    await container
        .read(swipeGestureProvider.notifier)
        .setSwipeUp(SwipeAction.quickAccess);
    expect(container.read(swipeGestureProvider).swipeUpApp, isNull);
    expect(Hive.box('settings').containsKey('swipe_up_app'), isFalse);
  });
}
