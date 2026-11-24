import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:sukoon_launcher/models/productivity_models.dart';
import 'package:sukoon_launcher/providers/productivity_provider.dart';

void main() {
  test(
    'expired focus restores once and stays idle even with legacy auto-break enabled',
    () async {
      final dir = await Directory.systemTemp.createTemp();
      Hive.init(dir.path);
      Hive.registerAdapter(PomodoroSettingsAdapter());
      addTearDown(() async {
        await Hive.close();
        await dir.delete(recursive: true);
      });
      final settings = await Hive.openBox<PomodoroSettings>(
        'pomodoro_settings',
      );
      await settings.add(PomodoroSettings(autoStartBreaks: true));
      final box = await Hive.openBox('pomodoro_daily_stats');
      final end = DateTime.now().subtract(const Duration(seconds: 2));
      await box.put('activeFocus', {
        'start': end
            .subtract(const Duration(minutes: 25))
            .millisecondsSinceEpoch,
        'end': end.millisecondsSinceEpoch,
        'remaining': 1500,
      });
      for (var i = 0; i < 2; i++) {
        final timer = PomodoroNotifier();
        await timer.ready;
        expect(timer.state.state, PomodoroState.idle);
        expect(timer.cumulativeFocusMinutes, 25);
        expect(
          (await timer.logsForDate(
            end.toIso8601String().split('T').first,
          )).length,
          1,
        );
        timer.dispose();
      }
    },
  );
}
