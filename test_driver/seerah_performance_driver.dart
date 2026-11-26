import 'dart:convert';
import 'dart:io';
import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  final folder =
      Platform.environment['SEERAH_REPORT_DIR'] ?? 'docs/seerah/device';
  await integrationDriver(
    onScreenshot: (name, bytes, [args]) async {
      final file = File('$folder/$name.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes);
      return true;
    },
    responseDataCallback: (data) async {
      final file = File('$folder/profile.json');
      await file.parent.create(recursive: true);
      final report = Map<String, dynamic>.from(data ?? {})
        ..remove('screenshots');
      await file.writeAsString(
        const JsonEncoder.withIndent('  ').convert(report),
      );
    },
  );
}
