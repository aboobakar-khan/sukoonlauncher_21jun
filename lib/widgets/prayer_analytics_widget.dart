import '../theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/prayer_provider.dart';
import '../screens/prayer_history_dashboard_redesigned.dart';
import '../utils/arabic_text_utils.dart';

/// Prayer Analytics Dashboard Widget - Compact card for main dashboard
class PrayerAnalyticsWidget extends ConsumerWidget {
  const PrayerAnalyticsWidget({super.key});

  static const Color _gold = Color(0xFFC2A366);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final recordsMap = ref.watch(prayerRecordsMapProvider);
    final days = [
      l10n.weekdayMonNarrow,
      l10n.weekdayTueNarrow,
      l10n.weekdayWedNarrow,
      l10n.weekdayThuNarrow,
      l10n.weekdayFriNarrow,
      l10n.weekdaySatNarrow,
      l10n.weekdaySunNarrow,
    ];

    // Calculate this week's data
    final now = DateTime.now();
    final weekDaysData = <int>[];
    final dayLetters = <String>[];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final key =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final record = recordsMap[key];
      final count = record?.completedCount ?? 0;
      weekDaysData.add(count);

      dayLetters.add(days[date.weekday - 1]);
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PrayerHistoryDashboard()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        decoration: BoxDecoration(
          color: context
              .sukoonColors
              .surface, // Dark background matching the image
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.prayerWeeklyActivity,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 11,
                letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.5),
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 36),
            // Mini week bar chart
            SizedBox(
              height: 100,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(7, (i) {
                  final count = weekDaysData[i];
                  final isToday = i == 6;
                  final double barHeight = count > 0
                      ? (count / 5 * 60).clamp(10.0, 60.0)
                      : 3.0;

                  return SizedBox(
                    width: 36,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (count > 0)
                          Text(
                            '$count',
                            style: TextStyle(
                              color: context.sukoonColors.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        if (count > 0) const SizedBox(height: 6),

                        Container(
                          width: double.infinity,
                          height: barHeight,
                          decoration: BoxDecoration(
                            color: count > 0
                                ? (isToday ? _gold : const Color(0xFF7D5F23))
                                : context.sukoonColors.textPrimary.withValues(
                                    alpha: 0.08,
                                  ),
                            borderRadius: count > 0
                                ? BorderRadius.circular(6)
                                : BorderRadius.circular(1.5),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          dayLetters[i],
                          style: TextStyle(
                            color: context.sukoonColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
