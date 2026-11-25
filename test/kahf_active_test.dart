import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/l10n/kahf_reminders.dart';
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/providers/zen_mode_provider.dart';
import 'package:sukoon_launcher/screens/zen_mode_active_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  final nativeCalls = <MethodCall>[];
  const blocker = MethodChannel('com.sukoon.launcher/app_blocker');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('kahf-active-');
    Hive.init(directory.path);
    await Hive.openBox('zen_mode_box');
    nativeCalls.clear();
    messenger.setMockMethodCallHandler(blocker, (call) async {
      nativeCalls.add(call);
      return true;
    });
    for (final channel in [
      'xyz.luan/audioplayers.global',
      'xyz.luan/audioplayers.global/events',
    ]) {
      messenger.setMockMethodCallHandler(
        MethodChannel(channel),
        (_) async => null,
      );
    }
    messenger.setMockMethodCallHandler(
      const MethodChannel('xyz.luan/audioplayers'),
      (call) async {
        if (call.method == 'create') {
          final id = call.arguments['playerId'];
          messenger.setMockMethodCallHandler(
            MethodChannel('xyz.luan/audioplayers/events/$id'),
            (_) async => null,
          );
        }
        return null;
      },
    );
  });
  tearDown(() async {
    messenger.setMockMethodCallHandler(blocker, null);
    await Hive.close();
    await directory.delete(recursive: true);
  });

  testWidgets(
    'active session blocks back and bottom swipe and re-enforces on resume',
    (tester) async {
      final notifier = await _pumpSession(tester);
      expect(find.byType(ZenModeActiveScreen), findsOneWidget);
      final navigator = Navigator.of(
        tester.element(find.byType(ZenModeActiveScreen)),
      );
      expect(await navigator.maybePop(), isTrue);
      await tester.pump();
      expect(find.byType(ZenModeActiveScreen), findsOneWidget);
      await tester.flingFrom(
        const Offset(160, 710),
        const Offset(0, -300),
        1200,
      );
      await tester.pump(const Duration(milliseconds: 350));
      expect(notifier.state.isLocked, isTrue);
      expect(find.byType(ZenModeActiveScreen), findsOneWidget);
      final previous = nativeCalls
          .where((c) => c.method == 'enableZenLockScreen')
          .length;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(
        nativeCalls.where((c) => c.method == 'enableZenLockScreen').length,
        greaterThan(previous),
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'deadline completion releases the route even with the sound dialog open',
    (tester) async {
      final notifier = await _pumpSession(tester);
      final l10n = tester.element(find.byType(ZenModeActiveScreen)).l10n;
      await tester.tap(find.text(l10n.zenAmbientSoundOff));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(SimpleDialog), findsOneWidget);
      notifier.expire();
      // Complete the real Hive write outside the widget test's fake I/O zone.
      await tester.runAsync(notifier.endZenMode);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(notifier.state.isActive, isFalse);
      expect(find.byType(ZenModeActiveScreen), findsNothing);
      expect(find.byType(SimpleDialog), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'all reminders rotate once at a calm cadence on a narrow Arabic screen',
    (tester) async {
      await _pumpSession(tester, locale: const Locale('ar'), scale: 1.4);
      final reminders = kahfReminders(
        tester.element(find.byType(ZenModeActiveScreen)).l10n,
      );
      expect(reminders, hasLength(50));
      String visibleReminder() => reminders.singleWhere(
        (text) => find.text(text).evaluate().isNotEmpty,
      );
      final first = visibleReminder();
      await tester.pump(const Duration(seconds: 8));
      expect(visibleReminder(), first);
      final seen = <String>{first};
      await tester.pump(const Duration(seconds: 22));
      await tester.pump(const Duration(milliseconds: 650));
      seen.add(visibleReminder());
      for (var i = 2; i < 50; i++) {
        await tester.pump(const Duration(milliseconds: 29350));
        await tester.pump(const Duration(milliseconds: 650));
        seen.add(visibleReminder());
        expect(tester.takeException(), isNull);
      }
      expect(seen, hasLength(50));
      final last = visibleReminder();
      await tester.pump(const Duration(milliseconds: 29350));
      await tester.pump(const Duration(milliseconds: 650));
      expect(visibleReminder(), isNot(last));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}

Future<_TestZenModeNotifier> _pumpSession(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double scale = 1,
}) async {
  tester.view.physicalSize = const Size(320, 720);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late _TestZenModeNotifier notifier;
  await tester.runAsync(() async {
    notifier = _TestZenModeNotifier();
    await notifier.ready;
    await notifier.startZenMode(60);
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: [zenModeProvider.overrideWith((ref) => notifier)],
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
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ZenModeActiveScreen(),
              ),
            ),
            child: const Text('Start'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Start'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  return notifier;
}

class _TestZenModeNotifier extends ZenModeNotifier {
  void expire() {
    state = state.copyWith(
      startTime: DateTime.now().subtract(
        Duration(minutes: state.durationMinutes, seconds: 1),
      ),
    );
  }
}
