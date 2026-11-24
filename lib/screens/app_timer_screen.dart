import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/hub_theme_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/screen_time_provider.dart';
import '../services/native_app_blocker_service.dart';
import '../utils/arabic_text_utils.dart';
import '../widgets/swipe_back_wrapper.dart';

/// App Timer — styled after Focus & Kahf Mode:
/// calm sage Material 3 minimalism with two views:
///   0 — Usage insight (today + 7-day chart + per-app breakdown)
///   1 — Gentle limits (on-device per-app time limits)
class AppTimerScreen extends ConsumerStatefulWidget {
  const AppTimerScreen({super.key});

  @override
  ConsumerState<AppTimerScreen> createState() => _AppTimerScreenState();
}

class _AppTimerScreenState extends ConsumerState<AppTimerScreen>
    with WidgetsBindingObserver {
  int _tab = 0;
  int _selectedDay = 0;

  bool? _usage;
  bool _overlay = false;
  bool _notif = true;
  bool _loadingStats = false;

  static const _seed = Color(0xff698068);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPerms(initialLoad: true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshPerms();
  }

  Future<void> _refreshPerms({bool initialLoad = false}) async {
    final usage = await NativeAppBlockerService.hasUsageStatsPermission();
    final overlay = await NativeAppBlockerService.hasOverlayPermission();
    final notif = await NativeAppBlockerService.hasNotificationPermission();
    if (!mounted) return;
    setState(() {
      _usage = usage;
      _overlay = overlay;
      _notif = notif;
    });
    if (usage) _loadStats();
  }

  Future<void> _loadStats() async {
    if (_loadingStats) return;
    setState(() => _loadingStats = true);
    await ref.read(screenTimeProvider.notifier).refreshUsageStats();
    if (mounted) setState(() => _loadingStats = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final light = ref.watch(hubThemeLightModeProvider);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = ArabicTextUtils.applyLocalizedTypography(
      ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seed,
          brightness: light ? Brightness.light : Brightness.dark,
        ),
      ),
      isArabic: isArabic,
    );
    final cs = theme.colorScheme;
    final st = ref.watch(screenTimeProvider);

    return Theme(
      data: theme,
      child: SwipeBackWrapper(
        child: Scaffold(
          backgroundColor: cs.surface,
          appBar: AppBar(
            backgroundColor: cs.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(l10n.appTimerTitle),
            centerTitle: false,
            actions: [
              if (_usage == true)
                IconButton(
                  tooltip: l10n.appTimerRefreshTooltip,
                  onPressed: _loadStats,
                  icon: _loadingStats
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh_rounded),
                ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: _usage == null
                ? const Center(
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : (_usage == false ? _onboarding(theme) : _content(theme, st)),
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════ ONBOARDING (Kahf style)
  Widget _onboarding(ThemeData theme) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      children: [
        Text(
          l10n.appTimerOnboardingTitle,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l10n.appTimerOnboardingSub,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: cs.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        _permRow(
          theme: theme,
          icon: Icons.bar_chart_rounded,
          title: l10n.appTimerPermUsageTitle,
          subtitle: l10n.appTimerPermUsageSub,
          granted: _usage == true,
          onEnable: NativeAppBlockerService.requestUsageStatsPermission,
        ),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.5)),
        _permRow(
          theme: theme,
          icon: Icons.layers_outlined,
          title: l10n.appTimerPermOverlayTitle,
          subtitle: l10n.appTimerPermOverlaySub,
          granted: _overlay,
          onEnable: NativeAppBlockerService.requestOverlayPermission,
        ),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.5)),
        _permRow(
          theme: theme,
          icon: Icons.notifications_none_rounded,
          title: l10n.permNotificationName,
          subtitle: l10n.appTimerPermNotifSub,
          granted: _notif,
          onEnable: NativeAppBlockerService.requestNotificationPermission,
        ),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.5)),
        const SizedBox(height: 22),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lock_outline, size: 18, color: cs.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.appTimerPrivacyNote,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: () {
            HapticFeedback.selectionClick();
            NativeAppBlockerService.requestUsageStatsPermission();
          },
          child: Text(l10n.appTimerOpenUsageSettings),
        ),
      ],
    );
  }

  Widget _permRow({
    required ThemeData theme,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool granted,
    required Future<void> Function() onEnable,
  }) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: cs.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  granted ? l10n.zenPermStatusEnabled : l10n.appTimerPermNeeded,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: granted ? cs.primary : cs.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (!granted) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: () async {
                HapticFeedback.selectionClick();
                await onEnable();
              },
              child: Text(l10n.commonEnable),
            ),
          ],
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════ CONTENT
  Widget _content(ThemeData theme, ScreenTimeState st) {
    final l10n = context.l10n;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              segments: [
                ButtonSegment(
                  value: 0,
                  label: Text(l10n.appTimerTabUsage),
                  icon: const Icon(Icons.insights_rounded, size: 18),
                ),
                ButtonSegment(
                  value: 1,
                  label: Text(l10n.appTimerTabLimits),
                  icon: const Icon(Icons.timelapse_rounded, size: 18),
                ),
              ],
              selected: {_tab},
              onSelectionChanged: (sel) {
                HapticFeedback.selectionClick();
                setState(() => _tab = sel.first);
              },
            ),
          ),
        ),
        Expanded(
          child: _tab == 0 ? _usageView(theme, st) : _limitsView(theme, st),
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════ USAGE VIEW
  Widget _usageView(ThemeData theme, ScreenTimeState st) {
    final l10n = context.l10n;
    final daily = st.dailyStats;
    final cs = theme.colorScheme;

    if (daily.isEmpty) {
      return _emptyState(
        theme: theme,
        icon: Icons.insights_rounded,
        title: _loadingStats ? l10n.appTimerLoadingUsage : l10n.appTimerNoUsageToday,
        subtitle: _loadingStats ? null : l10n.appTimerNoUsageTodaySub,
      );
    }
    final dayIdx = _selectedDay.clamp(0, daily.length - 1);
    final selected = daily[dayIdx];
    final today = daily[0];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        _todayHero(theme, today, daily.length > 1 ? daily[1] : null),
        const SizedBox(height: 24),
        Text(
          l10n.sessionTimerLast7Days,
          style: theme.textTheme.titleSmall?.copyWith(
            color: cs.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        _barChart(theme, daily),
        const SizedBox(height: 24),
        Text(
          dayIdx == 0
              ? l10n.appTimerTodayApps
              : l10n.appTimerDayApps(_dayLabel(l10n, selected.date)),
          style: theme.textTheme.titleSmall?.copyWith(
            color: cs.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        _appBreakdown(theme, selected),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline, size: 14, color: cs.onSurfaceVariant),
            const SizedBox(width: 6),
            Text(
              l10n.appTimerOnDeviceOnly,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _todayHero(ThemeData theme, DailyUsageStat today, DailyUsageStat? yest) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    final h = today.totalTime.inHours;
    final m = today.totalTime.inMinutes.remainder(60);

    Widget? delta;
    if (yest != null && yest.totalTime.inMinutes > 0) {
      final tMs = today.totalTime.inMilliseconds;
      final yMs = yest.totalTime.inMilliseconds;
      final pct = (((tMs - yMs) / yMs) * 100).round();
      final isMore = tMs > yMs;
      delta = Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isMore ? cs.errorContainer : cs.primaryContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isMore ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
              size: 13,
              color: isMore ? cs.onErrorContainer : cs.onPrimaryContainer,
            ),
            const SizedBox(width: 4),
            Text(
              l10n.appTimerDeltaVsYesterday(pct.abs()),
              style: theme.textTheme.labelSmall?.copyWith(
                color: isMore ? cs.onErrorContainer : cs.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    final mostUsed = today.apps.isNotEmpty ? today.apps.first : null;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.commonToday,
            style: theme.textTheme.labelLarge?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                l10n.commonHoursMinutes(h, m),
                style: theme.textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w300,
                  letterSpacing: ArabicTextUtils.safeLetterSpacing(context, -1.0),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const Spacer(),
              if (delta != null) delta,
            ],
          ),
          if (mostUsed != null) ...[
            const SizedBox(height: 14),
            Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.45)),
            const SizedBox(height: 14),
            Row(
              children: [
                _avatar(theme, mostUsed.appName, 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.appTimerMostUsed,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        mostUsed.appName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  _fmt(l10n, mostUsed.usageTime),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: cs.primary,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _barChart(ThemeData theme, List<DailyUsageStat> daily) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    final maxMs = daily
        .map((d) => d.totalTime.inMilliseconds)
        .fold<int>(0, (a, b) => b > a ? b : a);
    if (maxMs == 0) {
      return _miniCard(
        theme,
        Text(
          l10n.appTimerNoDataYet,
          style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
        ),
      );
    }
    final reversed = daily.reversed.toList();
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 108,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < reversed.length; i++)
                  Builder(builder: (_) {
                    final day = reversed[i];
                    final origIdx = reversed.length - 1 - i;
                    final on = _selectedDay == origIdx;
                    final ratio = day.totalTime.inMilliseconds / maxMs;
                    final barH = (ratio * 84).clamp(4.0, 84.0);
                    return Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _selectedDay = origIdx);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            AnimatedOpacity(
                              opacity: on ? 1 : 0,
                              duration: const Duration(milliseconds: 160),
                              child: Text(
                                _fmtShort(l10n, day.totalTime),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: cs.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOut,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: barH,
                              decoration: BoxDecoration(
                                color: on
                                    ? cs.primary
                                    : cs.primary.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (int i = 0; i < reversed.length; i++)
                Expanded(
                  child: Text(
                    reversed.length - 1 - i == 0
                        ? l10n.commonToday
                        : _weekdayLetter(l10n, reversed[i].date),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: _selectedDay == reversed.length - 1 - i
                          ? cs.primary
                          : cs.onSurfaceVariant,
                      fontWeight: _selectedDay == reversed.length - 1 - i
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _appBreakdown(ThemeData theme, DailyUsageStat day) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    final apps = day.apps;
    if (apps.isEmpty) {
      return _miniCard(
        theme,
        Text(
          l10n.appTimerNoAppUsage,
          style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
        ),
      );
    }
    final sumMs = apps.fold<int>(0, (a, e) => a + e.usageTime.inMilliseconds);
    final maxMs = apps
        .map((e) => e.usageTime.inMilliseconds)
        .fold<int>(0, (a, b) => b > a ? b : a);
    final shown = apps.take(12).toList();
    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Column(
        children: [
          for (int i = 0; i < shown.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: 62,
                color: cs.outlineVariant.withValues(alpha: 0.35),
              ),
            _appRow(theme, shown[i], sumMs, maxMs, i == 0),
          ],
        ],
      ),
    );
  }

  Widget _appRow(
    ThemeData theme,
    AppUsageEntry app,
    int sumMs,
    int maxMs,
    bool top,
  ) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    final pct =
        sumMs > 0 ? ((app.usageTime.inMilliseconds / sumMs) * 100).round() : 0;
    final ratio = maxMs > 0 ? app.usageTime.inMilliseconds / maxMs : 0.0;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
      child: Column(
        children: [
          Row(
            children: [
              _avatar(theme, app.appName, 32),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.appName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      l10n.appTimerPctOfTotal(pct),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                _fmt(l10n, app.usageTime),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: top ? cs.primary : cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: ratio.clamp(0.0, 1.0),
              minHeight: 3,
              backgroundColor: cs.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation(
                top ? cs.primary : cs.primary.withValues(alpha: 0.55),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════ LIMITS VIEW
  Widget _limitsView(ThemeData theme, ScreenTimeState st) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    final configs = st.appConfigs.entries.toList()
      ..sort((a, b) => _nameFor(a.key)
          .toLowerCase()
          .compareTo(_nameFor(b.key).toLowerCase()));
    final needReliability = st.featureEnabled && !_overlay;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          secondary: Icon(Icons.self_improvement_rounded, color: cs.primary),
          title: Text(l10n.appTimerGentleReminders),
          subtitle: Text(l10n.appTimerGentleRemindersSub),
          value: st.featureEnabled,
          onChanged: (v) {
            HapticFeedback.selectionClick();
            ref.read(screenTimeProvider.notifier).setEnabled(v);
          },
        ),
        if (needReliability) ...[
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            color: cs.secondaryContainer.withValues(alpha: 0.55),
            child: ListTile(
              leading: Icon(Icons.layers_outlined, color: cs.onSecondaryContainer),
              title: Text(
                l10n.appTimerEnableOverlayNudge,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSecondaryContainer,
                ),
              ),
              trailing: TextButton(
                onPressed: () async {
                  HapticFeedback.selectionClick();
                  await NativeAppBlockerService.requestOverlayPermission();
                },
                child: Text(l10n.appTimerFix),
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.45)),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              l10n.appTimerMonitoredApps,
              style: theme.textTheme.titleSmall?.copyWith(
                color: cs.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            FilledButton.tonalIcon(
              onPressed: () => _showAddApps(theme),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: Text(l10n.appTimerAddApp),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (configs.isEmpty)
          _miniCard(
            theme,
            Column(
              children: [
                Icon(Icons.timelapse_rounded,
                    color: cs.onSurfaceVariant, size: 28),
                const SizedBox(height: 10),
                Text(
                  l10n.appTimerNoAppsYet,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.appTimerNoAppsYetSub,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
        else ...[
          for (int i = 0; i < configs.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                color: cs.outlineVariant.withValues(alpha: 0.35),
              ),
            _limitRow(theme, configs[i].key, configs[i].value),
          ],
          const SizedBox(height: 14),
          Text(
            l10n.appTimerLimitsHint,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  Widget _limitRow(ThemeData theme, String pkg, AppTimerConfig cfg) {
    final l10n = context.l10n;
    final cs = theme.colorScheme;
    final name = _nameFor(pkg);
    final limitLabel = cfg.alwaysAsk
        ? l10n.appTimerAskEachTime
        : l10n.commonMinutesShort(cfg.defaultMinutes);
    final on = cfg.enabled;

    return Dismissible(
      key: ValueKey('limit_$pkg'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        HapticFeedback.mediumImpact();
        ref.read(screenTimeProvider.notifier).removeAppTimer(pkg);
      },
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 20),
        color: cs.errorContainer.withValues(alpha: 0.45),
        child: Icon(Icons.delete_outline_rounded, color: cs.onErrorContainer),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Opacity(opacity: on ? 1 : 0.45, child: _avatar(theme, name, 36)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: on ? cs.onSurface : cs.onSurfaceVariant,
                ),
              ),
            ),
            ActionChip(
              avatar: const Icon(Icons.schedule_rounded, size: 15),
              label: Text(limitLabel),
              onPressed: () => _showLimitPicker(theme, pkg, name, cfg),
            ),
            const SizedBox(width: 6),
            Switch(
              value: on,
              onChanged: (v) {
                HapticFeedback.selectionClick();
                ref.read(screenTimeProvider.notifier).updateAppTimer(pkg, enabled: v);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ── Add apps sheet ──
  void _showAddApps(ThemeData theme) {
    HapticFeedback.selectionClick();
    final searchCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) {
        return Theme(
          data: theme,
          child: StatefulBuilder(builder: (ctx, setSheet) {
            final l10n = ctx.l10n;
            final st = ref.read(screenTimeProvider);
            final all = ref.read(installedAppsProvider);
            final q = ArabicTextUtils.normalizeForSearch(searchCtrl.text);
            final list = all
                .where((a) => a.packageName != 'com.sukoon.launcher')
                .where((a) =>
                    q.isEmpty ||
                    ArabicTextUtils.normalizeForSearch(a.displayName).contains(q) ||
                    ArabicTextUtils.normalizeForSearch(a.appName).contains(q))
                .toList()
              ..sort((a, b) {
                final ca = st.appConfigs.containsKey(a.packageName) ? 0 : 1;
                final cb = st.appConfigs.containsKey(b.packageName) ? 0 : 1;
                if (ca != cb) return ca - cb;
                return a.displayName
                    .toLowerCase()
                    .compareTo(b.displayName.toLowerCase());
              });
            return SizedBox(
              height: MediaQuery.of(ctx).size.height * 0.82,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(ctx).viewInsets.bottom,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          l10n.appTimerAddAppsTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: searchCtrl,
                        onChanged: (_) => setSheet(() {}),
                        decoration: InputDecoration(
                          hintText: l10n.commonSearchApps,
                          prefixIcon: const Icon(Icons.search_rounded),
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (_, i) {
                          final app = list[i];
                          final added = st.appConfigs.containsKey(app.packageName);
                          return ListTile(
                            leading: _avatar(theme, app.displayName, 36),
                            title: Text(app.displayName),
                            trailing: Icon(
                              added
                                  ? Icons.check_circle_rounded
                                  : Icons.add_circle_outline_rounded,
                              color: added
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              final n = ref.read(screenTimeProvider.notifier);
                              if (added) {
                                n.removeAppTimer(app.packageName);
                              } else {
                                n.addAppTimer(app.packageName);
                              }
                              setSheet(() {});
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    ).whenComplete(searchCtrl.dispose);
  }

  // ── Limit picker sheet (ChoiceChips like Focus / Kahf) ──
  void _showLimitPicker(
    ThemeData theme,
    String pkg,
    String name,
    AppTimerConfig cfg,
  ) {
    HapticFeedback.selectionClick();
    const presets = [5, 10, 15, 30, 45, 60, 90];
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        final l10n = ctx.l10n;
        return Theme(
          data: theme,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.appTimerLimitForApp(name),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.help_outline_rounded,
                      color: cfg.alwaysAsk
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    title: Text(l10n.appTimerAskMeEachTime),
                    trailing: cfg.alwaysAsk
                        ? Icon(Icons.check_rounded,
                            color: theme.colorScheme.primary)
                        : null,
                    onTap: () {
                      ref
                          .read(screenTimeProvider.notifier)
                          .updateAppTimer(pkg, alwaysAsk: true);
                      Navigator.pop(ctx);
                    },
                  ),
                  const Divider(height: 16),
                  Text(
                    l10n.appTimerDailyLimit,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final m in presets)
                        ChoiceChip(
                          label: Text(l10n.commonMinutesSpaced(m)),
                          selected: !cfg.alwaysAsk && cfg.defaultMinutes == m,
                          onSelected: (_) {
                            ref.read(screenTimeProvider.notifier).updateAppTimer(
                                  pkg,
                                  alwaysAsk: false,
                                  defaultMinutes: m,
                                );
                            Navigator.pop(ctx);
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ══════════════════════════════════════════════════════ shared bits
  Widget _emptyState({
    required ThemeData theme,
    required IconData icon,
    required String title,
    String? subtitle,
  }) {
    final cs = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: cs.onSurfaceVariant.withValues(alpha: 0.55), size: 36),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _miniCard(ThemeData theme, Widget child) {
    final cs = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Center(child: child),
    );
  }

  Widget _avatar(ThemeData theme, String name, double size) {
    final cs = theme.colorScheme;
    final letter = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: TextStyle(
          color: cs.onPrimaryContainer,
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  String _nameFor(String pkg) {
    final apps = ref.read(installedAppsProvider);
    for (final a in apps) {
      if (a.packageName == pkg) return a.displayName;
    }
    final seg = pkg.split('.');
    return seg.isNotEmpty ? _cap(seg.last) : pkg;
  }

  String _cap(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  String _fmt(AppLocalizations l10n, Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0) return l10n.commonHoursMinutes(h, m);
    return l10n.commonMinutesShort(m);
  }

  String _fmtShort(AppLocalizations l10n, Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0) return m > 0 ? l10n.commonHoursMinutesCompact(h, m) : l10n.commonHoursShort(h);
    return l10n.commonMinutesShort(m);
  }

  String _dayLabel(AppLocalizations l10n, String date) {
    final dt = DateTime.tryParse(date);
    if (dt == null) return date;
    final wd = [
      l10n.weekdayMonShort,
      l10n.weekdayTueShort,
      l10n.weekdayWedShort,
      l10n.weekdayThuShort,
      l10n.weekdayFriShort,
      l10n.weekdaySatShort,
      l10n.weekdaySunShort,
    ];
    return wd[(dt.weekday - 1) % 7];
  }

  String _weekdayLetter(AppLocalizations l10n, String date) {
    final dt = DateTime.tryParse(date);
    if (dt == null) return '';
    final wd = [
      l10n.weekdayMonNarrow,
      l10n.weekdayTueNarrow,
      l10n.weekdayWedNarrow,
      l10n.weekdayThuNarrow,
      l10n.weekdayFriNarrow,
      l10n.weekdaySatNarrow,
      l10n.weekdaySunNarrow,
    ];
    return wd[(dt.weekday - 1) % 7];
  }
}
