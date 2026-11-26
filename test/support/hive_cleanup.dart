import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

/// Close real Hive files after widgets/listeners have been detached.
///
/// Hive 2 closes its broadcast streams before its file backend. Stream-close
/// continuations can belong to the fake widget zone, while file operations need
/// the real event loop. Awaiting only in runAsync deadlocks that stream phase;
/// a short fixed pump count instead races file I/O under concurrent build load.
Future<void> closeHiveForWidgetTest(WidgetTester tester) async {
  const timeout = Duration(seconds: 30);
  final elapsed = Stopwatch()..start();
  var complete = false;
  Object? closeError;
  StackTrace? closeStack;
  final closing = Hive.close().then<void>(
    (_) => complete = true,
    onError: (Object error, StackTrace stack) {
      closeError = error;
      closeStack = stack;
      complete = true;
    },
  );

  while (!complete) {
    await tester.pump(const Duration(milliseconds: 10));
    if (complete) break;
    await tester.runAsync(
      () => Future.any<void>([
        closing,
        Future<void>.delayed(const Duration(milliseconds: 10)),
      ]),
    );
    if (!complete && elapsed.elapsed >= timeout) {
      throw TimeoutException('Hive fixture files did not close', timeout);
    }
  }
  await closing;
  if (closeError != null) {
    Error.throwWithStackTrace(closeError!, closeStack!);
  }
}
