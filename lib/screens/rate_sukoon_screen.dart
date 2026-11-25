import '../theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../utils/review_helper.dart';

const _feedbackUrl = 'https://chat.whatsapp.com/FY0RsAPri7sENTWFtxC1GK';

/// Opens the review page and only requests a store review after an explicit tap.
Future<void> showRateSukoonPage(BuildContext context) async {
  final shouldRate = await Navigator.of(context).push<bool>(
    MaterialPageRoute<bool>(builder: (_) => const RateSukoonScreen()),
  );
  if (shouldRate == true && context.mounted) {
    await requestSukoonReview();
  }
}

class RateSukoonScreen extends StatelessWidget {
  const RateSukoonScreen({super.key});

  Future<void> _shareFeedback(BuildContext context) async {
    try {
      final opened = await launchUrl(
        Uri.parse(_feedbackUrl),
        mode: LaunchMode.externalApplication,
      );
      if (opened && context.mounted) {
        Navigator.of(context).pop(false);
        return;
      }
    } on Exception {
      // Keep the page available if the device cannot open the feedback link.
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.reviewFeedbackUnavailable)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      appBar: AppBar(
        title: Text(
          l10n.settingsRateSukoon,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: context.sukoonColors.background,
        foregroundColor: context.sukoonColors.textPrimary,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 18, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.dashboardThanksSukoon,
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 34,
                      height: 1.14,
                      color: context.sukoonColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.dashboardRatingExplanation,
                    style: TextStyle(
                      color: context.sukoonColors.textSecondary,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _ImprovementCard(l10n: l10n),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.only(top: 2),
                        child: Icon(
                          Icons.info_outline_rounded,
                          color: context.sukoonColors.textSecondary,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          l10n.dashboardFeedbackFirst,
                          style: TextStyle(
                            color: context.sukoonColors.textSecondary,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.sukoonColors.accent,
                      foregroundColor: context.sukoonColors.onAccent,
                      minimumSize: const Size.fromHeight(52),
                    ),
                    icon: const Icon(Icons.star_rounded, size: 20),
                    label: Text(l10n.settingsRateSukoon),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => _shareFeedback(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: context.sukoonColors.accent,
                      side: BorderSide(color: context.sukoonColors.accent),
                      minimumSize: const Size.fromHeight(50),
                    ),
                    icon: const Icon(Icons.forum_outlined, size: 19),
                    label: Text(l10n.dashboardShareFeedback),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ImprovementCard extends StatelessWidget {
  const _ImprovementCard({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final priorities = [
      (Icons.menu_book_rounded, l10n.dashboardImproveQuranSeerah),
      (Icons.center_focus_strong_rounded, l10n.dashboardImproveFocus),
      (Icons.favorite_border_rounded, l10n.dashboardImproveDhikrDua),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.sukoonColors.accentSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              label: l10n.settingsRateSukoon,
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (_) => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      child: Icon(
                        Icons.star_rounded,
                        color: context.sukoonColors.accent,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.dashboardConstantlyImproving,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < priorities.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    priorities[i].$1,
                    size: 18,
                    color: context.sukoonColors.accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      priorities[i].$2,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
