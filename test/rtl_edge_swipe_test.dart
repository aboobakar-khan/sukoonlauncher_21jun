import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/widgets/edge_swipe_wrapper.dart';

void main() {
  for (final direction in [TextDirection.ltr, TextDirection.rtl]) {
    testWidgets('trailing-edge inward gesture mirrors in $direction', (tester) async {
      var commits = 0;
      await tester.pumpWidget(MaterialApp(
        home: Directionality(
          textDirection: direction,
          child: Scaffold(
            body: EdgeSwipeWrapper(
              onSwipeRight: () => commits++,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ));
      final rect = tester.getRect(find.byType(EdgeSwipeWrapper));
      final start = direction == TextDirection.rtl
          ? Offset(rect.left + 10, rect.center.dy)
          : Offset(rect.right - 10, rect.center.dy);
      final inward = direction == TextDirection.rtl ? 120.0 : -120.0;
      await tester.flingFrom(start, Offset(inward, 0), 1200);
      await tester.pumpAndSettle();
      expect(commits, 1);
      await tester.flingFrom(start, Offset(-inward, 0), 1200);
      await tester.pumpAndSettle();
      expect(commits, 1);
    });
  }
}
