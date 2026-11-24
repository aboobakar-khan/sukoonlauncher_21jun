import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/screens/donation_screen.dart';

void main() {
  testWidgets(
    'shared donation route shows giving options and the offline verse on a small screen',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 480));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showDonationScreen(context),
                child: const Text('Support'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Support'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Give with UPI'));
      await tester.pumpAndSettle();
      expect(find.text('Give with UPI'), findsOneWidget);
      await tester.ensureVisible(find.text('Support on Ko-fi'));
      await tester.pumpAndSettle();
      expect(find.text('Support on Ko-fi'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Read full verse on Quran.com'),
        120,
      );
      expect(find.textContaining('The Clear Quran'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Support'), findsOneWidget);
    },
  );
}
