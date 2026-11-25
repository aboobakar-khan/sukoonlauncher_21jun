import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/providers/zen_mode_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'denied activation rolls back and duplicate taps count one session',
    () async {
      final temp = await Directory.systemTemp.createTemp();
      Hive.init(temp.path);
      final notifier = _TestZenModeNotifier();
      await notifier.ready;
      final calls = <bool>[];
      var denied = true;
      const channel = MethodChannel('com.sukoon.launcher/app_blocker');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        final active = call.arguments['active'] as bool;
        calls.add(active);
        if (active && denied) throw PlatformException(code: 'ZEN_ERROR');
        return true;
      });
      addTearDown(() async {
        notifier.dispose();
        messenger.setMockMethodCallHandler(channel, null);
        await Hive.close();
        await temp.delete(recursive: true);
      });
      await expectLater(
        notifier.startZenMode(5),
        throwsA(isA<PlatformException>()),
      );
      expect(notifier.state.isActive, false);
      expect(Hive.box('zen_mode_box').get('isActive'), false);
      denied = false;
      await Future.wait([notifier.startZenMode(5), notifier.startZenMode(5)]);
      final activeCall = calls.length;
      await notifier.endZenMode();
      expect(notifier.state.isActive, isTrue);
      expect(calls, hasLength(activeCall));
      notifier.expire();
      await Future.wait([notifier.endZenMode(), notifier.endZenMode()]);
      expect(calls, [true, false, true, false]);
      expect(notifier.state.sessionsCompleted, 1);
    },
  );

  test(
    'activation passes an absolute deadline and duration cannot change during a session',
    () async {
      final temp = await Directory.systemTemp.createTemp();
      Hive.init(temp.path);
      final notifier = ZenModeNotifier();
      await notifier.ready;
      final calls = <MethodCall>[];
      const channel = MethodChannel('com.sukoon.launcher/app_blocker');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return true;
      });
      addTearDown(() async {
        notifier.dispose();
        messenger.setMockMethodCallHandler(channel, null);
        await Hive.close();
        await temp.delete(recursive: true);
      });
      await notifier.startZenMode(15);
      expect(
        calls.single.arguments['endTimeMillis'],
        notifier.state.endTime!.millisecondsSinceEpoch,
      );
      notifier.setDuration(5);
      expect(notifier.state.durationMinutes, 15);
      expect(notifier.state.isLocked, isTrue);
    },
  );

  for (final missingStart in [false, true]) {
    test(
      'restored ${missingStart ? 'incomplete' : 'expired'} session releases its native lock',
      () async {
        final temp = await Directory.systemTemp.createTemp();
        Hive.init(temp.path);
        final box = await Hive.openBox('zen_mode_box');
        await box.putAll({
          'isActive': true,
          if (!missingStart)
            'startTime': DateTime.now()
                .subtract(const Duration(minutes: 6))
                .millisecondsSinceEpoch,
          'durationMinutes': 5,
        });
        final calls = <MethodCall>[];
        const channel = MethodChannel('com.sukoon.launcher/app_blocker');
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return true;
        });
        final notifier = ZenModeNotifier();
        addTearDown(() async {
          notifier.dispose();
          messenger.setMockMethodCallHandler(channel, null);
          await Hive.close();
          await temp.delete(recursive: true);
        });
        await notifier.ready;
        expect(notifier.state.isActive, isFalse);
        expect(box.get('isActive'), isFalse);
        expect(calls.single.arguments['active'], isFalse);
      },
    );
  }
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
