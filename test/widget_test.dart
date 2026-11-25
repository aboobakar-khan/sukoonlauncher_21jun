import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/screens/launcher_shell.dart';
import 'package:sukoon_launcher/screens/theme_color_picker_screen.dart';

void main() {
  testWidgets('library cards stay reachable on a short screen', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = PageController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(home: IslamicHubScreen(pageController: controller)),
      ),
    );
    await tester.scrollUntilVisible(find.text('Seerah'), 100);
    await tester.pumpAndSettle();
    final viewport = tester.getRect(find.byType(ListView));
    expect(viewport.contains(tester.getCenter(find.text('Seerah'))), isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'library appearance offers only light and dark on a narrow screen',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(280, 380));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final controller = PageController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: IslamicHubScreen(pageController: controller),
          ),
        ),
      );

      await tester.tap(find.byTooltip('Library theme'));
      await tester.pumpAndSettle();
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(AppearanceSelector),
          matching: find.byType(InkWell),
        ),
        findsNWidgets(2),
      );
      expect(find.bySemanticsLabel('One Dark'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
