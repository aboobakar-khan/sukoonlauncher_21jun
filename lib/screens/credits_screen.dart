import '../theme/app_palette.dart';
import '../utils/arabic_text_utils.dart';
import '../l10n/l10n.dart';
import 'package:flutter/material.dart';
import '../widgets/swipe_back_wrapper.dart';

/// Credits & Licenses Screen - Attribution for Qur'an and other resources
class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: context.sukoonColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: _buildCreditsContent(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Icon(
              Icons.arrow_back,
              color: context.sukoonColors.textPrimary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/app_icon.png',
              width: 32,
              height: 32,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              context.l10n.creditsText0,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w300,
                letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreditsContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Qur'an ─────────────────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText1,
          content: context.l10n.creditsText2,
        ),
        const SizedBox(height: 20),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText3,
          description: context.l10n.creditsText4,
          license: 'Public Domain',
        ),
        const SizedBox(height: 16),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText5,
          description: context.l10n.creditsText6,
          license: 'Public Domain / Open License',
        ),
        const SizedBox(height: 16),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText7,
          description: context.l10n.creditsText8,
          license: 'Various Open Licenses',
        ),
        const SizedBox(height: 32),
        Divider(
          color: context.sukoonColors.textPrimary.withValues(alpha: .24),
          thickness: 1,
        ),
        const SizedBox(height: 32),

        // ── Prayer Times ───────────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText9,
          content: context.l10n.creditsText10,
        ),
        const SizedBox(height: 20),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText11,
          description: context.l10n.creditsText12,
          license: 'Free Public API',
        ),
        const SizedBox(height: 32),
        Divider(
          color: context.sukoonColors.textPrimary.withValues(alpha: .24),
          thickness: 1,
        ),
        const SizedBox(height: 32),

        // ── Audio ──────────────────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText13,
          content: context.l10n.creditsText14,
        ),
        const SizedBox(height: 20),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText15,
          description: context.l10n.creditsText16,
          license: 'Royalty-Free / Creative Commons',
        ),
        const SizedBox(height: 32),
        Divider(
          color: context.sukoonColors.textPrimary.withValues(alpha: .24),
          thickness: 1,
        ),
        const SizedBox(height: 32),

        // ── Design & Icons ─────────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText17,
          content: context.l10n.creditsText18,
        ),
        const SizedBox(height: 20),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText19,
          description: context.l10n.creditsText20,
          license: 'Apache License 2.0',
        ),
        const SizedBox(height: 16),
        _buildLicenseCard(
          context,
          title: 'Google Fonts',
          description: context.l10n.creditsText22,
          license: 'Apache License 2.0 / SIL Open Font License',
        ),
        const SizedBox(height: 16),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText23,
          description: context.l10n.creditsText24,
          license: 'Apache License 2.0',
        ),
        const SizedBox(height: 32),
        Divider(
          color: context.sukoonColors.textPrimary.withValues(alpha: .24),
          thickness: 1,
        ),
        const SizedBox(height: 32),

        // ── Payment ────────────────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText25,
          content: context.l10n.creditsText26,
        ),
        const SizedBox(height: 20),
        _buildLicenseCard(
          context,
          title: 'Razorpay',
          description: context.l10n.creditsText28,
          license: 'Razorpay SDK License',
        ),
        const SizedBox(height: 32),
        Divider(
          color: context.sukoonColors.textPrimary.withValues(alpha: .24),
          thickness: 1,
        ),
        const SizedBox(height: 32),

        // ── Open-Source Packages ────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText29,
          content: context.l10n.creditsText30,
        ),
        const SizedBox(height: 20),
        _buildLicenseCard(
          context,
          title: 'Flutter & Dart',
          description: context.l10n.creditsText32,
          license: 'BSD 3-Clause License',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: 'flutter_riverpod',
          description: context.l10n.creditsText34,
          license: 'MIT License',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: 'Hive & hive_flutter',
          description: context.l10n.creditsText36,
          license: 'Apache License 2.0',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: 'geolocator',
          description: context.l10n.creditsText38,
          license: 'MIT License',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: 'flutter_local_notifications',
          description: context.l10n.creditsText40,
          license: 'BSD 3-Clause License',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: 'android_alarm_manager_plus',
          description: context.l10n.creditsText42,
          license: 'BSD 3-Clause License',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: 'audioplayers',
          description: context.l10n.creditsText44,
          license: 'MIT License',
        ),
        const SizedBox(height: 12),
        _buildLicenseCard(
          context,
          title: context.l10n.creditsText45,
          description:
              'intl, hijri, table_calendar, uuid, http, share_plus, connectivity_plus, '
              'image_picker, file_picker, in_app_update, installed_apps, '
              'shared_preferences, permission_handler, url_launcher, timezone.',
          license: 'Various (BSD / MIT / Apache)',
        ),
        const SizedBox(height: 12),
        // Link to Flutter's built-in license page
        GestureDetector(
          onTap: () {
            showLicensePage(
              context: context,
              applicationName: context.l10n.appTitle,
              applicationVersion: '1.2.6',
              applicationLegalese:
                  '© 2026 Sukoon Launcher. All rights reserved.',
            );
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.15),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.open_in_new,
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.6,
                  ),
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  context.l10n.creditsText47,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.7,
                    ),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 32),
        Divider(
          color: context.sukoonColors.textPrimary.withValues(alpha: .24),
          thickness: 1,
        ),
        const SizedBox(height: 32),

        // ── Acknowledgments ────────────────────────────────────
        _buildSection(
          context,
          title: context.l10n.creditsText48,
          content: context.l10n.creditsText49,
        ),
        const SizedBox(height: 32),
        _buildDisclaimerCard(context),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.5),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          content,
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.7),
            fontSize: 14,
            height: 1.6,
            letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.3),
          ),
        ),
      ],
    );
  }

  Widget _buildLicenseCard(
    BuildContext context, {
    required String title,
    required String description,
    required String license,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.3),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.7),
              fontSize: 13,
              height: 1.5,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.2),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              context.l10n.creditsLicenseLabel(license),
              style: TextStyle(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimerCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue.shade300, size: 20),
              const SizedBox(width: 8),
              Text(
                context.l10n.creditsText51,
                style: TextStyle(
                  color: context.sukoonColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: ArabicTextUtils.safeLetterSpacing(
                    context,
                    0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.creditsText52,
            style: TextStyle(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.8),
              fontSize: 13,
              height: 1.5,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.2),
            ),
          ),
        ],
      ),
    );
  }
}
