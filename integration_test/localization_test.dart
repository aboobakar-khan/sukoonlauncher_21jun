// Run only in the isolated .l10nqa package; see docs/localization/adding-a-language.md.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sukoon_launcher/main.dart' as app;
import 'package:sukoon_launcher/l10n/l10n.dart';
import 'package:sukoon_launcher/providers/locale_provider.dart';
import 'package:sukoon_launcher/providers/hub_theme_provider.dart';
import 'package:sukoon_launcher/screens/home_clock_screen.dart';
import 'package:sukoon_launcher/screens/app_list_screen.dart';
import 'package:sukoon_launcher/screens/settings_screen.dart';
import 'package:sukoon_launcher/screens/widget_dashboard_screen.dart';
import 'package:sukoon_launcher/screens/launcher_shell.dart';
import 'package:sukoon_launcher/screens/productivity_hub_screen.dart';
import 'package:sukoon_launcher/screens/dhikr_counter_screen.dart';
import 'package:sukoon_launcher/screens/pomodoro_screen.dart';
import 'package:sukoon_launcher/screens/zen_mode_entry_screen.dart';
import 'package:sukoon_launcher/screens/notification_feed_screen.dart';
import 'package:sukoon_launcher/screens/donation_screen.dart';
import 'package:sukoon_launcher/screens/app_permissions_screen.dart';
import 'package:sukoon_launcher/screens/qadha_estimation_wizard.dart';
import 'package:sukoon_launcher/screens/privacy_policy_screen.dart';
import 'package:sukoon_launcher/features/quran/screens/surah_list_screen.dart';
import 'package:sukoon_launcher/features/hadith_dua/screens/dua_category_screen.dart';
import 'package:sukoon_launcher/features/islamic_library/screens/book_home_screen.dart';
import 'package:sukoon_launcher/features/prayer_alarm/screens/prayer_alarm_settings_screen.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'English, Arabic and Indonesian major screens and live language switching',
    (tester) async {
      // An accidental invocation against the user's production package must fail
      // before opening boxes, changing a preference, or touching any user data.
      final packageName = await const MethodChannel(
        'com.sukoon.launcher/locale',
      ).invokeMethod<String>('getPackageName');
      expect(
        packageName,
        'com.sukoon.launcher.l10nqa',
        reason: 'Use ORG_GRADLE_PROJECT_sukoonQa=true for isolated device QA.',
      );
      await app.main();
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      await binding.convertFlutterSurfaceToImage();
      final container = ProviderScope.containerOf(
        app.navigatorKey.currentContext!,
      );
      final locale = container.read(localeProvider.notifier);
      final original = container.read(localeProvider).mode;
      final pageController = PageController();
      final screens = <String, Widget>{
        'home': const HomeClockScreen(),
        'apps': const AppListScreen(isOverlay: true),
        'settings': const SettingsScreen(),
        'dashboard': const WidgetDashboardScreen(),
        'islamic_hub': IslamicHubScreen(pageController: pageController),
        'quran': const SurahListScreen(),
        'duas': const DuaCategoryScreen(),
        'library': const BookHomeScreen(),
        'prayer_settings': const PrayerAlarmSettingsScreen(),
        'dhikr': const DhikrCounterScreen(),
        'productivity': const ProductivityHubScreen(),
        'pomodoro': const PomodoroScreen(),
        'kahf': const ZenModeEntryScreen(),
        'notifications': const NotificationFeedScreen(),
        'permissions': const AppPermissionsScreen(),
        'qada': const QadhaEstimationWizard(),
        'donation': const DonationScreen(),
        'privacy': const PrivacyPolicyScreen(),
      };
      Future<void> capture(String name, Widget screen) async {
        final navigator = app.navigatorKey.currentState!;
        navigator.push(MaterialPageRoute<void>(builder: (_) => screen));
        // Bounded pumping leaves long-running clocks, sounds and progress
        // animations intact and does not wait on optional remote corpora.
        for (var i = 0; i < 15; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(tester.takeException(), isNull, reason: 'Rendering $name');
        await binding.takeScreenshot(name);
        navigator.pop();
        await tester.pump(const Duration(milliseconds: 400));
      }

      try {
        for (final mode in [
          AppLocaleMode.english,
          AppLocaleMode.arabic,
          AppLocaleMode.indonesian,
        ]) {
          await locale.setLocaleMode(mode);
          await tester.pump(const Duration(milliseconds: 400));
          expect(
            Hive.box('settings').get('app_locale_mode'),
            mode.storageValue,
          );
          final reloaded = LocaleNotifier();
          expect(reloaded.state.mode, mode);
          reloaded.dispose();
          for (final entry in screens.entries) {
            await capture('${mode.storageValue}_${entry.key}', entry.value);
          }
          container.read(hubThemeLightModeProvider.notifier).set(true);
          await capture(
            '${mode.storageValue}_notifications_light',
            const NotificationFeedScreen(),
          );
          await capture(
            '${mode.storageValue}_productivity_light',
            const ProductivityHubScreen(),
          );
          container.read(hubThemeLightModeProvider.notifier).set(false);
        }
        // Same mounted route must react to a locale change and mirror direction.
        app.navigatorKey.currentState!.push(
          MaterialPageRoute<void>(builder: (_) => const DonationScreen()),
        );
        await tester.pump(const Duration(milliseconds: 400));
        await locale.setLocaleMode(AppLocaleMode.english);
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Support Sukoon'), findsOneWidget);
        await locale.setLocaleMode(AppLocaleMode.arabic);
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('دعم سكون'), findsOneWidget);
        expect(
          Directionality.of(tester.element(find.byType(DonationScreen))),
          TextDirection.rtl,
        );
        expect(
          AppLocalizations.of(
            tester.element(find.byType(DonationScreen)),
          ).localeName,
          'ar',
        );
        await locale.setLocaleMode(AppLocaleMode.indonesian);
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          Directionality.of(tester.element(find.byType(DonationScreen))),
          TextDirection.ltr,
        );
        expect(
          AppLocalizations.of(
            tester.element(find.byType(DonationScreen)),
          ).localeName,
          'id',
        );
        app.navigatorKey.currentState!.pop();
        await tester.pump(const Duration(milliseconds: 400));
      } finally {
        await locale.setLocaleMode(original);
        pageController.dispose();
      }
    },
    timeout: const Timeout(Duration(minutes: 8)),
  );
}
