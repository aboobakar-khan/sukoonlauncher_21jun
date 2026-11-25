import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../utils/hive_box_manager.dart';

/// Actions that can be assigned to swipe gestures on the home screen.
enum SwipeAction {
  notifications(
    'Notification Panel',
    'Pull down system notifications',
    Icons.notifications_outlined,
  ),
  quickAccess(
    'Quick Access',
    'Samsung-style search & app grid',
    Icons.search_rounded,
  ),
  openApp('Open App', 'Launch a specific app', Icons.launch_rounded),
  none('Do Nothing', 'Disable this gesture', Icons.do_not_disturb_alt_rounded);

  final String label;
  final String description;
  final IconData icon;
  const SwipeAction(this.label, this.description, this.icon);
}

/// State for both swipe up and swipe down actions.
class SwipeGestureState {
  final SwipeAction swipeDown;
  final SwipeAction swipeUp;
  final String? swipeDownApp; // package name for openApp
  final String? swipeUpApp; // package name for openApp
  final bool hasPromptedSwipeDown;
  final bool hasPromptedSwipeUp;

  const SwipeGestureState({
    this.swipeDown = SwipeAction.notifications,
    this.swipeUp = SwipeAction.quickAccess,
    this.swipeDownApp,
    this.swipeUpApp,
    this.hasPromptedSwipeDown = false,
    this.hasPromptedSwipeUp = false,
  });

  SwipeGestureState copyWith({
    SwipeAction? swipeDown,
    SwipeAction? swipeUp,
    String? Function()? swipeDownApp,
    String? Function()? swipeUpApp,
    bool? hasPromptedSwipeDown,
    bool? hasPromptedSwipeUp,
  }) {
    return SwipeGestureState(
      swipeDown: swipeDown ?? this.swipeDown,
      swipeUp: swipeUp ?? this.swipeUp,
      swipeDownApp: swipeDownApp != null ? swipeDownApp() : this.swipeDownApp,
      swipeUpApp: swipeUpApp != null ? swipeUpApp() : this.swipeUpApp,
      hasPromptedSwipeDown: hasPromptedSwipeDown ?? this.hasPromptedSwipeDown,
      hasPromptedSwipeUp: hasPromptedSwipeUp ?? this.hasPromptedSwipeUp,
    );
  }
}

class SwipeGestureNotifier extends StateNotifier<SwipeGestureState> {
  SwipeGestureNotifier() : super(const SwipeGestureState()) {
    ready = _init();
  }

  late final Future<void> ready;

  static const _boxName = 'settings';
  static const _keyDown = 'swipe_down_action';
  static const _keyUp = 'swipe_up_action';
  static const _keyDownApp = 'swipe_down_app';
  static const _keyUpApp = 'swipe_up_app';
  Box? _box;

  Future<void> _init() async {
    try {
      _box = await HiveBoxManager.get(_boxName);
      final downStr =
          _box?.get(_keyDown, defaultValue: SwipeAction.notifications.name)
              as String?;
      final upStr =
          _box?.get(_keyUp, defaultValue: SwipeAction.quickAccess.name)
              as String?;
      final downApp = _box?.get(_keyDownApp) as String?;
      final upApp = _box?.get(_keyUpApp) as String?;
      final promptedDown =
          _box?.get('swipe_down_prompted', defaultValue: false) as bool;
      final promptedUp =
          _box?.get('swipe_up_prompted', defaultValue: false) as bool;
      state = SwipeGestureState(
        swipeDown: SwipeAction.values.firstWhere(
          (a) => a.name == downStr,
          orElse: () => SwipeAction.notifications,
        ),
        swipeUp: SwipeAction.values.firstWhere(
          (a) => a.name == upStr,
          orElse: () => SwipeAction.quickAccess,
        ),
        swipeDownApp: downApp,
        swipeUpApp: upApp,
        hasPromptedSwipeDown: promptedDown,
        hasPromptedSwipeUp: promptedUp,
      );
    } catch (e) {
      // Use defaults on error
      state = const SwipeGestureState();
    }
  }

  Future<void> markSwipeDownPrompted() async {
    await ready;
    state = state.copyWith(hasPromptedSwipeDown: true);
    _box ??= await HiveBoxManager.get(_boxName);
    await _box?.put('swipe_down_prompted', true);
  }

  Future<void> markSwipeUpPrompted() async {
    await ready;
    state = state.copyWith(hasPromptedSwipeUp: true);
    _box ??= await HiveBoxManager.get(_boxName);
    await _box?.put('swipe_up_prompted', true);
  }

  Future<void> setSwipeDown(SwipeAction action, {String? appPackage}) async {
    await ready;
    final package = action == SwipeAction.openApp ? appPackage : null;
    state = state.copyWith(
      swipeDown: action,
      swipeDownApp: () => package,
      hasPromptedSwipeDown: true,
    );
    _box ??= await HiveBoxManager.get(_boxName);
    await _box?.putAll({_keyDown: action.name, 'swipe_down_prompted': true});
    if (package != null) {
      await _box?.put(_keyDownApp, package);
    } else {
      await _box?.delete(_keyDownApp);
    }
  }

  Future<void> setSwipeUp(SwipeAction action, {String? appPackage}) async {
    await ready;
    final package = action == SwipeAction.openApp ? appPackage : null;
    state = state.copyWith(
      swipeUp: action,
      swipeUpApp: () => package,
      hasPromptedSwipeUp: true,
    );
    _box ??= await HiveBoxManager.get(_boxName);
    await _box?.putAll({_keyUp: action.name, 'swipe_up_prompted': true});
    if (package != null) {
      await _box?.put(_keyUpApp, package);
    } else {
      await _box?.delete(_keyUpApp);
    }
  }
}

final swipeGestureProvider =
    StateNotifierProvider<SwipeGestureNotifier, SwipeGestureState>(
      (ref) => SwipeGestureNotifier(),
    );
