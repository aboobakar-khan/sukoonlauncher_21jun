import '../theme/app_palette.dart';
import '../utils/arabic_text_utils.dart';
import '../l10n/dashboard_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/qadha_provider.dart';
import '../providers/theme_provider.dart';

/// Qadha Estimation Wizard — calm, one-question-per-screen guided flow
/// to help users estimate their lifetime missed prayers.
class QadhaEstimationWizard extends ConsumerStatefulWidget {
  const QadhaEstimationWizard({super.key});

  @override
  ConsumerState<QadhaEstimationWizard> createState() =>
      _QadhaEstimationWizardState();
}

class _QadhaEstimationWizardState extends ConsumerState<QadhaEstimationWizard> {
  final _pageController = PageController();
  int _currentPage = 0;

  // Wizard answers
  int? _yearsNotPraying;
  String? _missFrequency;
  String? _estimationStyle;
  int? _estimatedTotal;

  // Custom year input
  final _customYearController = TextEditingController();
  bool _showCustomYear = false;

  @override
  void dispose() {
    _pageController.dispose();
    _customYearController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.animateToPage(
        _currentPage - 1,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = ref.watch(themeColorProvider).color;

    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with back + progress
            _buildTopBar(accent),

            // Pages
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _currentPage = i),
                children: [
                  _buildStep1(accent),
                  _buildStep2(accent),
                  _buildStep3(accent),
                  _buildResultPage(accent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(Color accent) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: _prevPage,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: context.sukoonColors.textPrimary,
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.dashboardQadhaEstimation,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: (_currentPage + 1) / 4,
                    backgroundColor: context.sukoonColors.textPrimary
                        .withValues(alpha: 0.06),
                    valueColor: AlwaysStoppedAnimation(
                      accent.withValues(alpha: 0.6),
                    ),
                    minHeight: 3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // STEP 1: When did you start praying regularly?
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildStep1(Color accent) {
    final options = [
      {
        'label': context.l10n.dashboardAlwaysPrayed,
        'years': 0,
        'sub': context.l10n.dashboardAlhamdulillah,
      },
      {
        'label': context.l10n.dashboardLastYear,
        'years': 1,
        'sub': context.l10n.dashboardStartedRecently,
      },
      {
        'label': context.l10n.dashboardLast3Years,
        'years': 3,
        'sub': context.l10n.dashboardFewYearsAgo,
      },
      {
        'label': context.l10n.dashboardLast5Years,
        'years': 5,
        'sub': context.l10n.dashboardHalfDecade,
      },
      {
        'label': context.l10n.dashboardMore5Years,
        'years': 10,
        'sub': context.l10n.dashboardLongTime,
      },
      {
        'label': context.l10n.zenCustomChip,
        'years': -1,
        'sub': context.l10n.dashboardEnterExactYears,
      },
    ];

    return _buildQuestionPage(
      icon: Icons.calendar_today_rounded,
      question: context.l10n.dashboardQadhaWhen,
      subtitle: context.l10n.dashboardQadhaWhenHint,
      accent: accent,
      child: Column(
        children: [
          ...options.map((opt) {
            final years = opt['years'] as int;
            final isSelected = !_showCustomYear && _yearsNotPraying == years;
            final isCustom = years == -1;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () {
                  if (isCustom) {
                    setState(() => _showCustomYear = true);
                  } else {
                    setState(() {
                      _yearsNotPraying = years;
                      _showCustomYear = false;
                    });
                    if (years == 0) {
                      // No qadha needed
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(context.l10n.dashboardQadhaNone),
                          backgroundColor: accent.withValues(alpha: 0.8),
                        ),
                      );
                      return;
                    }
                    Future.delayed(
                      const Duration(milliseconds: 300),
                      _nextPage,
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? accent.withValues(alpha: 0.12)
                        : context.sukoonColors.textPrimary.withValues(
                            alpha: 0.03,
                          ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? accent.withValues(alpha: 0.4)
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.06,
                            ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.dashboardLabel(
                                opt['label'] as String,
                              ),
                              style: TextStyle(
                                color: isSelected
                                    ? accent
                                    : context.sukoonColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              context.l10n.dashboardLabel(opt['sub'] as String),
                              style: TextStyle(
                                color: context.sukoonColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          Icons.check_circle_rounded,
                          color: accent,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
          // Custom year input
          if (_showCustomYear) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _customYearController,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9٠-٩۰-۹]')),
                    ],
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                      hintText: context.l10n.dashboardYearsNotPraying,
                      hintStyle: TextStyle(
                        color: context.sukoonColors.textSecondary,
                      ),
                      filled: true,
                      fillColor: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.04,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: accent.withValues(alpha: 0.3),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: context.sukoonColors.textPrimary.withValues(
                            alpha: 0.08,
                          ),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: accent.withValues(alpha: 0.5),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    final years =
                        int.tryParse(
                          ArabicTextUtils.normalizeForSearch(
                            _customYearController.text,
                          ),
                        ) ??
                        0;
                    if (years > 0) {
                      setState(() {
                        _yearsNotPraying = years;
                      });
                      _nextPage();
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: accent.withValues(alpha: 0.3)),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: accent,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // STEP 2: How often did you miss?
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildStep2(Color accent) {
    final options = [
      {
        'label': context.l10n.dashboardRarely,
        'value': 'rarely',
        'sub': context.l10n.dashboardMissedFew,
        'icon': Icons.spa_outlined,
      },
      {
        'label': context.l10n.dashboardSometimes,
        'value': 'sometimes',
        'sub': context.l10n.dashboardMissedRegular,
        'icon': Icons.cloud_outlined,
      },
      {
        'label': context.l10n.dashboardOften,
        'value': 'often',
        'sub': context.l10n.dashboardMissedMost,
        'icon': Icons.nights_stay_outlined,
      },
      {
        'label': context.l10n.dashboardAlmostAll,
        'value': 'almost_all',
        'sub': context.l10n.dashboardRarelyPrayed,
        'icon': Icons.dark_mode_outlined,
      },
    ];

    return _buildQuestionPage(
      icon: Icons.timeline_rounded,
      question: context.l10n.dashboardQadhaFrequency,
      subtitle: context.l10n.dashboardQadhaHonesty,
      accent: accent,
      child: Column(
        children: options.map((opt) {
          final isSelected = _missFrequency == opt['value'];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () {
                setState(() => _missFrequency = opt['value'] as String);
                Future.delayed(const Duration(milliseconds: 300), _nextPage);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? accent.withValues(alpha: 0.12)
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.03,
                        ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected
                        ? accent.withValues(alpha: 0.4)
                        : context.sukoonColors.textPrimary.withValues(
                            alpha: 0.06,
                          ),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      opt['icon'] as IconData,
                      color: isSelected
                          ? accent
                          : context.sukoonColors.textSecondary,
                      size: 22,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.dashboardLabel(opt['label'] as String),
                            style: TextStyle(
                              color: isSelected
                                  ? accent
                                  : context.sukoonColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.l10n.dashboardLabel(opt['sub'] as String),
                            style: TextStyle(
                              color: context.sukoonColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(Icons.check_circle_rounded, color: accent, size: 20),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // STEP 3: Choose estimation style
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildStep3(Color accent) {
    final options = [
      {
        'label': context.l10n.dashboardConservative,
        'value': 'conservative',
        'sub': context.l10n.dashboardLowerEstimate,
        'icon': Icons.shield_outlined,
      },
      {
        'label': context.l10n.dashboardBalanced,
        'value': 'balanced',
        'sub': context.l10n.dashboardMiddleEstimate,
        'icon': Icons.balance_rounded,
      },
      {
        'label': context.l10n.dashboardStrict,
        'value': 'strict',
        'sub': context.l10n.dashboardHigherEstimate,
        'icon': Icons.gavel_rounded,
      },
    ];

    return _buildQuestionPage(
      icon: Icons.tune_rounded,
      question: context.l10n.dashboardQadhaChooseStyle,
      subtitle: context.l10n.dashboardQadhaStyleHint,
      accent: accent,
      child: Column(
        children: options.map((opt) {
          final isSelected = _estimationStyle == opt['value'];
          final isBalanced = opt['value'] == 'balanced';
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _estimationStyle = opt['value'] as String;
                  _estimatedTotal = QadhaEstimation.calculate(
                    yearsNotPraying: _yearsNotPraying ?? 0,
                    missFrequency: _missFrequency ?? 'sometimes',
                    estimationStyle: _estimationStyle!,
                  );
                });
                Future.delayed(const Duration(milliseconds: 300), _nextPage);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? accent.withValues(alpha: 0.12)
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.03,
                        ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected
                        ? accent.withValues(alpha: 0.4)
                        : isBalanced
                        ? accent.withValues(alpha: 0.15)
                        : context.sukoonColors.textPrimary.withValues(
                            alpha: 0.06,
                          ),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      opt['icon'] as IconData,
                      color: isSelected
                          ? accent
                          : context.sukoonColors.textSecondary,
                      size: 22,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                context.l10n.dashboardLabel(
                                  opt['label'] as String,
                                ),
                                style: TextStyle(
                                  color: isSelected
                                      ? accent
                                      : context.sukoonColors.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (isBalanced) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: accent.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    context.l10n.dashboardRecommended,
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      color: accent,
                                      letterSpacing:
                                          Localizations.localeOf(
                                                context,
                                              ).languageCode ==
                                              'ar'
                                          ? 0
                                          : 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.l10n.dashboardLabel(opt['sub'] as String),
                            style: TextStyle(
                              color: context.sukoonColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(Icons.check_circle_rounded, color: accent, size: 20),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // RESULT PAGE
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildResultPage(Color accent) {
    final total = _estimatedTotal ?? 0;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 40, 24, 24),
      child: Column(
        children: [
          const Spacer(),

          // Glowing circle with number
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.06),
              border: Border.all(
                color: accent.withValues(alpha: 0.15),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.08),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '~${_formatNumber(total)}',
                  style: TextStyle(
                    color: accent,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    letterSpacing:
                        Localizations.localeOf(context).languageCode == 'ar'
                        ? 0
                        : -1,
                  ),
                ),
                Text(
                  context.l10n.dashboardPrayersLower,
                  style: TextStyle(
                    color: context.sukoonColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          Text(
            context.l10n.dashboardEstimatedQadha,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          // Breakdown
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBreakdownItem(
                  '${_yearsNotPraying ?? 0}',
                  context.l10n.dashboardYears,
                  accent,
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.08,
                  ),
                ),
                _buildBreakdownItem(
                  context.l10n.dashboardLabel(
                    (_missFrequency ?? '')
                        .replaceAll('_', ' ')
                        .replaceFirstMapped(
                          RegExp(r'^.'),
                          (m) => m[0]!.toUpperCase(),
                        ),
                  ),
                  context.l10n.dashboardFrequency,
                  accent,
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.08,
                  ),
                ),
                _buildBreakdownItem(
                  context.l10n.dashboardLabel(
                    (_estimationStyle ?? '').replaceFirstMapped(
                      RegExp(r'^.'),
                      (m) => m[0]!.toUpperCase(),
                    ),
                  ),
                  context.l10n.dashboardStyle,
                  accent,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Note
          Text(
            context.l10n.dashboardQadhaEstimateNotice,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.sukoonColors.textSecondary,
              fontSize: 13,
              height: 1.5,
              fontStyle: FontStyle.italic,
            ),
          ),

          const Spacer(),

          // Accept button
          GestureDetector(
            onTap: () {
              final estimation = QadhaEstimation(
                yearsNotPraying: _yearsNotPraying ?? 0,
                missFrequency: _missFrequency ?? 'sometimes',
                estimationStyle: _estimationStyle ?? 'balanced',
                estimatedTotal: total,
              );
              ref
                  .read(qadhaRecordProvider.notifier)
                  .applyEstimation(estimation);
              Navigator.pop(context);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: accent.withValues(alpha: 0.35)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_rounded, color: accent, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.dashboardAcceptEstimate,
                    style: TextStyle(
                      color: accent,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Edit manually
          GestureDetector(
            onTap: () {
              // Close wizard, go back so the manual setup shows
              Navigator.pop(context, 'manual');
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  context.l10n.dashboardEditManually,
                  style: TextStyle(
                    color: context.sukoonColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(String value, String label, Color accent) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: accent,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: context.sukoonColors.textSecondary,
            fontSize: 10,
            letterSpacing: Localizations.localeOf(context).languageCode == 'ar'
                ? 0
                : 0.5,
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SHARED QUESTION LAYOUT
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildQuestionPage({
    required IconData icon,
    required String question,
    required String subtitle,
    required Color accent,
    required Widget child,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 40, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accent, size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            question,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.2,
              letterSpacing:
                  Localizations.localeOf(context).languageCode == 'ar'
                  ? 0
                  : -0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              color: context.sukoonColors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          child,
        ],
      ),
    );
  }

  String _formatNumber(int n) {
    if (n >= 1000) {
      return '${(n / 1000).toStringAsFixed(1)}k'.replaceAll('.0k', 'k');
    }
    return '$n';
  }
}
