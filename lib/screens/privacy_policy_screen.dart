import '../theme/app_palette.dart';
import '../utils/arabic_text_utils.dart';
import '../l10n/l10n.dart';
import 'package:flutter/material.dart';
import '../widgets/swipe_back_wrapper.dart';

/// Privacy Policy Screen - Full privacy policy for Play Store & Razorpay compliance
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
                  child: _buildPrivacyPolicyContent(context),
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
          Expanded(
            child: Text(
              context.l10n.privacyText0,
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

  Widget _buildPrivacyPolicyContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSection(
          context,
          title: context.l10n.privacyText1,
          content: context.l10n.privacyText2,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText3,
          content: context.l10n.privacyText4,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText5,
          content: context.l10n.privacyText6,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText7,
          content: context.l10n.privacyText8,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText9,
          content: context.l10n.privacyText10,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText11,
          content: context.l10n.privacyText12,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText13,
          content: context.l10n.privacyText14,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText15,
          content: context.l10n.privacyText16,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText17,
          content: context.l10n.privacyText18,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText19,
          content: context.l10n.privacyText20,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText21,
          content: context.l10n.privacyText22,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText23,
          content: context.l10n.privacyText24,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText25,
          content: context.l10n.privacyText26,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText27,
          content: context.l10n.privacyText28,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText29,
          content: context.l10n.privacyText30,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText31,
          content: context.l10n.privacyText32,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText33,
          content: context.l10n.privacyText34,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText35,
          content: context.l10n.privacyText36,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText37,
          content: context.l10n.privacyText38,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText39,
          content: context.l10n.privacyText40,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          title: context.l10n.privacyText41,
          content: context.l10n.privacyText42,
        ),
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
            fontSize: 16,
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
}
