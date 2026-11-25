import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../utils/hive_box_manager.dart';
import '../services/native_app_blocker_service.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// 📬 NOTIFICATION FILTER — Curated notification feed inside the launcher
//
// Psychology-informed design:
//  • Users choose WHICH apps' notifications appear → restores control
//  • Notifications grouped by app with smart deduplication
//  • "Digest mode" batches non-urgent notifications → reduces dopamine hits
//  • Quiet hours support → aligns with prayer/focus times
//  • Shows notification count badge BUT no sound/vibration → awareness not
//    interruption
//
// Battery efficiency:
//  • NotificationListenerService is system-managed (zero polling)
//  • Notifications cached in-memory on Kotlin side, Flutter pulls on demand
//  • No background Flutter isolate — all native
//  • Only wakes Flutter via MethodChannel when user views notification feed
// ═══════════════════════════════════════════════════════════════════════════════

/// Single notification entry captured from Android NotificationListenerService
class CapturedNotification {
  final String key; // Android notification key (for dismissal)
  final String packageName;
  final String appName;
  final String title;
  final String text;
  final DateTime postedAt;
  final bool isOngoing; // Ongoing (media player, etc.) — don't clear
  final bool wasSuppressed; // Was this notification suppressed by our filter?

  const CapturedNotification({
    required this.key,
    required this.packageName,
    required this.appName,
    required this.title,
    required this.text,
    required this.postedAt,
    this.isOngoing = false,
    this.wasSuppressed = false,
  });

  factory CapturedNotification.fromMap(Map<String, dynamic> map) {
    return CapturedNotification(
      key: map['key'] as String? ?? '',
      packageName: map['packageName'] as String? ?? '',
      appName: map['appName'] as String? ?? '',
      title: map['title'] as String? ?? '',
      text: map['text'] as String? ?? '',
      postedAt: DateTime.fromMillisecondsSinceEpoch(
        (map['postedAt'] as int?) ?? DateTime.now().millisecondsSinceEpoch,
      ),
      isOngoing: map['isOngoing'] as bool? ?? false,
      wasSuppressed: map['wasSuppressed'] as bool? ?? false,
    );
  }
}

/// Group of notifications from the same app
class NotificationGroup {
  final String packageName;
  final String appName;
  final List<CapturedNotification> notifications;

  const NotificationGroup({
    required this.packageName,
    required this.appName,
    required this.notifications,
  });

  int get count => notifications.length;
  DateTime get latestTime => notifications.isEmpty
      ? DateTime.now()
      : notifications
            .map((n) => n.postedAt)
            .reduce((a, b) => a.isAfter(b) ? a : b);
}

// ─────────────────────────────────────────────────────────────────────────────
// State
// ─────────────────────────────────────────────────────────────────────────────

class NotificationFilterState {
  final bool featureEnabled; // Master toggle
  final bool hasPermission; // NotificationListener granted
  final Set<String> allowedPackages; // Apps user chose to filter
  final List<CapturedNotification> notifications; // Current notifications
  final bool isLoading;
  final int totalSuppressed; // Lifetime suppressed count

  const NotificationFilterState({
    this.featureEnabled = false,
    this.hasPermission = false,
    this.allowedPackages = const {},
    this.notifications = const [],
    this.isLoading = false,
    this.totalSuppressed = 0,
  });

  NotificationFilterState copyWith({
    bool? featureEnabled,
    bool? hasPermission,
    Set<String>? allowedPackages,
    List<CapturedNotification>? notifications,
    bool clearNotifications = false,
    bool? isLoading,
    int? totalSuppressed,
  }) => NotificationFilterState(
    featureEnabled: featureEnabled ?? this.featureEnabled,
    hasPermission: hasPermission ?? this.hasPermission,
    allowedPackages: allowedPackages ?? this.allowedPackages,
    notifications: clearNotifications
        ? const []
        : (notifications ?? this.notifications),
    isLoading: isLoading ?? this.isLoading,
    totalSuppressed: totalSuppressed ?? this.totalSuppressed,
  );

  /// Notifications that were suppressed by the native filter.
  /// Only shows notifications with `wasSuppressed == true` — these are the ones
  /// the Kotlin service actually cancelled from the system notification bar.
  /// Previously also included `!allowedPackages.contains(n.packageName)` which
  /// caused overcounting: pre-populated active notifications (from onListenerConnected)
  /// from non-allowed apps were counted even though they weren't suppressed.
  List<CapturedNotification> get filteredNotifications {
    if (!featureEnabled) return [];
    return notifications.where((n) => n.wasSuppressed).toList();
  }

  /// Group intercepted notifications by app
  List<NotificationGroup> get groupedNotifications {
    final filtered = filteredNotifications;
    final grouped = <String, List<CapturedNotification>>{};

    for (final n in filtered) {
      grouped.putIfAbsent(n.packageName, () => []).add(n);
    }

    final groups =
        grouped.entries
            .map(
              (e) => NotificationGroup(
                packageName: e.key,
                appName: e.value.first.appName,
                notifications: e.value
                  ..sort((a, b) => b.postedAt.compareTo(a.postedAt)),
              ),
            )
            .toList()
          ..sort((a, b) => b.latestTime.compareTo(a.latestTime));

    return groups;
  }

  /// Total unread count (for badge on home screen)
  int get totalCount => filteredNotifications.length;
}

// ─────────────────────────────────────────────────────────────────────────────
// Notifier
// ─────────────────────────────────────────────────────────────────────────────

class NotificationFilterNotifier extends StateNotifier<NotificationFilterState>
    with WidgetsBindingObserver {
  late final Box _configBox;
  late final Future<void> _ready;
  Future<void> get ready => _ready;
  StreamSubscription<dynamic>? _changes;
  Timer? _syncTimer;
  int _revision = 0;
  static const _channel = EventChannel(
    'com.sukoon.launcher/notification_changes',
  );

  NotificationFilterNotifier() : super(const NotificationFilterState()) {
    WidgetsBinding.instance.addObserver(this);
    _ready = _init();
  }

  // Default productive apps that should be ALLOWED (pass-through) out of the box.
  // Users can toggle them off anytime. These cover the most common work/comms apps.
  static const Set<String> _defaultAllowedPackages = {
    // Messaging & Communication
    'com.whatsapp',
    'com.whatsapp.w4b', // WhatsApp Business
    'com.google.android.gm', // Gmail
    'com.microsoft.office.outlook', // Outlook
    'com.microsoft.teams', // Microsoft Teams
    'com.slack', // Slack
    'com.discord', // Discord
    'org.telegram.messenger', // Telegram
    'com.facebook.orca', // Messenger
    'com.skype.raider', // Skype
    // Productivity
    'com.google.android.calendar', // Google Calendar
    'com.microsoft.teams2',
    'com.google.android.apps.tasks', // Google Tasks
    'com.todoist.android.Todoist', // Todoist
    'com.microsoft.launcher',
    // Phone & SMS (always allow calls/texts)
    'com.android.phone',
    'com.android.mms',
    'com.google.android.dialer',
    'com.samsung.android.messaging',
    'com.google.android.apps.messaging', // Google Messages
  };

  Future<void> _init() async {
    _configBox = await HiveBoxManager.get('notification_filter_config');

    if (!mounted) return;
    final enabled = _configBox.get('featureEnabled') == true;
    final allowedList = _configBox.get('allowedPackages');
    final allowed = allowedList is List
        ? allowedList.whereType<String>().toSet()
        : _defaultAllowedPackages;
    if (allowedList is! List) {
      await _configBox.put('allowedPackages', allowed.toList());
    }

    final hasPermission =
        await NativeAppBlockerService.hasNotificationListenerPermission();
    final totalSuppressed = await NativeAppBlockerService.getTotalSuppressed();
    final rawNotifications = enabled && hasPermission
        ? await NativeAppBlockerService.getCachedNotifications()
        : <Map<String, dynamic>>[];
    final notifications =
        rawNotifications
            .map((item) => CapturedNotification.fromMap(item))
            .toList()
          ..sort((a, b) => b.postedAt.compareTo(a.postedAt));

    if (!mounted) return;
    state = state.copyWith(
      featureEnabled: enabled,
      allowedPackages: allowed,
      hasPermission: hasPermission,
      totalSuppressed: totalSuppressed,
      notifications: notifications,
    );

    // Sync allowed packages to native service on startup
    await NativeAppBlockerService.updateAllowedPackages(
      allowed.toList(),
      enabled: enabled,
    );

    if (mounted) _syncSubscription();
  }

  Future<void> _saveAndSync() async {
    await _configBox.putAll({
      'featureEnabled': state.featureEnabled,
      'allowedPackages': state.allowedPackages.toList(),
    });
    if (!mounted) return;
    await NativeAppBlockerService.updateAllowedPackages(
      state.allowedPackages.toList(),
      enabled: state.featureEnabled,
    );
  }

  /// Check permission status (call when returning from settings)
  Future<void> recheckPermission() async {
    await _ready;
    if (!mounted) return;
    final has =
        await NativeAppBlockerService.hasNotificationListenerPermission();
    if (!mounted) return;
    if (!has) _revision++;
    state = state.copyWith(
      hasPermission: has,
      isLoading: has && state.isLoading,
      clearNotifications: !has,
    );
    _syncSubscription();
    if (has && state.featureEnabled) await refreshNotifications();
  }

  // ── Master toggle ──

  Future<void> setEnabled(bool enabled) async {
    await _ready;
    if (!mounted) return;
    _revision++;
    state = state.copyWith(
      featureEnabled: enabled,
      isLoading: false,
      clearNotifications: !enabled,
    );
    await _saveAndSync();
    if (!mounted) return;
    _syncSubscription();
    if (enabled && state.hasPermission) await refreshNotifications();
  }

  // ── App filter management ──

  Future<void> addAllowedApp(String packageName) =>
      _setAllowed(packageName, true);

  Future<void> removeAllowedApp(String packageName) =>
      _setAllowed(packageName, false);

  Future<void> toggleApp(String packageName) => _setAllowed(packageName, null);

  Future<void> _setAllowed(String packageName, bool? allowed) async {
    await _ready;
    if (!mounted) return;
    final updated = Set<String>.of(state.allowedPackages);
    if (allowed ?? !updated.contains(packageName)) {
      updated.add(packageName);
    } else {
      updated.remove(packageName);
    }
    state = state.copyWith(allowedPackages: updated);
    await _saveAndSync();
    await refreshNotifications();
  }

  // ── Notification data ──

  /// Pull latest notifications from native service
  Future<void> refreshNotifications() async {
    await _ready;
    if (!mounted || !state.featureEnabled || !state.hasPermission) return;

    final revision = ++_revision;
    if (state.notifications.isEmpty) state = state.copyWith(isLoading: true);
    try {
      final rawList = await NativeAppBlockerService.getCachedNotifications();
      final totalSuppressed =
          await NativeAppBlockerService.getTotalSuppressed();
      final notifications =
          rawList.map((m) => CapturedNotification.fromMap(m)).toList()
            ..sort((a, b) => b.postedAt.compareTo(a.postedAt));

      if (!mounted || revision != _revision) return;
      state = state.copyWith(
        notifications: notifications,
        isLoading: false,
        totalSuppressed: totalSuppressed,
      );
    } catch (_) {
      if (mounted && revision == _revision) {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  /// Dismiss a single notification
  Future<void> dismissNotification(String key) async {
    final cleared = await NativeAppBlockerService.clearNotification(key);
    if (!mounted || !cleared) return;
    _revision++;
    state = state.copyWith(
      isLoading: false,
      notifications: state.notifications.where((n) => n.key != key).toList(),
    );
  }

  /// Dismiss all notifications
  Future<void> dismissAll() async {
    final cleared = await NativeAppBlockerService.clearAllNotifications();
    if (!mounted || !cleared) return;
    _revision++;
    state = state.copyWith(notifications: [], isLoading: false);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && this.state.featureEnabled) {
      recheckPermission();
    } else {
      _syncSubscription();
    }
  }

  void _syncSubscription() {
    final active =
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    if (active && state.featureEnabled && state.hasPermission) {
      _changes ??= _channel.receiveBroadcastStream().listen((_) {
        _syncTimer ??= Timer(const Duration(milliseconds: 300), () {
          _syncTimer = null;
          refreshNotifications();
        });
      });
    } else {
      _changes?.cancel();
      _changes = null;
      _syncTimer?.cancel();
      _syncTimer = null;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _changes?.cancel();
    _syncTimer?.cancel();
    super.dispose();
  }
}

final notificationFilterProvider =
    StateNotifierProvider<NotificationFilterNotifier, NotificationFilterState>(
      (ref) => NotificationFilterNotifier(),
    );
