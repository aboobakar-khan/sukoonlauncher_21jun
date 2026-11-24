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
      final notifier = ZenModeNotifier();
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
      await Future.wait([notifier.endZenMode(), notifier.endZenMode()]);
      expect(calls, [true, false, true, false]);
      expect(notifier.state.sessionsCompleted, 1);
    },
  );
}
