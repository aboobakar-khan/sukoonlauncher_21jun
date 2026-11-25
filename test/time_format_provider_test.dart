import 'dart:io';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/providers/time_format_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late Box settings;
  final notifiers = <TimeFormatNotifier>[];

  TimeFormat getSystemFormat() =>
      PlatformDispatcher.instance.alwaysUse24HourFormat
      ? TimeFormat.hour24
      : TimeFormat.hour12;

  Future<TimeFormatNotifier> loadNotifier() async {
    final notifier = TimeFormatNotifier();
    notifiers.add(notifier);
    // The settings box is already open. A real event-loop turn lets the
    // notifier finish its asynchronous restore before assertions/disposal.
    await Future<void>.delayed(Duration.zero);
    return notifier;
  }

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-time-format-');
    Hive.init(directory.path);
    settings = await Hive.openBox('settings');
  });

  tearDown(() async {
    for (final notifier in notifiers) {
      notifier.dispose();
    }
    notifiers.clear();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('first load follows the actual system time convention', () async {
    final notifier = TimeFormatNotifier();
    notifiers.add(notifier);
    expect(notifier.state, getSystemFormat());
    await Future<void>.delayed(Duration.zero);
    expect(notifier.state, getSystemFormat());
    // Merely loading the default must not turn it into an explicit setting.
    expect(settings.containsKey('timeFormat'), isFalse);
  });

  for (final format in TimeFormat.values) {
    test(
      'saved ${format.name} restores instead of the system default',
      () async {
        await settings.put('timeFormat', format.name);
        final notifier = await loadNotifier();
        expect(notifier.state, format);
        expect(settings.get('timeFormat'), format.name);
      },
    );
  }

  for (final invalid in <Object>['unknown-format', 24]) {
    test('invalid saved format $invalid falls back safely', () async {
      await settings.put('timeFormat', invalid);
      final notifier = await loadNotifier();
      expect(notifier.state, getSystemFormat());
      // Reading a corrupt/unknown value must not rewrite stored user data.
      expect(settings.get('timeFormat'), invalid);
    });
  }

  for (final format in TimeFormat.values) {
    test('setting ${format.name} survives a closed-box reload', () async {
      await settings.put('unrelated_setting', 'preserve');
      final notifier = await loadNotifier();
      await notifier.setTimeFormat(format);
      expect(notifier.state, format);
      expect(settings.get('timeFormat'), format.name);
      notifier.dispose();
      notifiers.remove(notifier);

      // Reopen the actual temporary Hive file so a notifier cannot pass by
      // retaining only its in-memory state or an already-open box cache.
      await settings.close();
      settings = await Hive.openBox('settings');
      final restored = await loadNotifier();
      expect(restored.state, format);
      expect(settings.get('unrelated_setting'), 'preserve');
    });
  }
}
