import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/screens/zen_mode_entry_screen.dart';

void main() {
  testWidgets(
    'shows restrictions before continuing and accepts a custom duration',
    (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: ZenModeEntryScreen())),
      );
      expect(
        find.textContaining('can’t end the session early'),
        findsOneWidget,
      );
      await tester.tap(find.text('Custom'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), '0');
      await tester.tap(find.text('Set duration'));
      await tester.pump();
      expect(find.text('Enter 5–775 minutes'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '20');
      await tester.tap(find.text('Set duration'));
      await tester.pumpAndSettle();
      expect(find.text('20 min · Edit'), findsOneWidget);
    },
  );
}
