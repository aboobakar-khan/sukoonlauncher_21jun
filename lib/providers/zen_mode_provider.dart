import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../utils/hive_box_manager.dart';

/// ─────────────────────────────────────────────
/// Zen Mode State
/// ─────────────────────────────────────────────

class ZenModeState {
  final bool isActive;
  final DateTime? startTime;
  final int durationMinutes;
  final int sessionsCompleted;

  ZenModeState({
    this.isActive = false,
    this.startTime,
    this.durationMinutes = 30,
    this.sessionsCompleted = 0,
  });

  ZenModeState copyWith({
    bool? isActive,
    DateTime? startTime,
    int? durationMinutes,
    int? sessionsCompleted,
  }) {
    return ZenModeState(
      isActive: isActive ?? this.isActive,
      startTime: startTime ?? this.startTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      sessionsCompleted: sessionsCompleted ?? this.sessionsCompleted,
    );
  }

  Duration get remainingTime {
    if (!isActive || startTime == null) return Duration.zero;
    final end = startTime!.add(Duration(minutes: durationMinutes));
    final remaining = end.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  bool get hasExpired {
    if (!isActive) return false;
    // Incomplete restored sessions must never leave the phone locked forever.
    if (startTime == null || durationMinutes < 5 || durationMinutes > 775) {
      return true;
    }
    return remainingTime <= Duration.zero;
  }

  bool get isLocked => isActive && !hasExpired;

  DateTime? get endTime => startTime?.add(Duration(minutes: durationMinutes));

  double get progress {
    if (!isActive || startTime == null) return 0.0;
    final elapsed = DateTime.now().difference(startTime!);
    final total = Duration(minutes: durationMinutes);
    return (elapsed.inSeconds / total.inSeconds).clamp(0.0, 1.0);
  }

  String get remainingFormatted {
    final r = remainingTime;
    final m = r.inMinutes;
    final s = r.inSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}

/// ─────────────────────────────────────────────
/// Zen Mode Provider
/// ─────────────────────────────────────────────

class ZenModeNotifier extends StateNotifier<ZenModeState> {
  ZenModeNotifier() : super(ZenModeState()) {
    ready = _init();
  }

  static const _boxName = 'zen_mode_box';
  static const _blockerChannel = MethodChannel(
    'com.sukoon.launcher/app_blocker',
  );

  late final Future<void> ready;
  Box? _box;
  Timer? _autoEndTimer;

  /// Schedule a periodic checker that auto-ends zen mode when expired.
  /// This is the safety net for cases where:
  ///  1. App was killed/restarted while zen was active
  ///  2. ZenModeActiveScreen was disposed without proper cleanup
  ///  3. User switches away and the active screen timer doesn't fire
  ///
  /// Only runs while zen mode is active — no battery waste otherwise.
  void _scheduleAutoEndTimer() {
    _autoEndTimer?.cancel();
    if (state.isActive) {
      _autoEndTimer = Timer.periodic(const Duration(seconds: 10), (_) {
        if (state.isActive && state.hasExpired) {
          endZenMode();
        } else if (!state.isActive) {
          // Zen ended (e.g. from active screen) — stop the timer
          _autoEndTimer?.cancel();
          _autoEndTimer = null;
        }
      });
    } else {
      _autoEndTimer = null;
    }
  }

  @override
  void dispose() {
    _autoEndTimer?.cancel();
    super.dispose();
  }

  Future<void> _init() async {
    _box = await HiveBoxManager.get(_boxName);
    if (!mounted) return;

    final isActive = _box!.get('isActive', defaultValue: false) as bool;
    final startMillis = _box!.get('startTime') as int?;
    final duration = _box!.get('durationMinutes', defaultValue: 30) as int;
    final sessions = _box!.get('sessionsCompleted', defaultValue: 0) as int;

    final startTime = startMillis != null
        ? DateTime.fromMillisecondsSinceEpoch(startMillis)
        : null;

    state = ZenModeState(
      isActive: isActive,
      startTime: startTime,
      durationMinutes: duration,
      sessionsCompleted: sessions,
    );

    // If was active but timer expired (e.g. app was killed), end it
    if (isActive && state.hasExpired) {
      await endZenMode();
    } else if (isActive) {
      // Restore the same deadline after process recreation, rather than
      // starting a new native lock with a fresh duration.
      try {
        await _blockerChannel.invokeMethod('setZenMode', {
          'active': true,
          'endTimeMillis': state.endTime!.millisecondsSinceEpoch,
        });
      } on PlatformException {
        // Keep the original local countdown if access changed while away.
      } on MissingPluginException {
        // The on-screen countdown still works without an Android bridge.
      }
      if (!mounted) return;
      // Still active and not expired — start the safety-net auto-end timer
      _scheduleAutoEndTimer();
    }
  }

  /// Start Zen Mode — blocks ALL apps, enables DND
  Future<void> startZenMode(int durationMinutes) async {
    await ready;
    if (!mounted || state.isActive || _starting) return;
    if (durationMinutes < 5 || durationMinutes > 775) {
      throw RangeError.range(durationMinutes, 5, 775, 'durationMinutes');
    }
    _starting = true;
    final now = DateTime.now();
    try {
      await _box!.putAll({
        'isActive': true,
        'startTime': now.millisecondsSinceEpoch,
        'durationMinutes': durationMinutes,
      });
      try {
        await _blockerChannel.invokeMethod('setZenMode', {
          'active': true,
          'endTimeMillis': now
              .add(Duration(minutes: durationMinutes))
              .millisecondsSinceEpoch,
        });
      } catch (_) {
        try {
          await _blockerChannel.invokeMethod('setZenMode', {'active': false});
        } finally {
          await _box!.put('isActive', false);
        }
        rethrow;
      }
      if (!mounted) return;
      state = state.copyWith(
        isActive: true,
        startTime: now,
        durationMinutes: durationMinutes,
      );
      _scheduleAutoEndTimer();
    } finally {
      _starting = false;
    }
  }

  Future<void> endZenMode() async {
    if (!mounted || !state.isActive || state.isLocked || _ending) return;
    _ending = true;
    try {
      try {
        await _blockerChannel.invokeMethod('setZenMode', {'active': false});
      } on PlatformException {
        // Native also owns the deadline. An expired local session must not
        // become an in-app trap if the platform channel is temporarily down.
      } on MissingPluginException {
        // Allow a restored expired session to close on unsupported platforms.
      }
      final sessions = state.sessionsCompleted + 1;
      await _box!.putAll({'isActive': false, 'sessionsCompleted': sessions});
      _autoEndTimer?.cancel();
      if (mounted) {
        state = state.copyWith(isActive: false, sessionsCompleted: sessions);
      }
    } finally {
      _ending = false;
    }
  }

  bool _starting = false;
  bool _ending = false;

  /// Set duration for next session
  void setDuration(int minutes) {
    if (state.isActive) return;
    state = state.copyWith(durationMinutes: minutes);
    _box?.put('durationMinutes', minutes);
  }

  /// Check & auto-end if expired
  bool checkAndAutoEnd() {
    if (state.isActive && state.hasExpired) {
      endZenMode();
      return true;
    }
    return false;
  }
}

/// Provider
final zenModeProvider = StateNotifierProvider<ZenModeNotifier, ZenModeState>(
  (ref) => ZenModeNotifier(),
);
