import '../theme/app_palette.dart';
import '../l10n/locale_formats.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../l10n/l10n.dart';
import '../providers/prayer_provider.dart';
import '../providers/premium_provider.dart';
import '../models/prayer_record.dart';
import '../utils/arabic_text_utils.dart';
import '../widgets/year_dots_analytics.dart';
import '../widgets/swipe_back_wrapper.dart';
import '../providers/qadha_provider.dart';
import '../screens/qadha_estimation_wizard.dart';
import 'premium_paywall_screen.dart';

/// Prayer Analytics Dashboard - Redesigned for minimalism & professional UX
class PrayerHistoryDashboard extends ConsumerStatefulWidget {
  const PrayerHistoryDashboard({super.key});

  @override
  ConsumerState<PrayerHistoryDashboard> createState() =>
      _PrayerHistoryDashboardState();
}

class _PrayerHistoryDashboardState extends ConsumerState<PrayerHistoryDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedYear = DateTime.now().year;
  int _selectedMonth = DateTime.now().month;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPremium = ref.watch(premiumProvider).isPremium;
    if (!isPremium) return _buildLockedScreen(context);

    final recordsMap = ref.watch(prayerRecordsMapProvider);
    final records = ref.watch(prayerRecordListProvider);

    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: context.sukoonColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _OverviewTab(recordsMap: recordsMap, records: records),
                    const _QadhaTab(),
                    _CalendarTab(
                      recordsMap: recordsMap,
                      selectedYear: _selectedYear,
                      selectedMonth: _selectedMonth,
                      onMonthChanged: (y, m) => setState(() {
                        _selectedYear = y;
                        _selectedMonth = m;
                      }),
                    ),
                    _AchievementsTab(recordsMap: recordsMap),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLockedScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: context.sukoonColors.accent.withValues(
                            alpha: 0.08,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.lock_outline,
                          color: context.sukoonColors.accent,
                          size: 36,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        context.l10n.prayerAnalyticsTitle,
                        style: TextStyle(
                          color: context.sukoonColors.textPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.l10n.prayerAnalyticsPaywallSub,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: context.sukoonColors.textSecondary,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PremiumPaywallScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 15,
                          ),
                          decoration: BoxDecoration(
                            color: context.sukoonColors.accent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            context.l10n.prayerAnalyticsUpgrade,
                            style: TextStyle(
                              color: context.sukoonColors.onAccent,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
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
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.prayerAnalyticsTitle,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  l10n.prayerAnalyticsHeaderSub,
                  style: TextStyle(
                    color: context.sukoonColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: context.sukoonColors.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: context.sukoonColors.accent.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.workspace_premium_rounded,
                  color: context.sukoonColors.accent,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  l10n.badgePro,
                  style: TextStyle(
                    color: context.sukoonColors.accent,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.04),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: context.sukoonColors.accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        dividerColor: Colors.transparent,
        labelColor: context.sukoonColors.accent,
        unselectedLabelColor: context.sukoonColors.textSecondary,
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        tabs: [
          Tab(text: context.l10n.prayerAnalyticsTabOverview),
          Tab(text: context.l10n.prayerAnalyticsTabQadha),
          Tab(text: context.l10n.prayerAnalyticsTabCalendar),
          Tab(text: context.l10n.prayerAnalyticsTabAchievements),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// OVERVIEW TAB - Stats, streaks, insights
// ═══════════════════════════════════════════════════════════════════════════════
class _OverviewTab extends StatelessWidget {
  final Map<String, PrayerRecord> recordsMap;
  final List<PrayerRecord> records;

  const _OverviewTab({required this.recordsMap, required this.records});

  @override
  Widget build(BuildContext context) {
    final stats = _calculateStats();

    final todayKey = _formatDate(DateTime.now());
    final todayCount = recordsMap[todayKey]?.completedCount ?? 0;

    int monthlyTotal = 0;
    final now = DateTime.now();
    for (int i = 1; i <= 31; i++) {
      final d = DateTime(now.year, now.month, i);
      if (d.month > now.month) break;
      final k = _formatDate(d);
      monthlyTotal += recordsMap[k]?.completedCount ?? 0;
    }

    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        _buildMetricsGrid(context, stats, todayCount, monthlyTotal),
        const SizedBox(height: 16),
        _buildStreakCard(context, stats, todayCount),
        const SizedBox(height: 16),
        _buildGoalCard(context, todayCount),
        const SizedBox(height: 24),
        _buildSectionLabel(context, l10n.prayerWeeklyActivity),
        const SizedBox(height: 12),
        _buildWeeklyChart(context, stats),
        const SizedBox(height: 24),
        _buildNafilSection(context),
        const SizedBox(height: 24),
        _buildSectionLabel(context, l10n.prayerAnalyticsRecentPrayers),
        const SizedBox(height: 12),
        _buildNamazHistory(context),
      ],
    );
  }

  Widget _buildSectionLabel(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        color: context.sukoonColors.textSecondary,
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.5),
      ),
    );
  }

  Map<String, dynamic> _calculateStats() {
    int currentStreak = 0, bestStreak = 0, tempStreak = 0;
    int totalPrayers = 0, perfectDays = 0;
    final prayerCounts = {
      'Fajr': 0,
      'Dhuhr': 0,
      'Asr': 0,
      'Maghrib': 0,
      'Isha': 0,
    };

    final sorted = recordsMap.keys.toList()..sort();
    for (int i = sorted.length - 1; i >= 0; i--) {
      final r = recordsMap[sorted[i]];
      if (r != null) {
        totalPrayers += r.completedCount;
        if (r.completedCount == 5) perfectDays++;
        if (r.fajr) prayerCounts['Fajr'] = (prayerCounts['Fajr'] ?? 0) + 1;
        if (r.dhuhr) prayerCounts['Dhuhr'] = (prayerCounts['Dhuhr'] ?? 0) + 1;
        if (r.asr) prayerCounts['Asr'] = (prayerCounts['Asr'] ?? 0) + 1;
        if (r.maghrib)
          prayerCounts['Maghrib'] = (prayerCounts['Maghrib'] ?? 0) + 1;
        if (r.isha) prayerCounts['Isha'] = (prayerCounts['Isha'] ?? 0) + 1;

        if (r.completedCount >= 3) {
          tempStreak++;
          if (i == sorted.length - 1 || i == sorted.length - 2)
            currentStreak = tempStreak;
        } else {
          if (tempStreak > bestStreak) bestStreak = tempStreak;
          tempStreak = 0;
        }
      }
    }
    if (tempStreak > bestStreak) bestStreak = tempStreak;

    return {
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'totalPrayers': totalPrayers,
      'perfectDays': perfectDays,
      'prayerCounts': prayerCounts,
    };
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Widget _buildMetricsGrid(
    BuildContext context,
    Map<String, dynamic> stats,
    int todayCount,
    int monthlyTotal,
  ) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.sukoonColors.accent.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildMetric(
                context,
                '${stats['totalPrayers']}',
                l10n.prayerAnalyticsTotalPrayers,
                Icons.mosque_rounded,
              ),
              Container(
                width: 1,
                height: 48,
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
              ),
              _buildMetric(
                context,
                '$todayCount',
                l10n.prayerAnalyticsTodayUpper,
                Icons.today_rounded,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            height: 1,
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildMetric(
                context,
                '$monthlyTotal',
                l10n.prayerAnalyticsThisMonth,
                Icons.calendar_month_rounded,
              ),
              Container(
                width: 1,
                height: 48,
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
              ),
              _buildMetric(
                context,
                '${records.where((r) => r.tahajjud).length + records.where((r) => r.ishraq).length + records.where((r) => r.chasht).length + records.where((r) => r.awwabin).length}',
                l10n.prayerAnalyticsTotalNafil,
                Icons.auto_awesome_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(
    BuildContext context,
    String value,
    String label,
    IconData icon,
  ) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: context.sukoonColors.accent.withValues(alpha: 0.5),
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: context.sukoonColors.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: ArabicTextUtils.safeLetterSpacing(
                    context,
                    1.0,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, -0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakCard(
    BuildContext context,
    Map<String, dynamic> stats,
    int todayCount,
  ) {
    final l10n = context.l10n;
    final streak = stats['currentStreak'] as int;
    final atRisk = todayCount < 3 && streak > 0;

    final warning = context.sukoonColors.isLight
        ? const Color(0xFF9A431E)
        : const Color(0xFFFF6B35);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: atRisk
            ? warning.withValues(alpha: 0.04)
            : context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: atRisk
              ? warning.withValues(alpha: 0.2)
              : streak > 0
              ? context.sukoonColors.accent.withValues(alpha: 0.15)
              : context.sukoonColors.textPrimary.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: streak > 0
                  ? (atRisk ? warning : context.sukoonColors.accent).withValues(
                      alpha: 0.1,
                    )
                  : context.sukoonColors.textPrimary.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: streak > 0
                    ? (atRisk ? warning : context.sukoonColors.accent)
                          .withValues(alpha: 0.2)
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.05),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  streak > 0
                      ? Icons.local_fire_department_rounded
                      : Icons.star_outline_rounded,
                  color: streak > 0
                      ? (atRisk ? warning : context.sukoonColors.accent)
                      : context.sukoonColors.textSecondary,
                  size: 28,
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '$streak',
                      style: TextStyle(
                        color: context.sukoonColors.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: ArabicTextUtils.safeLetterSpacing(
                          context,
                          -0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.prayerAnalyticsDayStreakUpper,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: ArabicTextUtils.safeLetterSpacing(
                          context,
                          1.0,
                        ),
                      ),
                    ),
                  ],
                ),
                if (atRisk) ...[
                  const SizedBox(height: 6),
                  Text(
                    l10n.prayerAnalyticsSaveStreakHint,
                    style: TextStyle(
                      color: warning,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard(BuildContext context, int todayCount) {
    final l10n = context.l10n;
    const targetCount = 5;
    final progress = (todayCount / targetCount).clamp(0.0, 1.0);
    final isComplete = todayCount >= targetCount;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isComplete
            ? context.sukoonColors.accent.withValues(alpha: 0.04)
            : context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isComplete
              ? context.sukoonColors.accent.withValues(alpha: 0.15)
              : context.sukoonColors.textPrimary.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isComplete
                      ? l10n.prayerAnalyticsDailyGoalDone
                      : l10n.prayerAnalyticsDailyGoal,
                  style: TextStyle(
                    color: isComplete
                        ? context.sukoonColors.accent
                        : context.sukoonColors.textSecondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '$todayCount',
                        style: TextStyle(
                          color: isComplete
                              ? context.sukoonColors.accent
                              : context.sukoonColors.textPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: ArabicTextUtils.safeLetterSpacing(
                            context,
                            -0.5,
                          ),
                        ),
                      ),
                      Text(
                        ' / $targetCount',
                        style: TextStyle(
                          color: context.sukoonColors.textSecondary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isComplete && targetCount > todayCount) ...[
                  const SizedBox(height: 6),
                  Text(
                    l10n.prayerAnalyticsRemainingToday(
                      targetCount - todayCount,
                    ),
                    style: TextStyle(
                      color: context.sukoonColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(
            width: 64,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: 1.0,
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation(
                    context.sukoonColors.textPrimary.withValues(alpha: 0.05),
                  ),
                ),
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 4,
                  strokeCap: StrokeCap.round,
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation(
                    isComplete
                        ? context.sukoonColors.accent
                        : context.sukoonColors.accent.withValues(alpha: 0.8),
                  ),
                ),
                if (isComplete)
                  Icon(
                    Icons.check_rounded,
                    color: context.sukoonColors.accent,
                    size: 24,
                  )
                else
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChart(BuildContext context, Map<String, dynamic> stats) {
    final l10n = context.l10n;
    final weekDays = [
      l10n.weekdayMonNarrow,
      l10n.weekdayTueNarrow,
      l10n.weekdayWedNarrow,
      l10n.weekdayThuNarrow,
      l10n.weekdayFriNarrow,
      l10n.weekdaySatNarrow,
      l10n.weekdaySunNarrow,
    ];

    final now = DateTime.now();
    int currentWeekday = now.weekday; // 1=Mon, 7=Sun

    final days = List.generate(7, (i) {
      DateTime d = now.subtract(Duration(days: currentWeekday - 1 - i));
      if (d.isAfter(now)) return 0;
      final key = _formatDate(d);
      return recordsMap[key]?.completedCount ?? 0;
    });

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (i) {
              final count = days[i];
              double barHeight = count == 0 ? 4.0 : (count / 5 * 100);
              // Matches the image colors; standard gold and darker gold for 1 less.
              Color barColor = (count > 0 && count < 5)
                  ? const Color(0xFF906927)
                  : context.sukoonColors.accent;

              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 120, // fixed height area to bottom align bars
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (count > 0) ...[
                          Text(
                            '$count',
                            style: TextStyle(
                              color: context.sukoonColors.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                        Container(
                          width: 38,
                          height: count == 0 ? 4 : barHeight,
                          decoration: BoxDecoration(
                            color: count > 0
                                ? barColor
                                : context.sukoonColors.textPrimary.withValues(
                                    alpha: 0.05,
                                  ),
                            borderRadius: BorderRadius.circular(
                              count > 0 ? 6 : 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    weekDays[i],
                    style: TextStyle(
                      color: context.sukoonColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildNamazHistory(BuildContext context) {
    final l10n = context.l10n;
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final now = DateTime.now();
    // Show last 7 days
    final days = List.generate(7, (i) {
      final d = now.subtract(Duration(days: i));
      final key = _formatDate(d);
      return {'date': d, 'record': recordsMap[key]};
    });

    final prayerNames = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    final prayerIcons = [
      Icons.wb_twilight_rounded,
      Icons.wb_sunny_rounded,
      Icons.wb_sunny_outlined,
      Icons.nights_stay_outlined,
      Icons.dark_mode_rounded,
    ];

    return Container(
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: days.asMap().entries.map((entry) {
          final i = entry.key;
          final date = entry.value['date'] as DateTime;
          final record = entry.value['record'] as PrayerRecord?;
          final isLast = i == days.length - 1;
          final isToday = i == 0;
          final isYesterday = i == 1;
          final completed = record?.completedCount ?? 0;
          final prayed = [
            record?.fajr ?? false,
            record?.dhuhr ?? false,
            record?.asr ?? false,
            record?.maghrib ?? false,
            record?.isha ?? false,
          ];

          String dayLabel;
          if (isToday) {
            dayLabel = l10n.commonToday;
          } else if (isYesterday) {
            dayLabel = l10n.commonYesterday;
          } else {
            dayLabel = DateFormat('EEEE, d MMM', localeTag).format(date);
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: isToday
                  ? context.sukoonColors.accent.withValues(alpha: 0.02)
                  : null,
              border: isLast
                  ? null
                  : Border(
                      bottom: BorderSide(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.05,
                        ),
                      ),
                    ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Day label + count badge
                Row(
                  children: [
                    Text(
                      dayLabel,
                      style: TextStyle(
                        color: isToday
                            ? context.sukoonColors.accent
                            : context.sukoonColors.textPrimary,
                        fontSize: 14,
                        fontWeight: isToday ? FontWeight.w700 : FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: completed == 5
                            ? context.sukoonColors.accent.withValues(
                                alpha: 0.15,
                              )
                            : completed > 0
                            ? context.sukoonColors.textPrimary.withValues(
                                alpha: 0.05,
                              )
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        completed == 5
                            ? l10n.prayerAnalyticsPerfectBadge
                            : '$completed/5',
                        style: TextStyle(
                          color: completed == 5
                              ? context.sukoonColors.accent
                              : context.sukoonColors.textSecondary,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: ArabicTextUtils.safeLetterSpacing(
                            context,
                            0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // 5 prayer status pills
                Row(
                  children: List.generate(5, (pi) {
                    final done = prayed[pi];
                    return Expanded(
                      child: Container(
                        margin: EdgeInsetsDirectional.only(end: pi < 4 ? 8 : 0),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: done
                              ? context.sukoonColors.accent.withValues(
                                  alpha: 0.1,
                                )
                              : context.sukoonColors.textPrimary.withValues(
                                  alpha: 0.02,
                                ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: done
                                ? context.sukoonColors.accent.withValues(
                                    alpha: 0.3,
                                  )
                                : context.sukoonColors.textPrimary.withValues(
                                    alpha: 0.05,
                                  ),
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              done
                                  ? Icons.check_circle_rounded
                                  : prayerIcons[pi],
                              size: 18,
                              color: done
                                  ? context.sukoonColors.accent
                                  : context.sukoonColors.textSecondary,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l10n.prayerName(prayerNames[pi]),
                              style: TextStyle(
                                fontSize: 10,
                                color: done
                                    ? context.sukoonColors.accent.withValues(
                                        alpha: 0.9,
                                      )
                                    : context.sukoonColors.textSecondary,
                                fontWeight: done
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildNafilSection(BuildContext context) {
    final recordsList = records;
    final totalTahajjud = recordsList.where((r) => r.tahajjud).length;
    final totalIshraq = recordsList.where((r) => r.ishraq).length;
    final totalChasht = recordsList.where((r) => r.chasht).length;
    final totalAwwabin = recordsList.where((r) => r.awwabin).length;

    final nafils = [
      {
        'name': 'Tahajjud',
        'icon': Icons.bedtime_rounded,
        'count': totalTahajjud,
      },
      {
        'name': 'Ishraq',
        'icon': Icons.wb_twilight_rounded,
        'count': totalIshraq,
      },
      {
        'name': 'Chasht',
        'icon': Icons.light_mode_rounded,
        'count': totalChasht,
      },
      {
        'name': 'Awwabin',
        'icon': Icons.nights_stay_rounded,
        'count': totalAwwabin,
      },
    ];
    final total = totalTahajjud + totalIshraq + totalChasht + totalAwwabin;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.04),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                context.l10n.salahTrackerNafilUpper,
                style: TextStyle(
                  color: context.sukoonColors.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: ArabicTextUtils.safeLetterSpacing(
                    context,
                    1.5,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _showNiflInfoSheet(context),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.info_outline_rounded,
                    color: context.sukoonColors.textSecondary,
                    size: 14,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFC2A366).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  context.l10n.prayerAnalyticsTotalBadge(total),
                  style: TextStyle(
                    color: context.sukoonColors.isLight
                        ? const Color(0xFF76581F)
                        : const Color(0xFFC2A366).withValues(alpha: 0.65),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: nafils.map((n) {
              final count = n['count'] as int;
              final maxCount = nafils
                  .map((x) => x['count'] as int)
                  .fold<int>(0, (a, b) => a > b ? a : b);
              final frac = maxCount > 0 ? count / maxCount : 0.0;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 10),
                  child: Column(
                    children: [
                      Icon(
                        n['icon'] as IconData,
                        size: 16,
                        color: count > 0
                            ? (context.sukoonColors.isLight
                                  ? const Color(0xFF76581F)
                                  : const Color(
                                      0xFFC2A366,
                                    ).withValues(alpha: 0.70))
                            : context.sukoonColors.textSecondary,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: context.sukoonColors.textPrimary.withValues(
                            alpha: 0.03,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        alignment: Alignment.bottomCenter,
                        clipBehavior: Clip.hardEdge,
                        child: FractionallySizedBox(
                          heightFactor: frac.clamp(0.05, 1.0),
                          widthFactor: 1.0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: count > 0
                                  ? const Color(
                                      0xFFC2A366,
                                    ).withValues(alpha: 0.25)
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: 0.03,
                                    ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$count',
                        style: TextStyle(
                          color: count > 0
                              ? (context.sukoonColors.isLight
                                    ? const Color(0xFF76581F)
                                    : const Color(
                                        0xFFC2A366,
                                      ).withValues(alpha: 0.80))
                              : context.sukoonColors.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.prayerName(n['name'] as String),
                        style: TextStyle(
                          color: context.sukoonColors.textSecondary,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          letterSpacing: ArabicTextUtils.safeLetterSpacing(
                            context,
                            0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  void _showNiflInfoSheet(BuildContext context) {
    final l10n = context.l10n;
    showModalBottomSheet(
      context: context,
      backgroundColor: context.sukoonColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: context.sukoonColors.accent,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n.prayerNafilGuideTitle,
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: ArabicTextUtils.safeLetterSpacing(
                        ctx,
                        -0.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildNiflInfoItem(
                ctx,
                l10n.prayerNafilTahajjud,
                l10n.prayerNafilTahajjudTime,
                l10n.prayerNafilTahajjudDesc,
                Icons.bedtime_rounded,
              ),
              const SizedBox(height: 16),
              _buildNiflInfoItem(
                ctx,
                l10n.prayerNafilIshraq,
                l10n.prayerNafilIshraqTime,
                l10n.prayerNafilIshraqDesc,
                Icons.wb_twilight_rounded,
              ),
              const SizedBox(height: 16),
              _buildNiflInfoItem(
                ctx,
                l10n.prayerNafilChashtDuha,
                l10n.prayerNafilChashtTime,
                l10n.prayerNafilChashtDesc,
                Icons.light_mode_rounded,
              ),
              const SizedBox(height: 16),
              _buildNiflInfoItem(
                ctx,
                l10n.prayerNafilAwwabin,
                l10n.prayerNafilAwwabinTime,
                l10n.prayerNafilAwwabinDesc,
                Icons.nights_stay_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNiflInfoItem(
    BuildContext context,
    String title,
    String time,
    String desc,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.sukoonColors.textPrimary.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: context.sukoonColors.accent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: context.sukoonColors.accent, size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: context.sukoonColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    color: context.sukoonColors.accent.withValues(alpha: 0.8),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: TextStyle(
                    color: context.sukoonColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// CALENDAR TAB
// ═══════════════════════════════════════════════════════════════════════════════
class _CalendarTab extends StatefulWidget {
  final Map<String, PrayerRecord> recordsMap;
  final int selectedYear;
  final int selectedMonth;
  final Function(int, int) onMonthChanged;

  const _CalendarTab({
    required this.recordsMap,
    required this.selectedYear,
    required this.selectedMonth,
    required this.onMonthChanged,
  });

  @override
  State<_CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<_CalendarTab> {
  static const _hiveKey = 'prayer_dots_color';

  DotsColorTheme _colorTheme = DotsColorTheme.gold;

  @override
  void initState() {
    super.initState();
    _loadColorPref();
  }

  Future<void> _loadColorPref() async {
    final box = await Hive.openBox('settings');
    final idx = box.get(_hiveKey, defaultValue: 0) as int;
    if (idx >= 0 && idx < DotsColorTheme.values.length) {
      setState(() => _colorTheme = DotsColorTheme.values[idx]);
    }
  }

  Future<void> _saveColorPref(DotsColorTheme theme) async {
    final box = await Hive.openBox('settings');
    await box.put(_hiveKey, theme.index);
  }

  // Get data for day-of-year from prayer records
  DayDotData _prayerDataForDay(int dayOfYear) {
    final date = DateTime(
      widget.selectedYear,
      1,
      1,
    ).add(Duration(days: dayOfYear - 1));
    final key =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final count = widget.recordsMap[key]?.completedCount ?? 0;

    double intensity;
    if (count == 0) {
      intensity = 0.0;
    } else if (count <= 2) {
      intensity = 0.25;
    } else if (count <= 4) {
      intensity = 0.55;
    } else {
      intensity = 1.0;
    }
    return DayDotData(intensity: intensity, rawCount: count);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context
          .sukoonColors
          .background, // High contrast pure black background
      child: CustomPaint(
        painter: _PremiumGridPainter(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.03),
          spacing: 24,
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            // ══ HERO: Year 365 dots — wrapped in glassmorphic card ══
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.sukoonColors.surface.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.06,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: context.sukoonColors.background.withValues(
                      alpha: 0.4,
                    ),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: YearDotsAnalyticsGrid(
                year: widget.selectedYear,
                colorTheme: _colorTheme,
                dataForDay: _prayerDataForDay,
                subtitle: context.l10n.prayerCalendarNamazSubtitle(
                  widget.selectedYear,
                ),
                legendLabels: const ['0', '1-2', '3-4', '5'],
              ),
            ),
            const SizedBox(height: 24),
            // Color picker — inline, minimal, right below dots
            DotsColorPicker(
              selected: _colorTheme,
              onChanged: (theme) {
                setState(() => _colorTheme = theme);
                _saveColorPref(theme);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumGridPainter extends CustomPainter {
  final Color color;
  final double spacing;

  _PremiumGridPainter({required this.color, required this.spacing});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0;

    for (double i = 0; i <= size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i <= size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _PremiumGridPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.spacing != spacing;
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// ACHIEVEMENTS TAB
// ═══════════════════════════════════════════════════════════════════════════════
class _AchievementsTab extends StatelessWidget {
  final Map<String, PrayerRecord> recordsMap;

  const _AchievementsTab({required this.recordsMap});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final achievements = _calculateAchievements(context);
    final unlocked = achievements.where((a) => a['unlocked'] as bool).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: context.sukoonColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: context.sukoonColors.accent.withValues(alpha: 0.15),
            ),
            boxShadow: [
              BoxShadow(
                color: context.sukoonColors.accent.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: context.sukoonColors.accent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: context.sukoonColors.accent.withValues(
                          alpha: 0.2,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.emoji_events_rounded,
                        color: context.sukoonColors.accent,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.prayerAchievementsUnlockedOf(
                            unlocked,
                            achievements.length,
                          ),
                          style: TextStyle(
                            color: context.sukoonColors.textPrimary,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              -0.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.prayerAchievementsUnlockedLabel,
                          style: TextStyle(
                            color: context.sukoonColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: unlocked / achievements.length,
                  backgroundColor: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.05,
                  ),
                  valueColor: AlwaysStoppedAnimation(
                    context.sukoonColors.accent,
                  ),
                  minHeight: 8,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 12),
          child: Text(
            l10n.prayerMilestonesUpper,
            style: TextStyle(
              color: context.sukoonColors.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.5),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.95,
            ),
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              return _buildAchievementCard(context, achievements[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementCard(
    BuildContext context,
    Map<String, dynamic> achievement,
  ) {
    final l10n = context.l10n;
    final unlocked = achievement['unlocked'] as bool;
    final progress = achievement['progress'] as double;
    final tier = achievement['tier'] as String;
    final tierColor = _getTierColor(tier);
    final tierDisplay = l10n.achievementTierName(tier);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: unlocked
            ? tierColor.withValues(alpha: 0.05)
            : context.sukoonColors.textPrimary.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: unlocked
              ? tierColor.withValues(alpha: 0.2)
              : context.sukoonColors.textPrimary.withValues(alpha: 0.03),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                achievement['title'] as String,
                style: TextStyle(
                  color: unlocked
                      ? tierColor
                      : context.sukoonColors.textSecondary,
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.0,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: tierColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  ArabicTextUtils.isRtl(context)
                      ? tierDisplay
                      : tierDisplay.toUpperCase(),
                  style: TextStyle(
                    color: tierColor,
                    fontSize: 7,
                    fontWeight: FontWeight.w800,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            achievement['subtitle'] as String,
            style: TextStyle(
              color: context.sukoonColors.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.2),
            ),
          ),
          const Spacer(),
          Text(
            achievement['description'] as String,
            style: TextStyle(
              color: context.sukoonColors.textSecondary,
              fontSize: 10,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          if (!unlocked && progress > 0)
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: context.sukoonColors.textPrimary.withValues(
                  alpha: 0.05,
                ),
                valueColor: AlwaysStoppedAnimation(
                  tierColor.withValues(alpha: 0.4),
                ),
                minHeight: 3,
              ),
            )
          else
            Row(
              children: [
                if (unlocked)
                  Icon(Icons.check_rounded, color: tierColor, size: 14),
                if (unlocked) const SizedBox(width: 4),
                Text(
                  unlocked
                      ? l10n.prayerAchievementUnlocked
                      : l10n.prayerAchievementLocked,
                  style: TextStyle(
                    color: unlocked
                        ? tierColor
                        : context.sukoonColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Color _getTierColor(String tier) {
    switch (tier) {
      case 'Bronze':
        return const Color(0xFFCD7F32);
      case 'Silver':
        return const Color(0xFFC0C0C0);
      case 'Gold':
        return const Color(0xFFFFD700);
      case 'Platinum':
        return const Color(0xFFE5E4E2);
      default:
        return Colors.grey;
    }
  }

  List<Map<String, dynamic>> _calculateAchievements(BuildContext context) {
    final l10n = context.l10n;
    int totalPrayers = 0,
        perfectDays = 0,
        bestStreak = 0,
        tempStreak = 0,
        fajrCount = 0;

    for (final r in recordsMap.values) {
      totalPrayers += r.completedCount;
      if (r.completedCount == 5) perfectDays++;
      if (r.fajr) fajrCount++;

      if (r.completedCount >= 3) {
        tempStreak++;
      } else {
        if (tempStreak > bestStreak) bestStreak = tempStreak;
        tempStreak = 0;
      }
    }
    if (tempStreak > bestStreak) bestStreak = tempStreak;

    return [
      {
        'icon': Icons.wb_twilight_rounded,
        'title': l10n.prayerAchFirstOrd,
        'subtitle': l10n.prayerAchSubPrayer,
        'description': l10n.prayerAchDescFirstPrayer,
        'unlocked': totalPrayers > 0,
        'tier': 'Bronze',
        'progress': totalPrayers > 0 ? 1.0 : 0.0,
      },
      {
        'icon': Icons.star_rounded,
        'title': '1',
        'subtitle': l10n.prayerAchSubPerfectDay,
        'description': l10n.prayerAchDescFirstPerfect,
        'unlocked': perfectDays > 0,
        'tier': 'Bronze',
        'progress': perfectDays > 0 ? 1.0 : 0.0,
      },
      {
        'icon': Icons.local_fire_department_rounded,
        'title': '7',
        'subtitle': l10n.prayerAchSubDayStreak,
        'description': l10n.prayerAchDescStreak7,
        'unlocked': bestStreak >= 7,
        'tier': 'Silver',
        'progress': (bestStreak / 7).clamp(0.0, 1.0),
      },
      {
        'icon': Icons.spa_rounded,
        'title': '100',
        'subtitle': l10n.prayerAchSubPrayers,
        'description': l10n.prayerAchDesc100Prayers,
        'unlocked': totalPrayers >= 100,
        'tier': 'Silver',
        'progress': (totalPrayers / 100).clamp(0.0, 1.0),
      },
      {
        'icon': Icons.nightlight_round,
        'title': '30',
        'subtitle': l10n.prayerAchSubDayStreak,
        'description': l10n.prayerAchDescStreak30,
        'unlocked': bestStreak >= 30,
        'tier': 'Gold',
        'progress': (bestStreak / 30).clamp(0.0, 1.0),
      },
      {
        'icon': Icons.emoji_events_rounded,
        'title': '10',
        'subtitle': l10n.prayerAchSubPerfectDays,
        'description': l10n.prayerAchDesc10Perfect,
        'unlocked': perfectDays >= 10,
        'tier': 'Gold',
        'progress': (perfectDays / 10).clamp(0.0, 1.0),
      },
      {
        'icon': Icons.auto_awesome_rounded,
        'title': '30',
        'subtitle': l10n.prayerAchSubFajr,
        'description': l10n.prayerAchDesc30Fajr,
        'unlocked': fajrCount >= 30,
        'tier': 'Gold',
        'progress': (fajrCount / 30).clamp(0.0, 1.0),
      },
      {
        'icon': Icons.military_tech_rounded,
        'title': '500',
        'subtitle': l10n.prayerAchSubPrayers,
        'description': l10n.prayerAchDesc500Prayers,
        'unlocked': totalPrayers >= 500,
        'tier': 'Platinum',
        'progress': (totalPrayers / 500).clamp(0.0, 1.0),
      },
      {
        'icon': Icons.diamond_rounded,
        'title': '100',
        'subtitle': l10n.prayerAchSubDayStreak,
        'description': l10n.prayerAchDescStreak100,
        'unlocked': bestStreak >= 100,
        'tier': 'Platinum',
        'progress': (bestStreak / 100).clamp(0.0, 1.0),
      },
    ];
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// QADHA TAB - Missed prayer tracking & estimation
// ═══════════════════════════════════════════════════════════════════════════════
class _QadhaTab extends ConsumerWidget {
  const _QadhaTab();

  static const List<Map<String, dynamic>> _prayers = [
    {'name': 'Fajr', 'icon': Icons.wb_twilight_rounded},
    {'name': 'Dhuhr', 'icon': Icons.wb_sunny_rounded},
    {'name': 'Asr', 'icon': Icons.wb_sunny_outlined},
    {'name': 'Maghrib', 'icon': Icons.nights_stay_outlined},
    {'name': 'Isha', 'icon': Icons.dark_mode_rounded},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final qadha = ref.watch(qadhaRecordProvider);

    if (qadha == null || !qadha.isLocked) {
      return _buildEmptyState(context, ref);
    }

    return _buildTrackingView(context, ref, qadha);
  }

  // ── Empty state: invite user to estimate or manually set ──
  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: context.sukoonColors.accent.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.replay_rounded,
                color: context.sukoonColors.accent,
                size: 36,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              context.l10n.qadhaTrackerTitle,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.qadhaIntroDesc,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 14,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 32),

            // Estimation wizard button
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const QadhaEstimationWizard(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: context.sukoonColors.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: context.sukoonColors.accent.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: context.sukoonColors.accent,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      context.l10n.qadhaEstimateBtn,
                      style: TextStyle(
                        color: context.sukoonColors.accent,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Manual setup button
            GestureDetector(
              onTap: () {
                _showManualSetup(context, ref);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.04,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    context.l10n.qadhaEnterManuallyBtn,
                    style: TextStyle(
                      color: context.sukoonColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Note
            Text(
              context.l10n.qadhaIntentionQuote,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 12,
                fontStyle: ArabicTextUtils.isRtl(context)
                    ? FontStyle.normal
                    : FontStyle.italic,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Tracking view: shows progress and prayer-by-prayer controls ──
  Widget _buildTrackingView(
    BuildContext context,
    WidgetRef ref,
    dynamic qadha,
  ) {
    final totalRemaining = qadha.totalRemaining as int;
    final grandTotal = qadha.grandTotal as int;
    final progress = qadha.progress as double;
    final completed = grandTotal - totalRemaining;
    final isComplete = totalRemaining == 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        // ── Progress overview card ──
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: context.sukoonColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isComplete
                  ? context.sukoonColors.accent.withValues(alpha: 0.3)
                  : context.sukoonColors.textPrimary.withValues(alpha: 0.05),
            ),
            gradient: isComplete
                ? LinearGradient(
                    begin: AlignmentDirectional.topEnd,
                    end: AlignmentDirectional.bottomStart,
                    colors: [
                      context.sukoonColors.accent.withValues(alpha: 0.05),
                      context.sukoonColors.surface,
                    ],
                  )
                : null,
          ),
          child: Column(
            children: [
              // Circle progress
              SizedBox(
                width: 100,
                height: 100,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 8,
                        backgroundColor: context.sukoonColors.textPrimary
                            .withValues(alpha: 0.05),
                        valueColor: AlwaysStoppedAnimation(
                          isComplete
                              ? context.sukoonColors.accent
                              : context.sukoonColors.accent.withValues(
                                  alpha: 0.7,
                                ),
                        ),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.l10n.percentage(progress, digits: 1),
                          style: TextStyle(
                            color: isComplete
                                ? context.sukoonColors.accent
                                : context.sukoonColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (isComplete)
                          Text(
                            context.l10n.qadhaCompleteLabel,
                            style: TextStyle(
                              color: context.sukoonColors.accent,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Stats row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStat(
                    context,
                    '$completed',
                    context.l10n.qadhaStatPrayed,
                  ),
                  Container(
                    width: 1,
                    height: 24,
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.08,
                    ),
                  ),
                  _buildStat(
                    context,
                    '$totalRemaining',
                    context.l10n.qadhaStatRemaining,
                  ),
                  Container(
                    width: 1,
                    height: 24,
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.08,
                    ),
                  ),
                  _buildStat(
                    context,
                    '$grandTotal',
                    context.l10n.qadhaStatTotal,
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // ── Quick action: Pray Full Day ──
        if (!isComplete)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GestureDetector(
              onTap: () {
                ref.read(qadhaRecordProvider.notifier).prayedFullDay();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: context.sukoonColors.accent.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: context.sukoonColors.accent.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline_rounded,
                      color: context.sukoonColors.accent,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      context.l10n.qadhaPlusFullDay,
                      style: TextStyle(
                        color: context.sukoonColors.accent,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

        // ── Prayer-by-prayer tracking rows ──
        Container(
          decoration: BoxDecoration(
            color: context.sukoonColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.qadhaBreakdownUpper,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: ArabicTextUtils.safeLetterSpacing(
                          context,
                          1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 14,
                          color: context.sukoonColors.accent.withValues(
                            alpha: 0.7,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            context.l10n.qadhaAutoAddedNotice,
                            style: TextStyle(
                              color: context.sukoonColors.accent.withValues(
                                alpha: 0.7,
                              ),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ..._prayers.map((prayer) {
                final name = prayer['name'] as String;
                final remaining = qadha.remainingFor(name) as int;
                final total = qadha.totalFor(name) as int;
                if (total == 0) return const SizedBox.shrink();
                final isDone = remaining == 0;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: isDone
                          ? context.sukoonColors.accent.withValues(alpha: 0.04)
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.02,
                            ),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isDone
                            ? context.sukoonColors.accent.withValues(
                                alpha: 0.15,
                              )
                            : context.sukoonColors.textPrimary.withValues(
                                alpha: 0.04,
                              ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isDone
                              ? Icons.check_circle_rounded
                              : prayer['icon'] as IconData,
                          size: 18,
                          color: isDone
                              ? context.sukoonColors.accent
                              : context.sukoonColors.textSecondary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            context.l10n.qadhaCountRemaining(remaining),
                            style: TextStyle(
                              fontSize: 13,
                              color: context.sukoonColors.textSecondary,
                            ),
                          ),
                        ),
                        // Add more + button
                        GestureDetector(
                          onTap: () {
                            ref.read(qadhaRecordProvider.notifier).addOne(name);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              Icons.add,
                              size: 16,
                              color: context.sukoonColors.textSecondary,
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        // Main "I Prayed" button
                        GestureDetector(
                          onTap: isDone
                              ? null
                              : () {
                                  ref
                                      .read(qadhaRecordProvider.notifier)
                                      .prayedOne(name);
                                },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isDone
                                  ? context.sukoonColors.textPrimary.withValues(
                                      alpha: 0.02,
                                    )
                                  : context.sukoonColors.accent.withValues(
                                      alpha: 0.1,
                                    ),
                              borderRadius: BorderRadius.circular(12),
                              border: isDone
                                  ? null
                                  : Border.all(
                                      color: context.sukoonColors.accent
                                          .withValues(alpha: 0.3),
                                    ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (!isDone)
                                  Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      end: 6,
                                    ),
                                    child: Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: 14,
                                      color: context.sukoonColors.accent,
                                    ),
                                  ),
                                Text(
                                  isDone
                                      ? context.l10n.commonDone
                                      : context.l10n.qadhaIPrayedBtn,
                                  style: TextStyle(
                                    color: isDone
                                        ? context.sukoonColors.textSecondary
                                        : context.sukoonColors.accent,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // ── Actions: Re-estimate / Reset ──
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QadhaEstimationWizard(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.03,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.06,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      context.l10n.qadhaReestimateBtn,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () => _showResetConfirmation(context, ref),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.03,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.06,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      context.l10n.commonReset,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Note
        Center(
          child: Text(
            context.l10n.qadhaEncouragementNote,
            style: TextStyle(
              color: context.sukoonColors.textSecondary,
              fontSize: 12,
              fontStyle: ArabicTextUtils.isRtl(context)
                  ? FontStyle.normal
                  : FontStyle.italic,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStat(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: context.sukoonColors.textSecondary,
            fontSize: 11,
            letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.5),
          ),
        ),
      ],
    );
  }

  void _showManualSetup(BuildContext context, WidgetRef ref) {
    final controllers = <String, TextEditingController>{
      'fajr': TextEditingController(text: '0'),
      'dhuhr': TextEditingController(text: '0'),
      'asr': TextEditingController(text: '0'),
      'maghrib': TextEditingController(text: '0'),
      'isha': TextEditingController(text: '0'),
    };

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Container(
        padding: EdgeInsets.fromLTRB(
          24,
          24,
          24,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        decoration: BoxDecoration(
          color: context.sukoonColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              ctx.l10n.qadhaManualTitle,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              ctx.l10n.qadhaManualSub,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),
            ..._prayers.map((prayer) {
              final name = prayer['name'] as String;
              final key = name.toLowerCase();
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Icon(
                      prayer['icon'] as IconData,
                      size: 18,
                      color: context.sukoonColors.textSecondary,
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 70,
                      child: Text(
                        ctx.l10n.prayerName(name),
                        style: TextStyle(
                          fontSize: 14,
                          color: context.sukoonColors.textPrimary,
                        ),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 80,
                      height: 36,
                      child: TextField(
                        controller: controllers[key],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.sukoonColors.textPrimary,
                        ),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          filled: true,
                          fillColor: context.sukoonColors.textPrimary
                              .withValues(alpha: 0.04),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: context.sukoonColors.textPrimary
                                  .withValues(alpha: 0.08),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: context.sukoonColors.textPrimary
                                  .withValues(alpha: 0.08),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: context.sukoonColors.accent.withValues(
                                alpha: 0.4,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () async {
                final fajr = int.tryParse(controllers['fajr']!.text) ?? 0;
                final dhuhr = int.tryParse(controllers['dhuhr']!.text) ?? 0;
                final asr = int.tryParse(controllers['asr']!.text) ?? 0;
                final maghrib = int.tryParse(controllers['maghrib']!.text) ?? 0;
                final isha = int.tryParse(controllers['isha']!.text) ?? 0;
                final total = fajr + dhuhr + asr + maghrib + isha;
                if (total == 0) {
                  Navigator.pop(ctx);
                  return;
                }
                await ref
                    .read(qadhaRecordProvider.notifier)
                    .setTotals(
                      fajr: fajr,
                      dhuhr: dhuhr,
                      asr: asr,
                      maghrib: maghrib,
                      isha: isha,
                    );
                await ref.read(qadhaRecordProvider.notifier).lockTotals();
                if (!ctx.mounted) return;
                Navigator.pop(ctx);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: context.sukoonColors.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: context.sukoonColors.accent.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      color: context.sukoonColors.accent,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      ctx.l10n.qadhaLockStartBtn,
                      style: TextStyle(
                        color: context.sukoonColors.accent,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).then((_) {
      for (final c in controllers.values) {
        c.dispose();
      }
    });
  }

  void _showResetConfirmation(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: context.sukoonColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Icon(
              Icons.refresh_rounded,
              size: 36,
              color: context.sukoonColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              ctx.l10n.qadhaResetDialogTitle,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              ctx.l10n.qadhaResetDialogBody,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.05,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          ctx.l10n.commonCancel,
                          style: TextStyle(
                            color: context.sukoonColors.textSecondary,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref.read(qadhaRecordProvider.notifier).reset();
                      Navigator.pop(ctx);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.orange.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          ctx.l10n.commonReset,
                          style: TextStyle(
                            color: Colors.orange.withValues(alpha: 0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: MediaQuery.of(ctx).padding.bottom + 8),
          ],
        ),
      ),
    );
  }
}
