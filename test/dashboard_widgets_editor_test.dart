import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/l10n/dashboard_labels.dart';
import 'package:sukoon_launcher/providers/arabic_font_provider.dart';
import 'package:sukoon_launcher/providers/widget_visibility_provider.dart';
import 'package:sukoon_launcher/providers/theme_provider.dart';
import 'package:sukoon_launcher/widgets/widget_card.dart';
import 'package:sukoon_launcher/screens/widget_dashboard_screen.dart';

// The editor does not use Quran typography. Avoid starting a font download
// merely to render the dashboard footer in this regression test.
class _SystemArabicFontNotifier extends StateNotifier<ArabicFont>
    implements ArabicFontNotifier {
  _SystemArabicFontNotifier() : super(ArabicFonts.system);

  @override
  Future<void> setFont(ArabicFont font) async => state = font;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late ProviderContainer container;
  late Box settings;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sukoon-widget-editor-');
    Hive.init(directory.path);
    settings = await Hive.openBox('settingsBox');
    await Hive.openBox('settings');
    await settings.put('dashboard_widget_visibility', {
      for (final widget in DashboardWidget.values) widget.key: false,
    });
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer(
      overrides: [
        arabicFontProvider.overrideWith((ref) => _SystemArabicFontNotifier()),
      ],
    );
    container.read(widgetVisibilityProvider);
    await Future<void>.delayed(Duration.zero);
  });

  tearDown(() async {
    container.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  Future<void> showDashboard(
    WidgetTester tester, {
    String locale = 'en',
    Size? size,
    double textScale = 1,
    bool light = false,
  }) async {
    if (size != null) {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
    }
    await tester.runAsync(
      () => container
          .read(appearanceProvider.notifier)
          .setAppearance(light ? AppAppearance.light : AppAppearance.dark),
    );
    final palette = light ? SukoonPalette.light : SukoonPalette.dark;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: Locale(locale),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: ThemeData(
            brightness: light ? Brightness.light : Brightness.dark,
            scaffoldBackgroundColor: palette.background,
            extensions: [palette],
          ),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const Scaffold(body: WidgetDashboardScreen()),
        ),
      ),
    );
    // The dashboard contains provider-backed animation controllers, so a
    // settle loop can wait forever. The sheet transition itself is 200 ms.
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('dashboard Widgets button opens a painted editor with switches', (
    tester,
  ) async {
    await showDashboard(tester);
    final context = tester.element(find.byType(WidgetDashboardScreen));
    final l10n = AppLocalizations.of(context);

    await tester.tap(find.text(l10n.dashboardWidgets));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(tester.takeException(), isNull);
    expect(find.text(l10n.dashboardEditWidgets), findsOneWidget);
    expect(find.byType(Switch), findsWidgets);
    expect(find.text(l10n.dashboardWidgetsHint), findsOneWidget);
  });

  test(
    'the first Charity Log toggle enables the default-hidden widget',
    () async {
      await settings.put('dashboard_widget_visibility', <String, bool>{});
      container.invalidate(widgetVisibilityProvider);
      final notifier = container.read(widgetVisibilityProvider.notifier);
      await Future<void>.delayed(Duration.zero);
      expect(notifier.isVisible(DashboardWidget.charityLog), isFalse);

      await notifier.toggle(DashboardWidget.charityLog);

      expect(notifier.isVisible(DashboardWidget.charityLog), isTrue);
      expect(
        (settings.get('dashboard_widget_visibility') as Map)['charity_log'],
        isTrue,
      );
      await notifier.toggle(DashboardWidget.charityLog);
      expect(notifier.isVisible(DashboardWidget.charityLog), isFalse);
    },
  );

  testWidgets('editor opens at narrow width with large Arabic text', (
    tester,
  ) async {
    await showDashboard(
      tester,
      locale: 'ar',
      size: const Size(320, 640),
      textScale: 1.8,
    );
    final l10n = AppLocalizations.of(
      tester.element(find.byType(WidgetDashboardScreen)),
    );
    await tester.tap(find.text(l10n.dashboardWidgets));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text(l10n.dashboardEditWidgets), findsOneWidget);
    expect(find.byType(Switch), findsWidgets);
    expect(tester.takeException(), isNull);
  });
  for (final light in [false, true]) {
    testWidgets(
      'dashboard editor follows ${light ? 'light' : 'dark'} appearance',
      (tester) async {
        await showDashboard(tester, light: light);
        final palette = light ? SukoonPalette.light : SukoonPalette.dark;
        final context = tester.element(find.byType(WidgetDashboardScreen));
        final l10n = AppLocalizations.of(context);
        await tester.tap(find.text(l10n.dashboardWidgets));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(l10n.dashboardEditWidgets), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(BottomSheet),
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is Container &&
                  widget.decoration is BoxDecoration &&
                  (widget.decoration as BoxDecoration).color == palette.surface,
            ),
          ),
          findsWidgets,
        );
        final hint = tester.widget<Text>(find.text(l10n.dashboardWidgetsHint));
        expect(hint.style?.color, palette.textSecondary);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'shared cards keep readable surfaces in ${light ? 'light' : 'dark'} mode',
      (tester) async {
        final palette = light ? SukoonPalette.light : SukoonPalette.dark;
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              theme: ThemeData(
                brightness: light ? Brightness.light : Brightness.dark,
                extensions: [palette],
              ),
              home: const Scaffold(
                body: WidgetCard(
                  title: 'Notes',
                  child: Text('A quiet place to think'),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        final decoration = tester
            .widgetList<Container>(
              find.descendant(
                of: find.byType(WidgetCard),
                matching: find.byType(Container),
              ),
            )
            .map((container) => container.decoration)
            .whereType<BoxDecoration>()
            .firstWhere((decoration) => decoration.gradient != null);
        expect(decoration.gradient!.colors, [
          palette.surfaceRaised,
          palette.surface,
        ]);
        expect((decoration.border as Border).top.color, palette.border);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
