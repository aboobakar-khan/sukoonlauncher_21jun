import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/l10n.dart';
import '../utils/arabic_text_utils.dart';
import 'rate_sukoon_screen.dart';
import '../providers/locale_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/font_provider.dart';
import '../providers/font_size_provider.dart';
import '../providers/clock_style_provider.dart';
import '../providers/time_format_provider.dart';
import '../providers/page_indicator_provider.dart';
import '../providers/swipe_gesture_provider.dart';
import '../providers/double_tap_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/keyboard_auto_open_provider.dart';
import 'theme_color_picker_screen.dart';
import 'font_picker_screen.dart';
import 'clock_style_picker_screen.dart';
import 'donation_screen.dart';
import 'favorite_picker_screen.dart';
import 'privacy_policy_screen.dart';
import 'credits_screen.dart';

import '../widgets/swipe_back_wrapper.dart';

import 'folder_settings_screen.dart';
import 'app_timer_screen.dart';
import 'notification_feed_screen.dart';
import 'app_permissions_screen.dart';
import '../providers/notification_filter_provider.dart';
import '../providers/tasbih_provider.dart';
import '../providers/prayer_provider.dart';
import '../providers/note_provider.dart';
import '../providers/saved_verses_provider.dart';
import '../providers/dhikr_history_provider.dart';
import '../providers/ramadan_provider.dart';
import '../providers/display_settings_provider.dart';
import '../providers/productivity_provider.dart';
import '../providers/zen_mode_provider.dart';
import '../providers/screen_time_provider.dart';
import '../providers/fasting_provider.dart';
import '../services/backup_restore_service.dart';
import '../widgets/swipe_action_picker.dart';
import '../utils/smooth_page_route.dart';
import '../services/offline_content_manager.dart';
import '../features/hadith_dua/models/hadith_dua_models.dart';

/// Settings Screen - Customization options
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final localeState = ref.watch(localeProvider);
    final currentTheme = ref.watch(themeColorProvider);
    final currentFont = ref.watch(fontProvider);
    final currentFontSize = ref.watch(fontSizeProvider);
    final currentClockStyle = ref.watch(clockStyleProvider);
    final currentTimeFormat = ref.watch(timeFormatProvider);
    final isLight = currentTheme.isLight;
    final bgColor = context.sukoonColors.background;
    final primaryText = context.sukoonColors.textPrimary;

    // Find current font size preset name
    final fontSizePreset = fontSizePresets.firstWhere(
      (preset) => preset.scale == currentFontSize,
      orElse: () => fontSizePresets[1], // Default to Normal
    );

    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(context, isLight: isLight, primaryText: primaryText),

              // Settings list
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Support Sukoon banner — gentle donation encouragement
                    _buildSupportBanner(context, currentTheme),
                    const SizedBox(height: 10),

                    // Rate Sukoon — in-app review
                    _buildRateUsBanner(context, isLight: isLight),
                    const SizedBox(height: 24),

                    _buildSettingsSection(
                      title: l10n.settingsSectionAppearance,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.language_rounded,
                          title: l10n.languageSettingTitle,
                          subtitle: l10n.localeModeLabel(localeState.mode),
                          accentColor: currentTheme.color,
                          onTap: () {
                            _showLanguageDialog(context, ref);
                          },
                          isLight: isLight,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.appearanceTitle,
                                style: TextStyle(
                                  color: context.sukoonColors.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 14),
                              const AppearanceSelector(),
                            ],
                          ),
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.font_download,
                          title: l10n.settingsFontStyle,
                          subtitle:
                              '${l10n.fontDisplayName(currentFont.name)} · ${l10n.fontCategoryLabel(currentFont.category)}',
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.of(context).push(
                              SmoothForwardRoute(
                                child: const FontPickerScreen(),
                              ),
                            );
                          },

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.format_size,
                          title: l10n.settingsFontSize,
                          subtitle: l10n.fontSizePresetLabel(
                            fontSizePreset.scale,
                            fontSizePreset.name,
                          ),
                          accentColor: currentTheme.color,
                          onTap: () {
                            _showFontSizeDialog(context, ref);
                          },

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.access_time,
                          title: l10n.settingsClockStyle,
                          subtitle: l10n.clockStyleName(currentClockStyle),
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.of(context).push(
                              SmoothForwardRoute(
                                child: const ClockStylePickerScreen(),
                              ),
                            );
                          },

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.schedule,
                          title: l10n.settingsTimeFormat,
                          subtitle: l10n.timeFormatName(currentTimeFormat),
                          accentColor: currentTheme.color,
                          onTap: () {
                            _showTimeFormatDialog(
                              context,
                              ref,
                              currentTimeFormat,
                            );
                          },

                          isLight: isLight,
                        ),
                        _buildPageIndicatorToggle(context, ref),
                        _buildStatusBarToggle(context, ref),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildGesturesSection(context, ref),
                    const SizedBox(height: 24),
                    _buildSettingsSection(
                      title: l10n.settingsSectionWidgets,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.visibility_off_outlined,
                          title: l10n.settingsHiddenApps,
                          subtitle: l10n.settingsHiddenAppsSubtitle,
                          accentColor: currentTheme.color,
                          isLight: isLight,
                          onTap: () => showModalBottomSheet<void>(
                            context: context,
                            builder: (_) => SafeArea(
                              child: Consumer(
                                builder: (_, ref, _) {
                                  final apps = ref.watch(hiddenAppsProvider);
                                  return ListView(
                                    shrinkWrap: true,
                                    children: [
                                      ListTile(
                                        title: Text(l10n.settingsHiddenApps),
                                      ),
                                      if (apps.isEmpty)
                                        ListTile(
                                          title: Text(
                                            l10n.settingsNoHiddenApps,
                                          ),
                                        ),
                                      for (final app in apps)
                                        ListTile(
                                          title: Text(app.displayName),
                                          trailing: TextButton(
                                            onPressed: () => ref
                                                .read(
                                                  installedAppsProvider
                                                      .notifier,
                                                )
                                                .unhideApp(app.packageName),
                                            child: Text(l10n.settingsUnhide),
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.star_rounded,
                          title: l10n.settingsManageFavorites,
                          subtitle: l10n.settingsManageFavoritesSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.push(
                              context,
                              SmoothForwardRoute(
                                child: const FavoritePickerScreen(),
                              ),
                            );
                          },

                          isLight: isLight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSettingsSection(
                      title: l10n.settingsSectionDigitalWellbeing,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.timer_outlined,
                          title: l10n.settingsInAppTimeReminder,
                          subtitle: l10n.settingsInAppTimeReminderSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.push(
                              context,
                              SmoothForwardRoute(child: const AppTimerScreen()),
                            );
                          },

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.notifications_outlined,
                          title: l10n.settingsNotifications,
                          subtitle: l10n.settingsNotificationsSubtitle,
                          accentColor: currentTheme.color,
                          badge: ref
                              .watch(notificationFilterProvider)
                              .totalCount,
                          onTap: () {
                            Navigator.push(
                              context,
                              SmoothForwardRoute(
                                child: const NotificationFeedScreen(),
                              ),
                            );
                          },

                          isLight: isLight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSettingsSection(
                      title: l10n.settingsSectionSystem,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.home,
                          title: l10n.settingsChangeDefaultLauncher,
                          subtitle: l10n.settingsChangeDefaultLauncherSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            _openHomeLauncherSettings(context);
                          },
                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.folder_copy_rounded,
                          title: l10n.settingsAppFolders,
                          subtitle: l10n.settingsAppFoldersSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const FolderSettingsScreen(),
                              ),
                            );
                          },
                          isLight: isLight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSettingsSection(
                      title: l10n.settingsSectionSupport,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.groups_rounded,
                          title: l10n.settingsWhatsAppCommunity,
                          subtitle: l10n.settingsWhatsAppCommunitySubtitle,
                          accentColor: currentTheme.color,
                          onTap: () => launchUrl(
                            Uri.parse(
                              'https://chat.whatsapp.com/FY0RsAPri7sENTWFtxC1GK',
                            ),
                            mode: LaunchMode.externalApplication,
                          ),
                          isLight: isLight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSettingsSection(
                      title: l10n.settingsSectionData,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.download_for_offline_rounded,
                          title: l10n.settingsExportAllData,
                          subtitle: l10n.settingsExportAllDataSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () => _exportData(context),

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.download_rounded,
                          title: l10n.settingsImportData,
                          subtitle: l10n.settingsImportDataSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () => _importData(context, ref),

                          isLight: isLight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    _buildSettingsSection(
                      title: l10n.settingsSectionHadithOffline,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.cloud_download_rounded,
                          title: l10n.settingsDownloadBooks,
                          subtitle: l10n.settingsDownloadBooksSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () => _showHadithDownloadDialog(
                            context,
                            ref,
                            currentTheme.color,
                          ),

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.delete_sweep_rounded,
                          title: l10n.settingsClearOfflineHadiths,
                          subtitle: l10n.settingsSavedOfflineCount(
                            ref.watch(offlineContentProvider).hadithsDownloaded,
                          ),
                          accentColor: Colors.red.shade400,
                          onTap: () => _confirmClearHadithCache(context, ref),

                          isLight: isLight,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    _buildSettingsSection(
                      title: l10n.settingsSectionAbout,
                      accentColor: currentTheme.color,
                      items: [
                        _buildSettingsItem(
                          context,
                          icon: Icons.info_outline,
                          title: l10n.settingsVersion,
                          subtitle: '1.2.3',
                          accentColor: currentTheme.color,
                          onTap: null,

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.security_outlined,
                          title: l10n.settingsAppPermissions,
                          subtitle: l10n.settingsAppPermissionsSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.of(context).push(
                              SmoothForwardRoute(
                                child: const AppPermissionsScreen(),
                              ),
                            );
                          },
                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.privacy_tip_outlined,
                          title: l10n.settingsPrivacyPolicy,
                          subtitle: l10n.settingsPrivacyPolicySubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.of(context).push(
                              SmoothForwardRoute(
                                child: const PrivacyPolicyScreen(),
                              ),
                            );
                          },

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.menu_book,
                          title: l10n.settingsCreditsLicenses,
                          subtitle: l10n.settingsCreditsLicensesSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            Navigator.of(context).push(
                              SmoothForwardRoute(child: const CreditsScreen()),
                            );
                          },

                          isLight: isLight,
                        ),
                        _buildSettingsItem(
                          context,
                          icon: Icons.source_outlined,
                          title: l10n.settingsOpenSourceLicenses,
                          subtitle: l10n.settingsOpenSourceLicensesSubtitle,
                          accentColor: currentTheme.color,
                          onTap: () {
                            showAboutDialog(
                              context: context,
                              applicationName: l10n.appTitle,
                              applicationVersion: '1.2.3',
                              applicationIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  'assets/app_icon.png',
                                  width: 32,
                                  height: 32,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              applicationLegalese: l10n.settingsLegalese,
                              children: [
                                const SizedBox(height: 12),
                                Text(
                                  l10n.settingsAboutBody,
                                  style: TextStyle(
                                    color: (!isLight)
                                        ? context.sukoonColors.textPrimary
                                              .withValues(alpha: .7)
                                        : Colors.black87,
                                  ),
                                ),
                              ],
                            );
                          },

                          isLight: isLight,
                        ),
                      ],
                    ),

                    // ── Bottom branding footer ──────────────────────
                    const SizedBox(height: 36),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              'assets/app_icon.png',
                              width: 22,
                              height: 22,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.appTitle,
                            style: TextStyle(
                              color: context.sukoonColors.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              letterSpacing: ArabicTextUtils.safeLetterSpacing(
                                context,
                                0.2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '· v1.2.3',
                            style: TextStyle(
                              color: context.sukoonColors.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openHomeLauncherSettings(BuildContext context) async {
    try {
      // Open Android home screen settings using platform channel
      const platform = MethodChannel('com.sukoon.launcher/launcher');
      await platform.invokeMethod('openHomeLauncherSettings');
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.l10n.settingsLauncherSettingsError(e.toString()),
            ),
            backgroundColor: Colors.red.shade700,
          ),
        );
      }
    }
  }

  void _exportData(BuildContext context) async {
    final l10n = context.l10n;
    // Show data summary first
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return FutureBuilder<Map<String, int>>(
          future: BackupRestoreService.getDataSummary(localizations: l10n),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return AlertDialog(
                backgroundColor: context.sukoonColors.surface,
                title: Text(
                  l10n.settingsPreparingExport,
                  style: TextStyle(color: context.sukoonColors.textPrimary),
                ),
                content: SizedBox(
                  height: 60,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: .7,
                      ),
                    ),
                  ),
                ),
              );
            }

            final summary = snapshot.data!;
            return AlertDialog(
              backgroundColor: context.sukoonColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                l10n.settingsExportDataTitle,
                style: TextStyle(
                  color: context.sukoonColors.textPrimary,
                  fontSize: 18,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.settingsYourDataToExport,
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: .7,
                      ),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...summary.entries
                      .where((e) => e.value > 0)
                      .map(
                        (e) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                e.key,
                                style: TextStyle(
                                  color: context.sukoonColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${e.value}',
                                style: TextStyle(
                                  color: context.sukoonColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  if (summary.values.every((v) => v == 0))
                    Text(
                      l10n.settingsNoDataFoundYet,
                      style: TextStyle(
                        color: context.sukoonColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.settingsExportFooterNote,
                    style: TextStyle(
                      color: context.sukoonColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(
                    l10n.commonCancel,
                    style: TextStyle(color: context.sukoonColors.textSecondary),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    Navigator.of(ctx).pop();
                    // Show progress
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.settingsSavingBackup),
                        duration: const Duration(seconds: 3),
                        backgroundColor: context.sukoonColors.surfaceRaised,
                      ),
                    );

                    final savedPath = await BackupRestoreService.exportData();

                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).clearSnackBars();

                    final success = savedPath.isNotEmpty;
                    final isDownloads = savedPath.contains('/Download');
                    final location = isDownloads
                        ? l10n.settingsSavedToDownloads
                        : l10n.settingsSavedToAppStorage;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          success
                              ? '$location\n$savedPath'
                              : l10n.settingsExportFailed,
                        ),
                        backgroundColor: success
                            ? Colors.green.shade700
                            : Colors.red.shade700,
                        duration: const Duration(seconds: 5),
                      ),
                    );
                  },
                  child: Text(
                    l10n.settingsSaveToDownloads,
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _importData(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    // Confirm before import
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          l10n.settingsImportData,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 18,
          ),
        ),
        content: Text(
          l10n.settingsImportConfirmBody,
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: .7),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              l10n.commonCancel,
              style: TextStyle(color: context.sukoonColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              l10n.settingsChooseFile,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.settingsImportingData),
        duration: const Duration(seconds: 10),
        backgroundColor: context.sukoonColors.surfaceRaised,
      ),
    );

    final result = await BackupRestoreService.importData(localizations: l10n);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();

    if (result == 'cancelled') return;

    final isError = result.startsWith('Error');

    if (!isError) {
      // ── Invalidate ALL providers so UI refreshes immediately ──
      ref.invalidate(tasbihProvider);
      ref.invalidate(prayerRecordListProvider);
      ref.invalidate(noteBoxProvider);
      ref.invalidate(noteListProvider);
      ref.invalidate(savedVersesProvider);
      ref.invalidate(dhikrHistoryProvider);
      ref.invalidate(ramadanProvider);
      ref.invalidate(displaySettingsProvider);
      ref.invalidate(todoProvider);
      ref.invalidate(productivityEventProvider);
      ref.invalidate(academicDoubtProvider);
      ref.invalidate(appBlockRuleProvider);
      ref.invalidate(focusCategoryProvider);
      ref.invalidate(focusStreakProvider);
      ref.invalidate(zenModeProvider);
      ref.invalidate(screenTimeProvider);
      ref.invalidate(notificationFilterProvider);
      ref.invalidate(fastingProvider);
      ref.invalidate(appearanceProvider);
      ref.invalidate(clockStyleProvider);
      ref.invalidate(fontProvider);
      ref.invalidate(fontSizeProvider);
      ref.invalidate(timeFormatProvider);
      ref.invalidate(keyboardAutoOpenProvider);
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isError ? l10n.settingsImportFailed : l10n.settingsImportComplete,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 18,
          ),
        ),
        content: Text(
          isError
              ? result.replaceFirst('Error: ', '')
              : l10n.settingsImportRefreshed(result.replaceAll('ok:', '')),
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: .7),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              l10n.commonOk,
              style: TextStyle(color: context.sukoonColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context, {
    required bool isLight,
    required Color primaryText,
  }) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryText.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: primaryText.withValues(alpha: 0.5),
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsTitle,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: primaryText.withValues(alpha: 0.9),
                  ),
                ),
                Text(
                  l10n.settingsSubtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: context.sukoonColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required List<Widget> items,
    Color? accentColor,
  }) {
    final accent = accentColor ?? const Color(0xFFC2A366);
    return Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 14),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 14,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: ArabicTextUtils.safeLetterSpacing(
                        context,
                        1.5,
                      ),
                      fontWeight: FontWeight.w600,
                      color: accent.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final accent = ref.read(themeColorProvider).color;
    final currentMode = ref.read(localeProvider).mode;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: accent.withValues(alpha: 0.15)),
        ),
        title: Text(
          l10n.languageSettingTitle,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppLocaleMode.values.map((mode) {
            final isSelected = mode == currentMode;
            final title = l10n.localeModeLabel(mode);
            final subtitle = mode == AppLocaleMode.system
                ? l10n.languageSystemDefaultDesc
                : null;
            return ListTile(
              title: Text(
                title,
                style: TextStyle(
                  color: isSelected
                      ? context.sukoonColors.textPrimary
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.65,
                        ),
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              subtitle: subtitle != null
                  ? Text(
                      subtitle,
                      style: TextStyle(
                        color: context.sukoonColors.textMuted,
                        fontSize: 12,
                      ),
                    )
                  : null,
              trailing: isSelected
                  ? Icon(Icons.check_rounded, color: accent)
                  : null,
              onTap: () {
                ref.read(localeProvider.notifier).setLocaleMode(mode);
                Navigator.of(dialogContext).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showFontSizeDialog(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final accent = ref.read(themeColorProvider).color;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: accent.withValues(alpha: 0.15)),
        ),
        title: Text(
          l10n.settingsFontSize,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: fontSizePresets.map((preset) {
            final isSelected = ref.watch(fontSizeProvider) == preset.scale;
            return ListTile(
              title: Text(
                l10n.fontSizePresetLabel(preset.scale, preset.name),
                style: TextStyle(
                  color: isSelected
                      ? context.sukoonColors.textPrimary
                      : context.sukoonColors.textPrimary.withValues(alpha: 0.6),
                  fontSize: 14 * preset.scale,
                ),
              ),
              trailing: isSelected
                  ? Icon(Icons.check_rounded, color: accent)
                  : null,
              onTap: () {
                ref.read(fontSizeProvider.notifier).setFontSize(preset.scale);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  // ── Gestures section ──

  Widget _buildGesturesSection(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final swipeConfig = ref.watch(swipeGestureProvider);
    final doubleTapConfig = ref.watch(doubleTapProvider);
    final allApps = ref.watch(visibleInstalledAppsProvider);
    final themeColor = ref.read(themeColorProvider);
    final accent = themeColor.color;
    final isLight = themeColor.isLight;

    // Helper to get app name from package
    String subtitleFor(SwipeAction action, String? pkg) {
      if (action == SwipeAction.openApp && pkg != null) {
        final match = allApps.where((a) => a.packageName == pkg);
        if (match.isNotEmpty) {
          return '${l10n.swipeActionLabel(action)} · ${match.first.appName}';
        }
      }
      return l10n.swipeActionLabel(action);
    }

    String doubleTapSubtitle() {
      if (doubleTapConfig.action == DoubleTapAction.openApp &&
          doubleTapConfig.appPackage != null) {
        final match = allApps.where(
          (a) => a.packageName == doubleTapConfig.appPackage,
        );
        if (match.isNotEmpty) {
          return '${l10n.doubleTapLabel(doubleTapConfig.action)} · ${match.first.appName}';
        }
      }
      return l10n.doubleTapLabel(doubleTapConfig.action);
    }

    return _buildSettingsSection(
      title: l10n.settingsSectionGestures,
      accentColor: accent,
      items: [
        _buildSettingsItem(
          context,
          icon: Icons.arrow_downward_rounded,
          title: l10n.settingsSwipeDown,
          subtitle: subtitleFor(
            swipeConfig.swipeDown,
            swipeConfig.swipeDownApp,
          ),
          accentColor: accent,
          onTap: () => showSwipeActionPicker(
            context,
            ref,
            direction: l10n.settingsSwipeDown,
            current: swipeConfig.swipeDown,
            onSelect: (a, {String? appPackage}) => ref
                .read(swipeGestureProvider.notifier)
                .setSwipeDown(a, appPackage: appPackage),
          ),

          isLight: isLight,
        ),
        _buildSettingsItem(
          context,
          icon: Icons.arrow_upward_rounded,
          title: l10n.settingsSwipeUp,
          subtitle: subtitleFor(swipeConfig.swipeUp, swipeConfig.swipeUpApp),
          accentColor: accent,
          onTap: () => showSwipeActionPicker(
            context,
            ref,
            direction: l10n.settingsSwipeUp,
            current: swipeConfig.swipeUp,
            onSelect: (a, {String? appPackage}) => ref
                .read(swipeGestureProvider.notifier)
                .setSwipeUp(a, appPackage: appPackage),
          ),

          isLight: isLight,
        ),
        _buildSettingsItem(
          context,
          icon: Icons.touch_app_rounded,
          title: l10n.settingsDoubleTap,
          subtitle: doubleTapSubtitle(),
          accentColor: accent,
          onTap: () => _showDoubleTapActionPicker(context, ref),

          isLight: isLight,
        ),
        _buildKeyboardAutoOpenToggle(context, ref, accent),
      ],
    );
  }

  void _showDoubleTapActionPicker(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final gold = ref.read(themeColorProvider).color;
    final current = ref.read(doubleTapProvider).action;

    final emojiMap = <DoubleTapAction, IconData>{
      DoubleTapAction.lockScreen: Icons.lock_outline_rounded,
      DoubleTapAction.flashlight: Icons.flashlight_on_rounded,
      DoubleTapAction.openCamera: Icons.camera_alt_outlined,
      DoubleTapAction.openApp: Icons.launch_rounded,
      DoubleTapAction.expandNotifications: Icons.notifications_outlined,
      DoubleTapAction.quickAccess: Icons.bolt_rounded,
      DoubleTapAction.none: Icons.do_not_disturb_alt_rounded,
    };

    showModalBottomSheet(
      context: context,
      backgroundColor: context.sukoonColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final bottomPad =
            MediaQuery.of(ctx).viewInsets.bottom +
            MediaQuery.of(ctx).padding.bottom +
            16;
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 24, 20, bottomPad),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.settingsDoubleTap,
                style: TextStyle(
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.85,
                  ),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.settingsDoubleTapChooseHint,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: context.sukoonColors.textMuted,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 20),
              ...DoubleTapAction.values.map((action) {
                final selected = action == current;
                return GestureDetector(
                  onTap: () {
                    if (action == DoubleTapAction.openApp) {
                      Navigator.pop(ctx);
                      _showAppPickerForDoubleTap(context, ref);
                    } else {
                      ref.read(doubleTapProvider.notifier).setAction(action);
                      Navigator.pop(ctx);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? gold.withValues(alpha: 0.12)
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.03,
                            ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected
                            ? gold.withValues(alpha: 0.35)
                            : context.sukoonColors.textPrimary.withValues(
                                alpha: 0.05,
                              ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: selected
                                ? gold.withValues(alpha: 0.12)
                                : context.sukoonColors.textPrimary.withValues(
                                    alpha: 0.04,
                                  ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            emojiMap[action] ?? Icons.touch_app_rounded,
                            size: 18,
                            color: selected
                                ? gold
                                : context.sukoonColors.textPrimary.withValues(
                                    alpha: 0.55,
                                  ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.doubleTapLabel(action),
                                style: TextStyle(
                                  color: selected
                                      ? gold
                                      : context.sukoonColors.textPrimary
                                            .withValues(alpha: 0.8),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.doubleTapDescription(action),
                                style: TextStyle(
                                  color: context.sukoonColors.textMuted,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (selected)
                          Icon(
                            Icons.check_circle_rounded,
                            color: gold.withValues(alpha: 0.8),
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showAppPickerForDoubleTap(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final allApps = ref.read(visibleInstalledAppsProvider);
    final searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: context.sukoonColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            final query = ArabicTextUtils.normalizeForSearch(
              searchController.text,
            );
            final filtered = query.isEmpty
                ? allApps
                : allApps
                      .where(
                        (a) =>
                            ArabicTextUtils.normalizeForSearch(
                              a.appName,
                            ).contains(query) ||
                            ArabicTextUtils.normalizeForSearch(
                              a.displayName,
                            ).contains(query),
                      )
                      .toList();

            return DraggableScrollableSheet(
              initialChildSize: 0.65,
              minChildSize: 0.4,
              maxChildSize: 0.85,
              expand: false,
              builder: (_, scrollController) => Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  children: [
                    Text(
                      l10n.settingsChooseAppTitle,
                      style: TextStyle(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.85,
                        ),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.settingsChooseAppDoubleTapSubtitle,
                      style: TextStyle(
                        color: context.sukoonColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: searchController,
                      onChanged: (_) => setState(() {}),
                      style: TextStyle(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.85,
                        ),
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.commonSearchApps,
                        hintStyle: TextStyle(
                          color: context.sukoonColors.textMuted,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: context.sukoonColors.textPrimary.withValues(
                            alpha: 0.3,
                          ),
                          size: 20,
                        ),
                        filled: true,
                        fillColor: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.05,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final app = filtered[i];
                          return GestureDetector(
                            onTap: () {
                              ref
                                  .read(doubleTapProvider.notifier)
                                  .setAction(
                                    DoubleTapAction.openApp,
                                    appPackage: app.packageName,
                                  );
                              Navigator.pop(ctx);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 13,
                              ),
                              decoration: BoxDecoration(
                                color: context.sukoonColors.textPrimary
                                    .withValues(alpha: 0.03),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                app.appName,
                                style: TextStyle(
                                  color: context.sukoonColors.textPrimary
                                      .withValues(alpha: 0.8),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSettingsItem(
    BuildContext context, {
    IconData? icon,
    Widget? iconWidget,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Color? accentColor,
    int badge = 0,
    bool isLight = false,
  }) {
    final accent = accentColor ?? const Color(0xFFC2A366);
    final primaryText = context.sukoonColors.textPrimary;
    final itemBg = context.sukoonColors.surface;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: itemBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // Icon with optional badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: iconWidget != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(9),
                          child: iconWidget,
                        )
                      : Icon(
                          icon ?? Icons.circle_outlined,
                          color: accent.withValues(alpha: 0.6),
                          size: 18,
                        ),
                ),
                if (badge > 0)
                  PositionedDirectional(
                    top: -4,
                    end: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Center(
                        child: Text(
                          badge > 99 ? '99+' : '$badge',
                          style: TextStyle(
                            color: context.sukoonColors.onAccent,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: primaryText.withValues(alpha: 0.85),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: context.sukoonColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                Icons.chevron_right,
                color: primaryText.withValues(alpha: 0.2),
                size: 18,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicatorToggle(BuildContext context, WidgetRef ref) {
    final isEnabled = ref.watch(pageIndicatorProvider);
    final themeColor = ref.watch(themeColorProvider);
    final accent = themeColor.color;
    final primaryText = context.sukoonColors.textPrimary;
    final itemBg = context.sukoonColors.surface;
    final toggleTrackOff = context.sukoonColors.border;
    final toggleThumbOff = context.sukoonColors.textMuted;
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: itemBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.more_horiz_rounded,
              color: accent.withValues(alpha: 0.6),
              size: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.settingsPageIndicator,
                  style: TextStyle(
                    color: primaryText.withValues(alpha: 0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  isEnabled
                      ? context.l10n.settingsPageIndicatorOn
                      : context.l10n.settingsPageIndicatorOff,
                  style: TextStyle(
                    color: context.sukoonColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              ref.read(pageIndicatorProvider.notifier).toggle();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 24,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isEnabled
                    ? accent.withValues(alpha: 0.3)
                    : toggleTrackOff,
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: isEnabled
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isEnabled ? accent : toggleThumbOff,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBarToggle(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(displaySettingsProvider);
    final isEnabled = settings.showStatusBar;
    final themeColor = ref.watch(themeColorProvider);
    final accent = themeColor.color;
    final primaryText = context.sukoonColors.textPrimary;
    final itemBg = context.sukoonColors.surface;
    final toggleTrackOff = context.sukoonColors.border;
    final toggleThumbOff = context.sukoonColors.textMuted;
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: itemBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.signal_cellular_alt_rounded,
              color: accent.withValues(alpha: 0.6),
              size: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.settingsStatusBar,
                  style: TextStyle(
                    color: primaryText.withValues(alpha: 0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  isEnabled
                      ? context.l10n.settingsStatusBarOn
                      : context.l10n.settingsStatusBarOff,
                  style: TextStyle(
                    color: context.sukoonColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              ref
                  .read(displaySettingsProvider.notifier)
                  .setShowStatusBar(!isEnabled);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 24,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isEnabled
                    ? accent.withValues(alpha: 0.3)
                    : toggleTrackOff,
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: isEnabled
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isEnabled ? accent : toggleThumbOff,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyboardAutoOpenToggle(
    BuildContext context,
    WidgetRef ref,
    Color accent,
  ) {
    final isEnabled = ref.watch(keyboardAutoOpenProvider);
    final primaryText = context.sukoonColors.textPrimary;
    final itemBg = context.sukoonColors.surface;
    final toggleTrackOff = context.sukoonColors.border;
    final toggleThumbOff = context.sukoonColors.textMuted;
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: itemBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.keyboard_rounded,
              color: accent.withValues(alpha: 0.6),
              size: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.settingsAutoOpenKeyboard,
                  style: TextStyle(
                    color: primaryText.withValues(alpha: 0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  isEnabled
                      ? context.l10n.settingsAutoOpenKeyboardOn
                      : context.l10n.settingsAutoOpenKeyboardOff,
                  style: TextStyle(
                    color: context.sukoonColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              ref.read(keyboardAutoOpenProvider.notifier).toggle();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 24,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isEnabled
                    ? accent.withValues(alpha: 0.3)
                    : toggleTrackOff,
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: isEnabled
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isEnabled ? accent : toggleThumbOff,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTimeFormatDialog(
    BuildContext context,
    WidgetRef ref,
    TimeFormat currentFormat,
  ) {
    final l10n = context.l10n;
    final accent = ref.read(themeColorProvider).color;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: context.sukoonColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: accent.withValues(alpha: 0.15)),
          ),
          title: Text(
            l10n.settingsTimeFormat,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTimeFormatOption(
                context,
                ref,
                l10n.timeFormat12Hour,
                TimeFormat.hour12,
                currentFormat,
              ),
              const SizedBox(height: 8),
              _buildTimeFormatOption(
                context,
                ref,
                l10n.timeFormat24Hour,
                TimeFormat.hour24,
                currentFormat,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimeFormatOption(
    BuildContext context,
    WidgetRef ref,
    String label,
    TimeFormat format,
    TimeFormat currentFormat,
  ) {
    final isSelected = format == currentFormat;
    final gold = ref.read(themeColorProvider).color;
    return InkWell(
      onTap: () {
        ref.read(timeFormatProvider.notifier).setTimeFormat(format);
        Navigator.of(context).pop();
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        decoration: BoxDecoration(
          color: isSelected ? gold.withValues(alpha: 0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? gold.withValues(alpha: 0.3)
                : context.sukoonColors.textPrimary.withValues(alpha: 0.06),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected
                  ? gold
                  : context.sukoonColors.textPrimary.withValues(alpha: 0.3),
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? context.sukoonColors.textPrimary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.6),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRateUsBanner(BuildContext context, {required bool isLight}) {
    final primaryText = context.sukoonColors.textPrimary;
    final bannerBg = context.sukoonColors.surface;
    return InkWell(
      onTap: () async {
        await showRateSukoonPage(context);
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bannerBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.amber.withValues(alpha: 0.10),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.withValues(alpha: 0.15)),
              ),
              child: Icon(
                Icons.star_rounded,
                size: 22,
                color: Colors.amber.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.settingsRateSukoon,
                    style: TextStyle(
                      color: primaryText.withValues(alpha: 0.9),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    context.l10n.settingsRateSukoonSubtitle,
                    style: TextStyle(
                      color: context.sukoonColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // 3 mini stars
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                3,
                (_) => Padding(
                  padding: const EdgeInsetsDirectional.only(start: 1),
                  child: Icon(
                    Icons.star_rounded,
                    size: 14,
                    color: Colors.amber.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportBanner(BuildContext context, AppThemeColor currentTheme) {
    final accent = currentTheme.color;
    final primaryText = context.sukoonColors.textPrimary;
    final bannerBg = context.sukoonColors.surface;
    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const DonationScreen()));
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bannerBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withValues(alpha: 0.15), width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Image.asset(
                  'assets/app_icon.png',
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.settingsSupportSukoon,
                    style: TextStyle(
                      color: primaryText.withValues(alpha: 0.9),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    context.l10n.settingsSupportSukoonSubtitle,
                    style: TextStyle(
                      color: context.sukoonColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: accent.withValues(alpha: 0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _showHadithDownloadDialog(
    BuildContext context,
    WidgetRef ref,
    Color accent,
  ) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          final stats = ref.watch(offlineContentProvider);
          return AlertDialog(
            backgroundColor: context.sukoonColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: accent.withValues(alpha: 0.1)),
            ),
            title: Row(
              children: [
                Icon(Icons.cloud_download_rounded, color: accent, size: 24),
                const SizedBox(width: 12),
                Text(
                  l10n.settingsOfflineHadithTitle,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (stats.isDownloading) ...[
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      color: accent,
                      backgroundColor: accent.withValues(alpha: 0.1),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      stats.currentItem ?? l10n.settingsDownloading,
                      style: TextStyle(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: .7,
                        ),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ] else ...[
                    Text(
                      l10n.settingsSelectCollectionOffline,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: HadithCollection.collections.length,
                        itemBuilder: (context, i) {
                          final c = HadithCollection.collections[i];
                          final isDownloaded =
                              stats.downloadedCollections[c.id] ?? false;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              c.name,
                              style: TextStyle(
                                color: context.sukoonColors.textPrimary,
                                fontSize: 14,
                              ),
                            ),
                            subtitle: Text(
                              l10n.settingsHadithsCount(c.totalHadiths),
                              style: TextStyle(
                                color: context.sukoonColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                            trailing: isDownloaded
                                ? Icon(
                                    Icons.check_circle_rounded,
                                    color: accent,
                                    size: 18,
                                  )
                                : Icon(
                                    Icons.download_rounded,
                                    color: accent.withValues(alpha: 0.5),
                                    size: 18,
                                  ),
                            onTap: isDownloaded
                                ? null
                                : () {
                                    ref
                                        .read(offlineContentProvider.notifier)
                                        .downloadBook(c);
                                  },
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  stats.isDownloading
                      ? l10n.settingsRunInBackground
                      : l10n.commonClose,
                  style: TextStyle(color: accent),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _confirmClearHadithCache(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.red, width: 0.5),
        ),
        title: Text(
          l10n.settingsClearCacheTitle,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 18,
          ),
        ),
        content: Text(
          l10n.settingsClearCacheBody,
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: .7),
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              l10n.commonCancel,
              style: TextStyle(color: context.sukoonColors.textMuted),
            ),
          ),
          TextButton(
            onPressed: () {
              ref.read(offlineContentProvider.notifier).clearHadithCache();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.settingsOfflineHadithsCleared),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(
              l10n.commonClearAll,
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
