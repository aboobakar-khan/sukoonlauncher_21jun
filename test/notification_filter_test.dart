import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/providers/notification_filter_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.sukoon.launcher/notification_filter');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Box config;
  late ProviderContainer container;

  setUp(() async {
    final directory = await Directory.systemTemp.createTemp(
      'sukoon-notifications',
    );
    Hive.init(directory.path);
    config = await Hive.openBox('notification_filter_config');
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      messenger.setMockMethodCallHandler(channel, null);
      await Hive.close();
      await directory.delete(recursive: true);
    });
  });

  test(
    'an empty allowlist survives startup and a toggle during restoration',
    () async {
      await config.put('allowedPackages', <String>[]);
      final permission = Completer<bool>();
      final updates = <Map>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'hasPermission') return permission.future;
        if (call.method == 'getTotalSuppressed') return 0;
        if (call.method == 'updateAllowedPackages') {
          updates.add(call.arguments as Map);
        }
        return true;
      });

      final notifier = container.read(notificationFilterProvider.notifier);
      final toggled = notifier.setEnabled(true);
      permission.complete(false);
      await toggled;

      final state = container.read(notificationFilterProvider);
      expect(state.featureEnabled, isTrue);
      expect(state.allowedPackages, isEmpty);
      expect(config.get('featureEnabled'), isTrue);
      expect(config.get('allowedPackages'), isEmpty);
      expect(updates.map((update) => update['enabled']), [false, true]);
      expect(
        updates.every((update) => (update['packages'] as List).isEmpty),
        isTrue,
      );
    },
  );

  test('a failed Android dismissal leaves the notification visible', () async {
    await config.putAll({
      'featureEnabled': true,
      'allowedPackages': <String>[],
    });
    var clearSucceeds = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'getTotalSuppressed':
          return 1;
        case 'getCachedNotifications':
          return [
            {'key': 'item', 'postedAt': 100, 'wasSuppressed': true},
          ];
        case 'clearAll':
        case 'clearNotification':
          return clearSucceeds;
        default:
          return true;
      }
    });
    const events = MethodChannel('com.sukoon.launcher/notification_changes');
    messenger.setMockMethodCallHandler(events, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(events, null));
    final notifier = container.read(notificationFilterProvider.notifier);
    await notifier.refreshNotifications();
    await notifier.dismissNotification('item');
    await notifier.dismissAll();
    expect(container.read(notificationFilterProvider).totalCount, 1);
    clearSucceeds = true;
    await notifier.dismissNotification('item');
    expect(container.read(notificationFilterProvider).totalCount, 0);
  });

  test(
    'restores the queue count on startup and refreshes it on resume',
    () async {
      await config.putAll({
        'featureEnabled': true,
        'allowedPackages': <String>[],
      });
      var cached = [
        {'key': 'one', 'postedAt': 100, 'wasSuppressed': true},
        {'key': 'two', 'postedAt': 200, 'wasSuppressed': true},
      ];
      messenger.setMockMethodCallHandler(channel, (call) async {
        switch (call.method) {
          case 'hasPermission':
            return true;
          case 'getTotalSuppressed':
            return 8;
          case 'getCachedNotifications':
            return cached;
          default:
            return true;
        }
      });

      final notifier = container.read(notificationFilterProvider.notifier);
      await notifier.ready;
      expect(container.read(notificationFilterProvider).totalCount, 2);
      expect(container.read(notificationFilterProvider).totalSuppressed, 8);

      cached = [cached.last];
      await notifier.recheckPermission();
      expect(container.read(notificationFilterProvider).totalCount, 1);
    },
  );
}
