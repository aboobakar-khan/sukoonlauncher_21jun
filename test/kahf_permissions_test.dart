import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/screens/zen_mode_permissions_screen.dart';

void main() {
  testWidgets(
    'checks all access on return and recovers from unavailable status',
    (tester) async {
      var overlay = false;
      var dnd = true;
      var fail = false;
      final requests = <String>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      for (final name in ['app_blocker', 'dnd']) {
        final channel = MethodChannel('com.sukoon.launcher/$name');
        messenger.setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'hasUsageStatsPermission') return true;
          if (call.method == 'hasOverlayPermission') return overlay;
          if (call.method == 'hasDndPermission') {
            if (fail) throw PlatformException(code: 'unavailable');
            return dnd;
          }
          requests.add(call.method);
          return true;
        });
        addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      }
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ZenModePermissionsScreen(durationMinutes: 15),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Enabled'), findsNWidgets(2));
      final button = find.byType(FilledButton);
      await tester.scrollUntilVisible(button, 150);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(requests, ['requestOverlayPermission']);
      Future<void> resume() async {
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pumpAndSettle();
      }

      overlay = true;
      dnd = false;
      await resume();
      expect(find.text('Open Do Not Disturb settings'), findsOneWidget);
      fail = true;
      await resume();
      expect(find.text('Check again'), findsOneWidget);
      fail = false;
      dnd = true;
      await tester.scrollUntilVisible(button, 150);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text('Start 15-minute session'), findsOneWidget);
      expect(requests, hasLength(1));
    },
  );
}
