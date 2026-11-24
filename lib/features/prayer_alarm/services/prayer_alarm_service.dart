import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../l10n/l10n.dart';
import '../../../utils/hive_box_manager.dart';
import '../models/prayer_alarm_config.dart';

// ─────────────────────────────────────────────────────
// TOP-LEVEL alarm callback (MUST be top-level for AOT)
// ─────────────────────────────────────────────────────

/// Called by AndroidAlarmManager in a background isolate.
/// MUST be a top-level function, NOT a static class method.
///
/// Behaviour by alarm mode:
///  'notify'       → shows a banner notification (no sound, no wake screen)
///  'adhan'        → native AlarmBroadcastReceiver handles notification + adhan audio
///  'off'          → never scheduled, so this never fires.
@pragma('vm:entry-point')
Future<void> prayerAlarmCallback(int alarmId) async {
  // In isolate — re-init Hive
  try {
    await Hive.initFlutter();
  } catch (_) {}

  Box? box;
  try {
    box = await Hive.openBox('prayer_pending_alarms');
  } catch (_) {
    // Can't read box — fire a plain notification as last resort
    await PrayerAlarmService._showPrayerNotification('Prayer', 'notify');
    return;
  }

  // Look up the prayer name AND notifType by the alarm ID
  String prayerName = 'Prayer';
  String notifType = 'notify';
  final data = box.get(alarmId.toString());
  if (data is Map) {
    prayerName = data['prayer'] as String? ?? 'Prayer';
    notifType = data['notifType'] as String? ?? 'notify';
  } else {
    // Fallback: derive from alarm ID
    const idToPrayer = {
      1000: 'Fajr',
      1001: 'Dhuhr',
      1002: 'Asr',
      1003: 'Maghrib',
      1004: 'Isha',
      1005: 'Fajr',
      1006: 'Dhuhr',
      1007: 'Asr',
      1008: 'Maghrib',
      1009: 'Isha',
      1010: 'Suhoor',
      1011: 'Iftar',
      1012: 'Sunrise',
    };
    prayerName = idToPrayer[alarmId] ?? 'Prayer';
  }

  // 'adhan' is handled by the native AlarmBroadcastReceiver.
  // This Flutter callback is ONLY scheduled for 'notify' mode.
  if (notifType == 'adhan') return;

  // 'notify' → show a system-sound notification banner.
  await PrayerAlarmService._showPrayerNotification(prayerName, notifType);
}

/// Prayer alarm scheduling + notification service.
///
/// Design:
/// 1. Uses AndroidAlarmManager for exact background wakeup.
/// 2. Uses flutter_local_notifications for heads-up alarm notification.
/// 3. Notification tap opens the prayer alarm screen via Navigator payload.
/// 4. No persistent background service — only 5 exact alarms per day.
///
/// Battery impact: ~3-5% daily (same as Google Calendar reminders).
class PrayerAlarmService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  /// Channel to communicate with native AlarmBroadcastReceiver scheduling.
  static const _alarmActivityChannel =
      MethodChannel('com.sukoon.launcher/alarm_activity');

  static bool _initialized = false;

  /// Guard: recently dismissed prayers won't re-fire.
  /// Maps prayer name → dismissal timestamp.
  static final Map<String, DateTime> _recentlyDismissed = {};

  // ── Initialization ──────────────────────────────────

  static Future<void> initialize() async {
    if (_initialized) return;

    // Initialize local notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    final l10n = await loadSavedLocalizations();

    // Channel 1: 'prayer_reminder' — notify mode: system sound banner
    final reminderChannel = AndroidNotificationChannel(
      'prayer_reminder',
      l10n.notifChannelPrayerReminderName,
      description: l10n.notifChannelPrayerReminderDesc,
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
      showBadge: true,
    );

    // Channel 2: 'prayer_adhan' — adhan mode: plays adhan mp3 from res/raw
    // Sound URI references android/app/src/main/res/raw/adhan_madinah.mp3
    final adhanChannel = AndroidNotificationChannel(
      'prayer_adhan',
      l10n.notifChannelPrayerAdhanName,
      description: l10n.notifChannelPrayerAdhanDesc,
      importance: Importance.high,
      playSound: true,
      sound: UriAndroidNotificationSound('android.resource://com.sukoon.launcher/raw/adhan_madinah'),
      enableVibration: true,
      showBadge: true,
    );

    // Channel 2 only — no prayer_alarm fullscreen channel needed.

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.createNotificationChannel(reminderChannel);
    await androidPlugin?.createNotificationChannel(adhanChannel);

    _initialized = true;
  }


  // Starting this plugin creates a second Flutter engine. Register its
  // dispatcher before scheduling Dart callbacks, and retry failed starts.
  static Future<void>? _dispatcher;
  static Future<void> _ensureDispatcher() => _dispatcher ??= _startDispatcher();

  static Future<void> _startDispatcher() async {
    try {
      if (!await AndroidAlarmManager.initialize()) {
        throw StateError('Unable to register prayer alarm callback');
      }
    } catch (_) {
      _dispatcher = null;
      rethrow;
    }
  }

  // ── Schedule alarms ─────────────────────────────────

  /// Schedule all prayer alarms for a given day.
  ///
  /// Alarm paths based on per-prayer mode:
  ///
  ///  'notify'      → Flutter AndroidAlarmManager only.
  ///                  Silent banner notification. Does NOT wake the screen.
  ///
  ///  'adhan'       → Native AlarmManager → AlarmBroadcastReceiver.
  ///                  Notification + adhan audio playback.
  ///
  ///  'off'         → Nothing is scheduled.
  static ({DateTime at, String time})? nextOccurrence(DateTime day, String today, String? tomorrow, DateTime now) {
    for (final (offset, time) in [today, tomorrow].indexed) {
      if (time == null) continue;
      final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(time);
      if (match == null) continue;
      final hour = int.parse(match[1]!);
      final minute = int.parse(match[2]!);
      if (hour > 23 || minute > 59) continue;
      final at = DateTime(day.year, day.month, day.day + offset, hour, minute);
      if (at.isAfter(now)) return (at: at, time: time);
    }
    return null;
  }

  static Future<void> scheduleDailyAlarms({
    required Map<String, String> prayerTimes,
    Map<String, String> nextDayTimes = const {},
    required Map<String, bool> enabledPrayers,
    required DateTime date,
    PrayerReminderSettings? reminderSettings,
  }) async {
    // Verify permissions before scheduling
    final notifGranted = await Permission.notification.isGranted;
    final exactAlarm = await canScheduleExactAlarms();
    if (!notifGranted || !exactAlarm) {
      debugPrint('PrayerAlarmService: Missing permissions, skipping schedule');
      return;
    }

    final now = DateTime.now();
    final upcoming = <({String prayerName, String timeStr, String notifType, DateTime alarmTime})>[];
    for (final entry in prayerTimes.entries) {
      final prayerName = entry.key;
      final timeStr = entry.value;
      final enabled = enabledPrayers[prayerName] ?? true;

      if (!enabled) continue;

      // Check per-prayer alarm mode — skip if off
      final notifType = reminderSettings?.notifTypeFor(prayerName) ?? 'notify';
      if (notifType != 'notify' && notifType != 'adhan') continue;

      final next = nextOccurrence(date, timeStr, nextDayTimes[prayerName], now);
      if (next == null) continue;
      upcoming.add((prayerName: prayerName, timeStr: next.time, notifType: notifType, alarmTime: next.at));
    }

    if (upcoming.any((alarm) => alarm.notifType == 'notify')) await _ensureDispatcher();
    await cancelAllAlarms(includeFasting: false);
    for (final (:prayerName, :timeStr, :notifType, :alarmTime) in upcoming) {
      final alarmId = _alarmIdForPrayer(prayerName);

      if (notifType == 'notify') {
        // ── NOTIFY PATH ─────────────────────────────────────────────────────
        // Flutter AlarmManager → prayerAlarmCallback → system-sound notification.
        await _storePendingAlarm(alarmId, prayerName, timeStr, notifType: notifType);

        await AndroidAlarmManager.oneShotAt(
          alarmTime,
          alarmId,
          prayerAlarmCallback,
          exact: true,
          wakeup: true,
          allowWhileIdle: true,
          rescheduleOnReboot: true,
        );
      } else if (notifType == 'adhan') {
        // ── ADHAN PATH ──────────────────────────────────────────────────
        // Goes through the native AlarmBroadcastReceiver which runs even
        // from Doze mode. Shows notification + MediaPlayer adhan at ALARM stream.
        await _storePendingAlarm(alarmId, prayerName, timeStr, notifType: notifType);

        try {
          await _alarmActivityChannel.invokeMethod('scheduleNativeAlarm', {
            'prayerName': prayerName,
            'triggerAtMillis': alarmTime.millisecondsSinceEpoch,
            'notifType': notifType,
          });
        } catch (e) {
          debugPrint('Warning: Could not schedule native alarm for $prayerName: $e');
        }
      }
    }
  }

  /// Schedule a snooze alarm (re-notify after N minutes).
  ///
  /// [notifType] determines the path — same rules as [scheduleDailyAlarms]:
  ///  'notify'  → Flutter callback only (banner notification)
  ///  'adhan'   → Native AlarmManager (notification + adhan audio)
  static Future<void> scheduleSnooze({
    required String prayerName,
    required int minutes,
    String notifType = 'adhan',
  }) async {
    final snoozeTime = DateTime.now().add(Duration(minutes: minutes));
    final alarmId = _alarmIdForPrayer('${prayerName}_snooze');

    await _storePendingAlarm(alarmId, prayerName, '', notifType: notifType);

    if (notifType == 'notify') {
      // Banner notification path
      await _ensureDispatcher();
      await AndroidAlarmManager.oneShotAt(
        snoozeTime,
        alarmId,
        prayerAlarmCallback,
        exact: true,
        wakeup: true,
        allowWhileIdle: true,
      );
    } else {
      // 'adhan' alarm path — native AlarmBroadcastReceiver
      try {
        await _alarmActivityChannel.invokeMethod('scheduleNativeAlarm', {
          'prayerName': prayerName,
          'triggerAtMillis': snoozeTime.millisecondsSinceEpoch,
          'notifType': notifType,
        });
      } catch (e) {
        debugPrint('Warning: Could not schedule native snooze alarm: $e');
      }
    }
  }

  /// Cancel all scheduled prayer alarms.
  static Future<void> cancelAllAlarms({bool includeFasting = true}) async {
    final ids = [
      for (var i = 1000; i < 1010; i++) i,
      _alarmIdForPrayer('Sunrise'),
      if (includeFasting) ...[1010, 1011],
    ];
    Box? box;
    try {
      box = await HiveBoxManager.get('prayer_pending_alarms');
      // Previous versions stored Sunrise under a computed alarm ID.
      for (final entry in box.toMap().entries) {
        final data = entry.value;
        final id = int.tryParse(entry.key.toString());
        if (data is Map && data['prayer'] == 'Sunrise' && id != null && !ids.contains(id)) {
          ids.add(id);
        }
      }
    } catch (error) {
      debugPrint('Could not read pending alarm data: $error');
    }
    for (final id in ids) {
      await AndroidAlarmManager.cancel(id);
    }
    final alarmLabels = ['Fajr', 'Sunrise', 'Dhuhr', 'Asr', 'Maghrib', 'Isha',
      if (includeFasting) ...['Suhoor', 'Iftar']];
    for (final label in alarmLabels) {
      try {
        await _alarmActivityChannel.invokeMethod('cancelNativeAlarm', {
          'prayerName': label,
        });
      } catch (_) {}
    }
    await box?.deleteAll(ids.map((id) => id.toString()));
  }

  // ── Fasting alarms (Suhoor / Iftar) ─────────────────

  /// Store fasting alarm info so the background callback can read it.
  static Future<void> storeFastingAlarm(
      int alarmId, String label, DateTime alarmTime) async {
    try {
      final box = await HiveBoxManager.get('prayer_pending_alarms');
      await box.put(alarmId.toString(), {
        'prayer': label,
        'time':
            '${alarmTime.hour.toString().padLeft(2, '0')}:${alarmTime.minute.toString().padLeft(2, '0')}',
      });
    } catch (_) {}
  }

  /// Schedule a Suhoor or Iftar alarm using the same system as prayer alarms.
  /// Uses IDs 1010 (Suhoor) and 1011 (Iftar).
  static Future<void> scheduleFastingAlarm({
    required String label,
    required DateTime alarmTime,
    required int alarmId,
    String notifType = 'adhan',
  }) async {
    if (notifType == 'notify') {
      await _ensureDispatcher();
      await storeFastingAlarm(alarmId, label, alarmTime);
      final scheduled = await AndroidAlarmManager.oneShotAt(
        alarmTime, alarmId, prayerAlarmCallback,
        exact: true, wakeup: true, allowWhileIdle: true, rescheduleOnReboot: true,
      );
      if (!scheduled) throw StateError('Could not schedule $label reminder');
      await _alarmActivityChannel.invokeMethod('cancelNativeAlarm', {'prayerName': label});
    } else if (notifType == 'adhan') {
      await _alarmActivityChannel.invokeMethod('scheduleNativeAlarm', {
        'prayerName': label,
        'triggerAtMillis': alarmTime.millisecondsSinceEpoch,
        'notifType': notifType,
      });
      await AndroidAlarmManager.cancel(alarmId);
    } else {
      throw ArgumentError.value(notifType, 'notifType');
    }
  }

  static Future<void> cancelFastingAlarm(String label, int alarmId) async {
    await _alarmActivityChannel.invokeMethod('cancelNativeAlarm', {'prayerName': label});
    await AndroidAlarmManager.cancel(alarmId);
    final box = await HiveBoxManager.get('prayer_pending_alarms');
    await box.delete(alarmId.toString());
  }

  // ── Show notification ───────────────────────────────

  /// Shows a prayer notification appropriate for the given [notifType].
  ///
  ///  'notify' → silent banner notification, no sound, no full-screen.
  ///
  ///  anything else → safety fallback banner if native was cancelled.
  static Future<void> _showPrayerNotification(
    String prayerName,
    String notifType,
  ) async {
    // Ensure notifications plugin is initialized (in background isolate context)
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    await _notifications.initialize(initSettings);

    // Register the 'prayer_reminder' channel in the background isolate.
    // Only 'notify' mode reaches here — 'adhan' is handled
    // entirely by the native AlarmBroadcastReceiver (MediaPlayer at alarm stream).
    final l10n = await loadSavedLocalizations();
    final displayPrayer = l10n.prayerName(prayerName);
    final formattedPrayer = l10n.localeName == 'en'
        ? displayPrayer.toUpperCase()
        : displayPrayer;
    final title = l10n.notifPrayerTimeTitle(formattedPrayer);
    final body = _getPrayerMessage(l10n, prayerName);

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(
      AndroidNotificationChannel(
        'prayer_reminder',
        l10n.notifChannelPrayerReminderName,
        description: l10n.notifChannelPrayerReminderDesc,
        importance: Importance.high,
        playSound: true,
        enableVibration: true,
        showBadge: true,
      ),
    );

    // Show a standard system-sound notification banner.
    final androidDetails = AndroidNotificationDetails(
      'prayer_reminder',
      l10n.notifChannelPrayerReminderName,
      channelDescription: l10n.notifChannelPrayerReminderDesc,
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
      visibility: NotificationVisibility.public,
      autoCancel: true,
      ongoing: false,
      playSound: true,        // uses channel default = device notification sound
      sound: null,            // null = channel default sound
      enableVibration: true,
      vibrationPattern: Int64List.fromList([0, 500, 200, 500]),
      fullScreenIntent: false, // never full-screen from this path
      timeoutAfter: 120000,
      styleInformation: BigTextStyleInformation(
        body,
        contentTitle: title,
        summaryText: l10n.notifTapToDismiss,
      ),
    );

    await _notifications.show(
      _notificationIdForPrayer(prayerName),
      title,
      body,
      NotificationDetails(android: androidDetails),
      payload: prayerName,
    );
  }

  // ── Notification tap → open alarm screen ────────────

  static void _onNotificationTapped(NotificationResponse response) {
    final prayerName = response.payload ?? 'Prayer';

    // Cancel/dismiss the notification when tapped — this stops
    // the adhan sound for the 'adhan' channel (system cancels channel audio).
    _cancelNotificationNative(_notificationIdForPrayer(prayerName));

    // Tapping a 'notify' or 'adhan' notification just dismisses it.
    // The adhan sound stops automatically when the notification is cancelled.
  }

  /// Dismiss the active notification for a prayer and mark as dismissed.
  static Future<void> dismissNotification(String prayerName) async {
    // Mark as recently dismissed
    _recentlyDismissed[prayerName] = DateTime.now();

    // Cancel Flutter notification (ID 2000-2004) via native NotificationManager
    // (bypasses flutter_local_notifications v18 "Missing type parameter" bug)
    await _cancelNotificationNative(_notificationIdForPrayer(prayerName));

    // Cancel native AlarmBroadcastReceiver notification (ID 3000-3004)
    const nativeIds = {
      'Fajr': 3000, 'Dhuhr': 3001, 'Asr': 3002,
      'Maghrib': 3003, 'Isha': 3004, 'Sunrise': 3005, 'Suhoor': 3010, 'Iftar': 3011,
    };
    final nativeId = nativeIds[prayerName];
    if (nativeId != null) {
      await _cancelNotificationNative(nativeId);
    }

    // Clear SharedPrefs so checkNativeAlarmPending doesn't re-fire
    try {
      await _alarmActivityChannel.invokeMethod('clearPendingPrayer');
    } catch (_) {}
  }

  /// Cancel a notification by ID using native Android NotificationManager.
  /// This bypasses the flutter_local_notifications v18 bug entirely.
  static Future<void> _cancelNotificationNative(int notificationId) async {
    try {
      await _alarmActivityChannel.invokeMethod('cancelNotificationById', {
        'notificationId': notificationId,
      });
    } catch (e) {
      // Fallback: try flutter_local_notifications anyway
      try {
        await _notifications.cancel(notificationId);
      } catch (_) {}
    }
  }

  // ── Helpers ─────────────────────────────────────────

  static int _alarmIdForPrayer(String name) {
    const prayerIds = {
      'Fajr': 1000,
      'Dhuhr': 1001,
      'Asr': 1002,
      'Maghrib': 1003,
      'Isha': 1004,
      'Fajr_snooze': 1005,
      'Dhuhr_snooze': 1006,
      'Asr_snooze': 1007,
      'Maghrib_snooze': 1008,
      'Isha_snooze': 1009,
      'Sunrise': 1012,
    };
    return prayerIds[name] ?? (name.hashCode.abs() % 500 + 1000);
  }

  static int _notificationIdForPrayer(String name) {
    const ids = {
      'Fajr': 2000,
      'Dhuhr': 2001,
      'Asr': 2002,
      'Maghrib': 2003,
      'Isha': 2004,
      'Suhoor': 2010,
      'Iftar': 2011,
      'Sunrise': 2012,
    };
    return ids[name] ?? 2000;
  }

  static Future<void> _storePendingAlarm(
    int alarmId,
    String prayerName,
    String time, {
    String notifType = 'notify',
  }) async {
    try {
      final box = await HiveBoxManager.get('prayer_pending_alarms');
      await box.put(alarmId.toString(), {
        'prayer': prayerName,
        'time': time,
        'notifType': notifType,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (_) {}
  }

  static String _getPrayerMessage(AppLocalizations l10n, String prayerName) {
    switch (prayerName) {
      case 'Fajr':
        return l10n.notifPrayerMsgFajr;
      case 'Dhuhr':
        return l10n.notifPrayerMsgDhuhr;
      case 'Asr':
        return l10n.notifPrayerMsgAsr;
      case 'Maghrib':
        return l10n.notifPrayerMsgMaghrib;
      case 'Isha':
        return l10n.notifPrayerMsgIsha;
      default:
        return l10n.notifPrayerMsgGeneric(l10n.prayerName(prayerName));
    }
  }

  /// Request notification permission (Android 13+).
  static Future<bool> requestNotificationPermission() async {
    final android = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return true;

    final granted = await android.requestNotificationsPermission();
    return granted ?? false;
  }

  /// Check if exact alarms are permitted (Android 12+).
  static Future<bool> canScheduleExactAlarms() async {
    final android = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return true;
    return await android.canScheduleExactNotifications() ?? true;
  }

  /// Open battery optimization settings directly for this app.
  /// Uses native intent ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS.
  static Future<void> openBatterySettings() async {
    try {
      await _alarmActivityChannel.invokeMethod('openBatterySettings');
    } catch (_) {
      // Fallback: try permission_handler
      try {
        await openAppSettings();
      } catch (_) {}
    }
  }


  // ── Test / Preview helpers ──────────────────────────────────────────

  /// Show an instant preview notification banner for the given prayer.
  /// Uses the standard notification channel — no sound or full-screen.
  static Future<void> showPreviewNotification(String prayerName) async {
    await initialize();
    final l10n = await loadSavedLocalizations();
    final displayPrayer = l10n.prayerName(prayerName);
    final title = l10n.notifPrayerPreviewTitle(displayPrayer);
    final body = _getPrayerMessage(l10n, prayerName);

    final channel = AndroidNotificationChannel(
      'prayer_alarm_preview',
      l10n.notifChannelPrayerPreviewName,
      description: l10n.notifChannelPrayerPreviewDesc,
      importance: Importance.high,
    );

    final android = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(channel);

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        importance: Importance.high,
        priority: Priority.high,
        playSound: true,
        category: AndroidNotificationCategory.reminder,
        styleInformation: BigTextStyleInformation(
          body,
          contentTitle: title,
        ),
      ),
    );

    // Use unique ID based on timestamp to avoid overwriting
    await _notifications.show(
      99900 + DateTime.now().millisecondsSinceEpoch % 100,
      title,
      body,
      details,
    );
  }

  /// Schedule a test alarm at a custom time using native AlarmManager.
  /// Returns true if successful.
  static Future<bool> scheduleTestAlarm({
    required String prayerName,
    required DateTime triggerAt,
  }) async {
    try {
      final millis = triggerAt.millisecondsSinceEpoch;
      await _alarmActivityChannel.invokeMethod('scheduleNativeAlarm', {
        'prayerName': prayerName,
        'triggerAtMillis': millis,
      });
      debugPrint('⏰ Test alarm scheduled at $triggerAt');
      return true;
    } catch (e) {
      debugPrint('❌ Test alarm scheduling failed: $e');
      return false;
    }
  }
}
