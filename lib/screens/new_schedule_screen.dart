import '../utils/date_time_format.dart';
import '../theme/app_palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../providers/screen_time_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/productivity_provider.dart';
import '../models/productivity_models.dart';
import '../utils/arabic_text_utils.dart';

// ═══════════════════════════════════════════════════════════════════════
//  NEW SCHEDULE — minimal block-schedule creation screen
//
//  • Tap a Start / End time → standard wheel (Cupertino) time picker.
//  • Toggle the 7 day circles (Mon–Sun) — active filled with warm amber.
//  • Pick distracting apps as chips, sorted by descending 7-day usage.
//  • Save is disabled until ≥1 app AND ≥1 day are selected; it creates a
//    time-based AppBlockRule via [appBlockRuleProvider].
// ═══════════════════════════════════════════════════════════════════════

class NewScheduleScreen extends ConsumerStatefulWidget {
  /// When non-null the screen edits an existing schedule instead of creating
  /// a new one (prefills name, times, days and apps; Save calls updateRule).
  final AppBlockRule? existing;

  const NewScheduleScreen({super.key, this.existing});

  @override
  ConsumerState<NewScheduleScreen> createState() => _NewScheduleScreenState();
}

class _NewScheduleScreenState extends ConsumerState<NewScheduleScreen> {
  // Defaults mirror the spec example: 08:00 PM → 11:00 PM.
  TimeOfDay _start = const TimeOfDay(hour: 20, minute: 0);
  TimeOfDay _end = const TimeOfDay(hour: 23, minute: 0);

  final Set<int> _days = {}; // weekday 1 (Mon) … 7 (Sun)
  final Set<String> _apps = {}; // selected package names
  final _nameController = TextEditingController();
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      // Prefill from the rule being edited.
      _nameController.text = e.name;
      _start = TimeOfDay(hour: e.startHour ?? 20, minute: e.startMinute ?? 0);
      _end = TimeOfDay(hour: e.endHour ?? 23, minute: e.endMinute ?? 0);
      _days.addAll(e.activeDays);
      _apps.addAll(e.blockedPackages);
    }
    // Make sure the most-used-apps list is fresh when the screen opens.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(screenTimeProvider.notifier).refreshUsageStats();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool get _canSave => _apps.isNotEmpty && _days.isNotEmpty;

  /// Falls back to an auto-generated time-based name when left blank.
  String _effectiveName(BuildContext context) {
    final typed = _nameController.text.trim();
    if (typed.isNotEmpty) return typed;
    return context.l10n.scheduleAutoFocusName(
      _fmtTime(context, _start),
      _fmtTime(context, _end),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────

  String _fmtTime(BuildContext context, TimeOfDay t) {
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    return DateFormat.jm(
      localeTag,
    ).formatWithEnglishDayPeriod(DateTime(2000, 1, 1, t.hour, t.minute));
  }

  Duration _span() {
    final s = _start.hour * 60 + _start.minute;
    var e = _end.hour * 60 + _end.minute;
    if (e <= s) e += 24 * 60; // overnight window
    return Duration(minutes: e - s);
  }

  String _fmtSpan(AppLocalizations l10n) {
    final d = _span();
    final h = d.inHours, m = d.inMinutes.remainder(60);
    if (h > 0 && m > 0) return l10n.commonHoursMinutes(h, m);
    if (h > 0) return l10n.commonHoursShort(h);
    return l10n.commonMinutesShort(m);
  }

  String _fmtUsage(AppLocalizations l10n, Duration d) {
    final h = d.inHours, m = d.inMinutes.remainder(60);
    if (h > 0 && m > 0) return l10n.commonHoursMinutesSpace(h, m);
    if (h > 0) return l10n.commonHoursShort(h);
    return l10n.commonMinutesWord(m);
  }

  Future<void> _pickTime(bool isStart) async {
    final l10n = context.l10n;
    final initial = isStart ? _start : _end;
    final picked = await _showWheelPicker(
      context,
      initial,
      isStart ? l10n.scheduleStartTimeTitle : l10n.scheduleEndTimeTitle,
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _start = picked;
        } else {
          _end = picked;
        }
      });
    }
  }

  Future<TimeOfDay?> _showWheelPicker(
    BuildContext context,
    TimeOfDay initial,
    String title,
  ) {
    final l10n = context.l10n;
    final now = DateTime.now();
    var temp = DateTime(
      now.year,
      now.month,
      now.day,
      initial.hour,
      initial.minute,
    );
    return showModalBottomSheet<TimeOfDay>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 12),
        decoration: BoxDecoration(
          color: context.sukoonColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: context.sukoonColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(
                      l10n.commonCancel,
                      style: TextStyle(
                        color: context.sukoonColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: context.sukoonColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(
                      ctx,
                      TimeOfDay(hour: temp.hour, minute: temp.minute),
                    ),
                    child: Text(
                      l10n.commonDone,
                      style: TextStyle(
                        color: context.sukoonColors.accent,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 200,
              child: CupertinoTheme(
                data: CupertinoThemeData(
                  brightness: Theme.of(ctx).brightness,
                  primaryColor: ctx.sukoonColors.accent,
                ),
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: temp,
                  use24hFormat: false,
                  onDateTimeChanged: (d) => temp = d,
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_canSave || _saving) return;
    setState(() => _saving = true);
    final effectiveName = _effectiveName(context);
    final notifier = ref.read(appBlockRuleProvider.notifier);
    try {
      if (_isEdit) {
        await notifier.updateRule(
          widget.existing!.id,
          name: effectiveName,
          blockedPackages: _apps.toList(),
          isTimeBased: true,
          startHour: _start.hour,
          startMinute: _start.minute,
          endHour: _end.hour,
          endMinute: _end.minute,
          activeDays: _days.toList()..sort(),
        );
      } else {
        await notifier.addRule(
          name: effectiveName,
          blockedPackages: _apps.toList(),
          isTimeBased: true,
          startHour: _start.hour,
          startMinute: _start.minute,
          endHour: _end.hour,
          endMinute: _end.minute,
          activeDays: _days.toList()..sort(),
        );
      }
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.scheduleSaveError),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  // ── Build ────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final week = ref.watch(screenTimeProvider).weekUsage; // sorted desc, >0 min

    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _header(l10n),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
                physics: const ClampingScrollPhysics(),
                children: [
                  _nameField(l10n),
                  const SizedBox(height: 22),
                  _timeRangeCard(l10n),
                  const SizedBox(height: 26),
                  _sectionLabel(l10n.scheduleRepeatLabel),
                  const SizedBox(height: 12),
                  _daySelector(l10n),
                  const SizedBox(height: 28),
                  _appsHeader(l10n),
                  const SizedBox(height: 14),
                  _appsList(l10n, week),
                ],
              ),
            ),
            _bottomBar(l10n),
          ],
        ),
      ),
    );
  }

  Widget _header(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.sukoonColors.background,
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 16,
                color: context.sukoonColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            _isEdit ? l10n.scheduleEditTitle : l10n.scheduleNewTitle,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, -0.4),
            ),
          ),
        ],
      ),
    );
  }

  // ── Name ──
  Widget _nameField(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(l10n.scheduleNameLabel),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: context.sukoonColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.sukoonColors.border),
          ),
          child: TextField(
            controller: _nameController,
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            cursorColor: context.sukoonColors.accent,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            maxLength: 30,
            decoration: InputDecoration(
              hintText: l10n.scheduleNameHint,
              hintStyle: TextStyle(
                color: context.sukoonColors.textMuted,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              counterText: '',
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              prefixIcon: Icon(
                Icons.drive_file_rename_outline_rounded,
                size: 18,
                color: context.sukoonColors.textSecondary,
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 44),
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String s) => Text(
    ArabicTextUtils.isRtl(context) ? s : s.toUpperCase(),
    style: TextStyle(
      color: context.sukoonColors.textMuted,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.4),
    ),
  );

  // ── Time range ──
  Widget _timeRangeCard(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.sukoonColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _timeBlock(l10n, l10n.scheduleStartLabel, _start, true),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: context.sukoonColors.textMuted.withAlpha(200),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: context.sukoonColors.accent.withAlpha(28),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _fmtSpan(l10n),
                  style: TextStyle(
                    color: context.sukoonColors.accent,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Expanded(child: _timeBlock(l10n, l10n.scheduleEndLabel, _end, false)),
        ],
      ),
    );
  }

  Widget _timeBlock(
    AppLocalizations l10n,
    String label,
    TimeOfDay t,
    bool isStart,
  ) {
    return GestureDetector(
      onTap: () => _pickTime(isStart),
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: context.sukoonColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.2),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _fmtTime(context, t),
            style: TextStyle(
              color: context.sukoonColors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, -0.5),
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.edit_rounded,
                size: 11,
                color: context.sukoonColors.accent.withAlpha(180),
              ),
              const SizedBox(width: 4),
              Text(
                l10n.scheduleTapToSet,
                style: TextStyle(
                  color: context.sukoonColors.accent.withAlpha(180),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Day selector ──
  Widget _daySelector(AppLocalizations l10n) {
    final labels = [
      l10n.weekdayMonNarrow,
      l10n.weekdayTueNarrow,
      l10n.weekdayWedNarrow,
      l10n.weekdayThuNarrow,
      l10n.weekdayFriNarrow,
      l10n.weekdaySatNarrow,
      l10n.weekdaySunNarrow,
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (i) {
        final weekday = i + 1; // 1..7
        final active = _days.contains(weekday);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (active) {
                _days.remove(weekday);
              } else {
                _days.add(weekday);
              }
            });
          },
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? context.sukoonColors.accent : Colors.transparent,
              border: Border.all(
                color: active
                    ? context.sukoonColors.accent
                    : context.sukoonColors.border,
                width: 1.4,
              ),
            ),
            child: Text(
              labels[i],
              style: TextStyle(
                color: active
                    ? context.sukoonColors.onAccent
                    : context.sukoonColors.textSecondary,
                fontSize: ArabicTextUtils.isRtl(context) ? 12.5 : 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      }),
    );
  }

  // ── Apps ──
  Widget _appsHeader(AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.scheduleChooseApps,
                style: TextStyle(
                  color: context.sukoonColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: ArabicTextUtils.safeLetterSpacing(
                    context,
                    -0.3,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                l10n.scheduleScreenTime7d,
                style: TextStyle(
                  color: context.sukoonColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        if (_apps.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.sukoonColors.accent.withAlpha(28),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              l10n.scheduleSelectedCount(_apps.length),
              style: TextStyle(
                color: context.sukoonColors.accent,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }

  Widget _appsList(AppLocalizations l10n, List<AppUsageEntry> week) {
    if (week.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
        decoration: BoxDecoration(
          color: context.sukoonColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.sukoonColors.border),
        ),
        child: Column(
          children: [
            Icon(
              Icons.bar_chart_rounded,
              size: 28,
              color: context.sukoonColors.textMuted,
            ),
            const SizedBox(height: 10),
            Text(
              l10n.scheduleNoUsageData,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.scheduleNoUsageDataSub,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.sukoonColors.textMuted,
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ],
        ),
      );
    }

    // Nicer names where the native label is missing.
    final installed = ref.watch(installedAppsProvider);
    final nameByPkg = {for (final a in installed) a.packageName: a.displayName};

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: week.map((e) {
        final name = e.appName.isNotEmpty
            ? e.appName
            : (nameByPkg[e.packageName] ?? e.packageName);
        final sel = _apps.contains(e.packageName);
        return _appChip(e.packageName, name, _fmtUsage(l10n, e.usageTime), sel);
      }).toList(),
    );
  }

  Widget _appChip(String pkg, String name, String usage, bool sel) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (sel) {
            _apps.remove(pkg);
          } else {
            _apps.add(pkg);
          }
        });
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: sel
              ? context.sukoonColors.accent
              : context.sukoonColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: sel
                ? context.sukoonColors.accent
                : context.sukoonColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (sel) ...[
              Icon(
                Icons.check_rounded,
                size: 15,
                color: context.sukoonColors.onAccent,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              name,
              style: TextStyle(
                color: sel
                    ? context.sukoonColors.onAccent
                    : context.sukoonColors.textPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 7),
            Text(
              usage,
              style: TextStyle(
                color: sel
                    ? context.sukoonColors.onAccent.withAlpha(170)
                    : context.sukoonColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Sticky bottom bar ──
  Widget _bottomBar(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
      decoration: BoxDecoration(
        color: context.sukoonColors.background,
        border: Border(top: BorderSide(color: context.sukoonColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: context.sukoonColors.background,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    l10n.commonCancel,
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: _canSave ? _save : null,
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _canSave
                        ? context.sukoonColors.accent
                        : context.sukoonColors.accent.withAlpha(38),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: _saving
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: context.sukoonColors.onAccent,
                          ),
                        )
                      : Text(
                          l10n.commonSave,
                          style: TextStyle(
                            color: _canSave
                                ? context.sukoonColors.onAccent
                                : context.sukoonColors.textMuted,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
