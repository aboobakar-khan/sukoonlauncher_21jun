import 'dart:io';

import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/features/prayer_alarm/services/prayer_alarm_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('uses the next date’s actual time across a year boundary', () {
    final now = DateTime(2026, 12, 31, 12);
    final next = PrayerAlarmService.nextOccurrence(now, '05:41', '05:42', now);
    expect(next?.at, DateTime(2027, 1, 1, 5, 42));
    expect(PrayerAlarmService.nextOccurrence(now, '05:41', null, now), isNull);
    expect(PrayerAlarmService.nextOccurrence(now, '24:12', '00:99', now), isNull);
  });

  test('prayer rescheduling and fasting mode changes use independent alarms', () async {
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    final directory = await Directory.systemTemp.createTemp('sukoon-alarms');
    Hive.init(directory.path);
    final pending = await Hive.openBox('prayer_pending_alarms');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const native = MethodChannel('com.sukoon.launcher/alarm_activity');
    const permissions = MethodChannel('flutter.baseflow.com/permissions/methods');
    const notifications = MethodChannel('dexterous.com/flutter/local_notifications');
    final nativeAlarms = <String>{};
    final dartAlarms = <int>{};
    var dispatcherStarts = 0;
    messenger.setMockMethodCallHandler(permissions, (_) async => 1);
    messenger.setMockMethodCallHandler(notifications, (_) async => true);
    messenger.setMockMethodCallHandler(native, (call) async {
      final name = call.arguments['prayerName'] as String;
      if (call.method == 'scheduleNativeAlarm') nativeAlarms.add(name);
      if (call.method == 'cancelNativeAlarm') nativeAlarms.remove(name);
      return true;
    });
    messenger.setMockMethodCallHandler(AndroidAlarmManager.channel, (call) async {
      switch (call.method) {
        case 'AlarmService.start':
          dispatcherStarts++;
        case 'Alarm.oneShotAt':
          expect(dispatcherStarts, 1);
          dartAlarms.add(call.arguments[0] as int);
        case 'Alarm.cancel':
          dartAlarms.remove(call.arguments[0] as int);
      }
      return true;
    });
    addTearDown(() async {
      for (final channel in [native, permissions, notifications, AndroidAlarmManager.channel]) {
        messenger.setMockMethodCallHandler(channel, null);
      }
      await Hive.close();
      await directory.delete(recursive: true);
    });

    final tomorrow = DateTime.now().add(const Duration(days: 1));
    await PrayerAlarmService.scheduleFastingAlarm(
      label: 'Iftar', alarmTime: tomorrow, alarmId: 1011, notifType: 'adhan',
    );
    expect(dispatcherStarts, 0);
    await PrayerAlarmService.scheduleDailyAlarms(
      prayerTimes: {'Fajr': '25:70', 'Dhuhr': 'invalid'},
      enabledPrayers: {}, date: tomorrow,
    );
    expect(dispatcherStarts, 0);
    expect(nativeAlarms, {'Iftar'});

    await PrayerAlarmService.scheduleFastingAlarm(
      label: 'Suhoor', alarmTime: tomorrow, alarmId: 1010, notifType: 'notify',
    );
    await PrayerAlarmService.scheduleDailyAlarms(
      prayerTimes: {'Fajr': '06:00', 'Sunrise': '07:00'},
      enabledPrayers: {}, date: tomorrow,
    );
    expect(dispatcherStarts, 1);
    expect(dartAlarms, {1000, 1010, 1012});
    expect(pending.get('1010')['prayer'], 'Suhoor');
    expect(nativeAlarms, {'Iftar'});

    await PrayerAlarmService.scheduleFastingAlarm(
      label: 'Iftar', alarmTime: tomorrow, alarmId: 1011, notifType: 'notify',
    );
    expect(nativeAlarms, isEmpty);
    expect(dartAlarms, contains(1011));
    await PrayerAlarmService.scheduleFastingAlarm(
      label: 'Suhoor', alarmTime: tomorrow, alarmId: 1010, notifType: 'adhan',
    );
    expect(nativeAlarms, {'Suhoor'});
    expect(dartAlarms, isNot(contains(1010)));
    await PrayerAlarmService.cancelFastingAlarm('Iftar', 1011);
    expect(pending.containsKey('1011'), isFalse);
    expect(dartAlarms, {1000, 1012});
    expect(nativeAlarms, {'Suhoor'});
  });
}
