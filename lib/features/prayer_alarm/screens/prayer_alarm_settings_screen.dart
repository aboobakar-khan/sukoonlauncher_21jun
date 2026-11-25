import '../../../theme/app_palette.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:permission_handler/permission_handler.dart';
import 'package:location/location.dart' as loc;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../l10n/l10n.dart';
import '../../../l10n/locale_formats.dart';
import '../../../providers/time_format_provider.dart';
import '../../../providers/fasting_provider.dart';
import '../../../providers/display_settings_provider.dart';
import '../../../utils/arabic_text_utils.dart';
import '../../../widgets/swipe_back_wrapper.dart';
import '../providers/prayer_alarm_provider.dart';
import '../models/prayer_alarm_config.dart';
import '../services/aladhan_api_service.dart';
import '../services/prayer_alarm_service.dart';
import '../services/location_service.dart';
import '../utils/prayer_time_utils.dart';
import '../widgets/salah_wake_widgets.dart';
import 'permission_setup_screen.dart';

// ═══════════════════════════════════════════════════════════════════
//  Salah Wake — Unified single-page redesign
//  No tabs, no bottom activate button, everything on one screen.
//  Alarm modes: off / notify / adhan
//  Saves instantly on interaction.
// ═══════════════════════════════════════════════════════════════════

class PrayerAlarmSettingsScreen extends ConsumerStatefulWidget {
  const PrayerAlarmSettingsScreen({super.key});

  @override
  ConsumerState<PrayerAlarmSettingsScreen> createState() =>
      _PrayerAlarmSettingsScreenState();
}

class _PrayerAlarmSettingsScreenState
    extends ConsumerState<PrayerAlarmSettingsScreen> {
  final _cityController = TextEditingController();
  bool _isLocating = false;
  bool _isSearching = false;
  List<Map<String, dynamic>> _searchResults = [];
  int _cityQuery = 0;
  bool _showLocationSearch = false;
  bool _showCalcMethod = false;
  bool _showAsrSchool = false;
  String? _autoDetectedCity;

  final LayerLink _searchLayerLink = LayerLink();
  final FocusNode _searchFocusNode = FocusNode();
  OverlayEntry? _searchOverlay;

  // Date navigation
  DateTime _viewDate = DateTime.now();
  DailyPrayerTimes? _viewTimes;
  String _lastDay = todayDateKey();
  int _dateRequest = 0;
  bool _viewLoading = false;

  // Countdown timer
  Timer? _countdownTimer;
  Duration _timeUntilNext = Duration.zero;
  String _nextPrayerName = '';

  // Fasting alarm modes — persisted via SharedPreferences
  String _suhoorMode = 'off';
  String _iftarMode = 'off';
  static const _kSuhoorModeKey = 'fasting_suhoor_alarm_mode';
  static const _kIftarModeKey = 'fasting_iftar_alarm_mode';

  @override
  void initState() {
    super.initState();
    _loadFastingModes(); // load persisted Suhoor/Iftar alarm modes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final config = ref.read(prayerAlarmProvider).config;
      if (config.locationLabel.isNotEmpty) {
        _cityController.text = config.locationLabel;
      }
      _loadViewDate(DateTime.now());
      _startCountdown();
    });

    _searchFocusNode.addListener(() {
      if (!_searchFocusNode.hasFocus) {
        _removeSearchOverlay();
      } else if (_searchResults.isNotEmpty) {
        _showSearchOverlay();
      }
    });
  }

  void _removeSearchOverlay() {
    _searchOverlay?.remove();
    _searchOverlay = null;
  }

  // ── FASTING ALARM MODE PERSISTENCE ──

  Future<void> _loadFastingModes() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _suhoorMode = prefs.getString(_kSuhoorModeKey) ?? 'off';
        _iftarMode = prefs.getString(_kIftarModeKey) ?? 'off';
      });
    }
  }

  Future<void> _saveSuhoorMode(String mode) => _setFastingMode('Suhoor', mode);
  Future<void> _saveIftarMode(String mode) => _setFastingMode('Iftar', mode);

  // ── DATE NAVIGATION ──

  Future<void> _loadViewDate(DateTime d) async {
    if (!mounted) return;
    final request = ++_dateRequest;
    setState(() {
      _viewDate = d;
      _viewTimes = null;
      _viewLoading = true;
    });
    final stateNow = ref.read(prayerAlarmProvider);
    final key = dateKeyFor(d);
    final todayKey = todayDateKey();
    DailyPrayerTimes? times;
    if (key == todayKey && stateNow.todayTimes?.dateKey == key) {
      times = stateNow.todayTimes;
    } else {
      times = await ref.read(prayerAlarmProvider.notifier).fetchTimesForDate(d);
    }
    if (mounted && request == _dateRequest)
      setState(() {
        _viewTimes = times;
        _viewLoading = false;
      });
  }

  // ── COUNTDOWN ──

  void _startCountdown() {
    _tickCountdown();
    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _tickCountdown(),
    );
  }

  void _tickCountdown() {
    if (!mounted) return;
    final now = DateTime.now();
    final day = dateKeyFor(now);
    if (day != _lastDay) {
      final followingToday = dateKeyFor(_viewDate) == _lastDay;
      _lastDay = day;
      ref.read(prayerAlarmProvider.notifier).fetchTodayPrayerTimes();
      if (followingToday) _loadViewDate(now);
    }
    final state = ref.read(prayerAlarmProvider);
    if (state.todayTimes == null) return;
    const prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    for (final p in prayers) {
      final t = state.effectiveTimeFor(p, now) ?? '';
      if (t.isEmpty) continue;
      final parts = t.split(':');
      if (parts.length != 2) continue;
      final prayerDt = DateTime(
        now.year,
        now.month,
        now.day,
        int.tryParse(parts[0]) ?? 0,
        int.tryParse(parts[1]) ?? 0,
      );
      if (prayerDt.isAfter(now)) {
        final remaining = prayerDt.difference(now);
        final shouldTick = remaining.inMinutes < 1
            ? remaining.inSeconds != _timeUntilNext.inSeconds
            : remaining.inMinutes != _timeUntilNext.inMinutes;
        if (_nextPrayerName != p || shouldTick) {
          setState(() {
            _nextPrayerName = p;
            _timeUntilNext = remaining;
          });
        }
        return;
      }
    }
    // All today's prayers have passed — count down to tomorrow's Fajr if available.
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final fajr = state.effectiveTimeFor('Fajr', tomorrow) ?? '';
    if (fajr.isNotEmpty) {
      final parts = fajr.split(':');
      if (parts.length == 2) {
        final fajrDt = DateTime(
          tomorrow.year,
          tomorrow.month,
          tomorrow.day,
          int.tryParse(parts[0]) ?? 0,
          int.tryParse(parts[1]) ?? 0,
        );
        final remaining = fajrDt.difference(now);
        if (_nextPrayerName.isNotEmpty ||
            remaining.inMinutes != _timeUntilNext.inMinutes) {
          setState(() {
            _nextPrayerName = '';
            _timeUntilNext = remaining;
          });
        }
        return;
      }
    }
    if (_nextPrayerName.isNotEmpty || _timeUntilNext != Duration.zero) {
      setState(() {
        _nextPrayerName = '';
        _timeUntilNext = Duration.zero;
      });
    }
  }

  @override
  void dispose() {
    _removeSearchOverlay();
    _searchFocusNode.dispose();
    _countdownTimer?.cancel();
    _cityController.dispose();
    super.dispose();
  }

  // Uses fmt12h from salah_wake_widgets.dart

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(prayerAlarmProvider);
    final s = state.reminderSettings;

    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: context.sukoonColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 40),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildNextPrayerHero(state),
                    const SizedBox(height: 14),
                    _buildDateNavigator(),
                    const SizedBox(height: 10),
                    ..._buildPrayerRows(state, s),
                    const SizedBox(height: 24),
                    _buildSettingsBar(state),
                    const SizedBox(height: 20),
                    _sectionLabel(context.l10n.salahSettingsSectionDisplay),
                    const SizedBox(height: 10),
                    _buildWidgetToggle(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  HEADER
  // ══════════════════════════════════════════════════════

  Widget _buildHeader() {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 16, 6),
      child: Row(
        children: [
          // Circular back button — larger, clearer tap target.
          GestureDetector(
            onTap: () => Navigator.pop(context),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.sukoonColors.textPrimary.withAlpha(10),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 15,
                color: context.sukoonColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.salahWakeTitle,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: context.sukoonColors.textPrimary,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      -0.6,
                    ),
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.salahSettingsSubtitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: context.sukoonColors.textSecondary.withAlpha(160),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  SETTINGS BAR (Location · Source · Madhab)
  // ══════════════════════════════════════════════════════

  Widget _buildSettingsBar(PrayerAlarmState state) {
    final l10n = context.l10n;
    final hasLoc = state.config.locationLabel.isNotEmpty;
    final locLabel = hasLoc
        ? _shortCity(state.config.locationLabel)
        : l10n.salahSettingsSetLocation;
    final calcName = _calcMethodName(context, state.config.calculationMethod);
    final asrName = state.config.asrCalculationSchool == 1
        ? l10n.asrSchoolHanafi
        : l10n.asrSchoolShafii;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Container(
            decoration: BoxDecoration(
              color: context.sukoonColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.sukoonColors.textPrimary.withAlpha(12),
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _configCell(
                    flex: 5,
                    icon: hasLoc
                        ? Icons.location_on_rounded
                        : Icons.location_off_rounded,
                    iconColor: hasLoc
                        ? context.sukoonColors.success
                        : context.sukoonColors.textMuted,
                    label: l10n.salahSettingsChipLocation,
                    value: locLabel,
                    active: _showLocationSearch,
                    trailing: _isLocating
                        ? SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 1.3,
                              color: context.sukoonColors.success.withAlpha(
                                130,
                              ),
                            ),
                          )
                        : GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: _detectLocation,
                            child: Icon(
                              Icons.gps_fixed_rounded,
                              size: 14,
                              color: context.sukoonColors.success.withAlpha(
                                150,
                              ),
                            ),
                          ),
                    onTap: () async {
                      final on = await _ensureLocationOn();
                      if (!on) return;
                      setState(() {
                        _showLocationSearch = !_showLocationSearch;
                        if (_showLocationSearch) {
                          _showCalcMethod = false;
                          _showAsrSchool = false;
                        }
                      });
                    },
                  ),
                  _cellDivider(),
                  _configCell(
                    flex: 4,
                    icon: Icons.menu_book_rounded,
                    label: l10n.salahSettingsChipMethod,
                    value: calcName,
                    active: _showCalcMethod,
                    onTap: () => setState(() {
                      _showCalcMethod = !_showCalcMethod;
                      if (_showCalcMethod) {
                        _showLocationSearch = false;
                        _showAsrSchool = false;
                      }
                    }),
                  ),
                  _cellDivider(),
                  _configCell(
                    flex: 3,
                    icon: Icons.brightness_4_rounded,
                    label: l10n.salahSettingsChipMadhab,
                    value: asrName,
                    active: _showAsrSchool,
                    onTap: () => setState(() {
                      _showAsrSchool = !_showAsrSchool;
                      if (_showAsrSchool) {
                        _showLocationSearch = false;
                        _showCalcMethod = false;
                      }
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Expandable panels
        _animatedPanel(_showLocationSearch, _buildLocationExpanded(state)),
        _animatedPanel(_showCalcMethod, _buildCalcMethodPanel(state)),
        _animatedPanel(_showAsrSchool, _buildAsrSchoolPanel(state)),
      ],
    );
  }

  String _shortCity(String s) => s.split(',').first.trim();

  Widget _cellDivider() => Container(
    width: 1,
    margin: const EdgeInsets.symmetric(vertical: 12),
    color: context.sukoonColors.textPrimary.withAlpha(12),
  );

  // One modern cell of the config strip: small caps label over its value.
  Widget _configCell({
    required int flex,
    required IconData icon,
    required String label,
    required String value,
    required bool active,
    required VoidCallback onTap,
    Color? iconColor,
    Widget? trailing,
  }) {
    return Expanded(
      flex: flex,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: active
                ? context.sukoonColors.success.withAlpha(20)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    size: 13,
                    color:
                        iconColor ??
                        (active
                            ? context.sukoonColors.success
                            : context.sukoonColors.textMuted),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: ArabicTextUtils.safeLetterSpacing(
                          context,
                          0.8,
                        ),
                        color: context.sukoonColors.textMuted,
                      ),
                    ),
                  ),
                  Icon(
                    active
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 14,
                    color: context.sukoonColors.textMuted.withAlpha(130),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: active
                            ? context.sukoonColors.textPrimary
                            : context.sukoonColors.textSecondary,
                      ),
                    ),
                  ),
                  if (trailing != null) ...[const SizedBox(width: 5), trailing],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _animatedPanel(bool show, Widget child) {
    return AnimatedCrossFade(
      firstChild: const SizedBox(height: 0),
      secondChild: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: child,
      ),
      crossFadeState: show
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 220),
      sizeCurve: Curves.easeOut,
    );
  }

  // ══════════════════════════════════════════════════════
  //  DATE NAVIGATOR
  // ══════════════════════════════════════════════════════

  Widget _buildDateNavigator() {
    final l10n = context.l10n;
    final isRtl = ArabicTextUtils.isRtl(context);
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final now = DateTime.now();
    final viewDay = DateTime(_viewDate.year, _viewDate.month, _viewDate.day);
    final todayDay = DateTime(now.year, now.month, now.day);
    final dayDiff = viewDay.difference(todayDay).inDays;
    final isToday = dayDiff == 0;
    final dateStr = DateFormat('EEEE d MMMM', localeTag).format(_viewDate);
    final rawBadge = dayDiff == 0
        ? l10n.commonToday
        : dayDiff == 1
        ? l10n.commonTomorrow
        : dayDiff == -1
        ? l10n.commonYesterday
        : null;
    final dayBadge = rawBadge == null
        ? null
        : (isRtl ? rawBadge : rawBadge.toUpperCase());

    return Container(
      padding: const EdgeInsets.fromLTRB(6, 10, 6, 10),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(kSwRadius),
      ),
      child: Column(
        children: [
          Row(
            children: [
              NavArrow(
                icon: isRtl
                    ? Icons.chevron_right_rounded
                    : Icons.chevron_left_rounded,
                onTap: () {
                  HapticFeedback.selectionClick();
                  _loadViewDate(
                    DateTime(
                      _viewDate.year,
                      _viewDate.month,
                      _viewDate.day - 1,
                    ),
                  );
                },
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      dateStr,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: context.sukoonColors.textPrimary,
                      ),
                    ),
                    if (dayBadge != null || !isToday) ...[
                      const SizedBox(height: 3),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (dayBadge != null)
                            Text(
                              dayBadge,
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing:
                                    ArabicTextUtils.safeLetterSpacing(
                                      context,
                                      1.5,
                                    ),
                                color: isToday
                                    ? context.sukoonColors.success
                                    : context.sukoonColors.textSecondary,
                              ),
                            ),
                          if (!isToday) ...[
                            if (dayBadge != null) const SizedBox(width: 8),
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                _loadViewDate(todayDay);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: context.sukoonColors.success.withAlpha(
                                    24,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  l10n.commonToday,
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: context.sukoonColors.success,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              NavArrow(
                icon: isRtl
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                onTap: () {
                  HapticFeedback.selectionClick();
                  _loadViewDate(
                    DateTime(
                      _viewDate.year,
                      _viewDate.month,
                      _viewDate.day + 1,
                    ),
                  );
                },
              ),
            ],
          ),
          if (_viewLoading) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: context.sukoonColors.success,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  PRAYER ROWS
  // ══════════════════════════════════════════════════════

  // Determine the time state of each prayer
  PrayerTimeState _prayerTimeState(String prayer, DailyPrayerTimes times) {
    final isToday = dateKeyFor(_viewDate) == todayDateKey();
    if (!isToday) return PrayerTimeState.future;

    final now = DateTime.now();
    const ordered = ['Fajr', 'Sunrise', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    final idx = ordered.indexOf(prayer);
    if (idx < 0) return PrayerTimeState.future;

    // Parse this prayer time
    final t = times.timeFor(prayer);
    if (t.isEmpty) return PrayerTimeState.future;
    final parts = t.split(':');
    if (parts.length != 2) return PrayerTimeState.future;
    final prayerDt = DateTime(
      now.year,
      now.month,
      now.day,
      int.tryParse(parts[0]) ?? 0,
      int.tryParse(parts[1]) ?? 0,
    );

    if (prayerDt.isAfter(now)) {
      // This prayer is in the future
      // Check if it's the NEXT upcoming one
      for (int i = 0; i < idx; i++) {
        final prevT = times.timeFor(ordered[i]);
        if (prevT.isEmpty) continue;
        final prevParts = prevT.split(':');
        if (prevParts.length != 2) continue;
        final prevDt = DateTime(
          now.year,
          now.month,
          now.day,
          int.tryParse(prevParts[0]) ?? 0,
          int.tryParse(prevParts[1]) ?? 0,
        );
        if (prevDt.isAfter(now))
          return PrayerTimeState.future; // earlier prayer also future
      }
      return PrayerTimeState.current; // This is the next upcoming prayer
    }
    return PrayerTimeState.past;
  }

  List<Widget> _buildPrayerRows(
    PrayerAlarmState state,
    PrayerReminderSettings s,
  ) {
    final use24h = ref.watch(timeFormatProvider) == TimeFormat.hour24;
    final key = dateKeyFor(_viewDate);
    final times =
        state.cachedDays[key] ??
        (state.todayTimes?.dateKey == key ? state.todayTimes : null) ??
        (_viewTimes?.dateKey == key ? _viewTimes : null);
    if (times == null) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Center(
            child: TextButton(
              onPressed: () => _loadViewDate(_viewDate),
              child: Text(context.l10n.salahSettingsTimesUnavailableRetry),
            ),
          ),
        ),
      ];
    }

    const prayers = ['Fajr', 'Sunrise', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    return prayers.map((prayer) {
      final apiTime = times.timeFor(prayer);
      if (apiTime.isEmpty) return const SizedBox.shrink();

      final mode = s.notifTypeFor(prayer);
      final adj = s.adjustmentFor(prayer);
      final effectiveTime =
          state.effectiveTimeFor(prayer, _viewDate) ?? apiTime;
      final timeState = _prayerTimeState(prayer, times);

      return PrayerRow(
        prayer: prayer,
        apiTime: apiTime,
        effectiveTime: effectiveTime,
        adjustment: adj,
        mode: mode,
        timeState: timeState,
        use24h: use24h,
        onModeChanged: (newMode) async {
          // Check required permissions for the selected mode before saving
          final ok = await _checkPermissionsForMode(newMode);
          if (!ok) return; // user was prompted — don't save until they grant
          ref
              .read(prayerAlarmProvider.notifier)
              .setPrayerNotifType(prayer, newMode);
        },
        onAdjustmentChanged: (newAdj) {
          ref
              .read(prayerAlarmProvider.notifier)
              .setPrayerAdjustment(prayer, newAdj);
        },
      );
    }).toList();
  }

  // ══════════════════════════════════════════════════════
  //  PER-MODE PERMISSION CHECK
  // ══════════════════════════════════════════════════════

  /// Returns true if all required permissions for [mode] are granted.
  /// If anything is missing, shows a compact in-context dialog and returns false.
  Future<bool> _checkPermissionsForMode(String mode) async {
    if (mode == 'off') return true;

    // Required permissions per mode:
    //  notify     → Notifications
    //  adhan      → Notifications + Exact Alarms
    final needNotif = mode == 'notify' || mode == 'adhan';
    final needExact = needNotif;

    final notifOk = needNotif ? await Permission.notification.isGranted : true;
    final exactOk = needExact
        ? await PrayerAlarmService.canScheduleExactAlarms()
        : true;

    if (notifOk && exactOk) return true;

    // Build missing list
    if (!mounted) return false;
    final l10n = context.l10n;
    final missing = <String>[];
    if (!notifOk) missing.add(l10n.salahPermNotificationsTitle);
    if (!exactOk) missing.add(l10n.salahPermExactAlarmsTitle);

    final modeLabel = l10n.salahModeLabel(mode);

    final grant = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              color: Colors.amber,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                ctx.l10n.salahSettingsModeNeedsPerms(modeLabel),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: context.sukoonColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ctx.l10n.salahSettingsAlarmRequires,
              style: TextStyle(
                fontSize: 12,
                color: context.sukoonColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            ...missing.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 5,
                      color: Colors.amber.withAlpha(180),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      p,
                      style: TextStyle(
                        fontSize: 12,
                        color: context.sukoonColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              ctx.l10n.commonCancel,
              style: TextStyle(
                color: context.sukoonColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx, true);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.amber),
            child: Text(
              ctx.l10n.commonGrantAccess,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    if (grant != true) return false;
    // Open permission setup screen
    return await _openPermissionSetup(); // don't save mode until permissions granted
  }

  // ── Small caps section label (iOS grouped-list style) ──
  Widget _sectionLabel(String label, {String? subtitle}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.4),
              color: context.sukoonColors.textSecondary.withAlpha(150),
            ),
          ),
          if (subtitle != null) ...[
            const Spacer(),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 10.5,
                color: context.sukoonColors.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  NEXT PRAYER HERO — the page's focal point
  // ══════════════════════════════════════════════════════

  Widget _buildNextPrayerHero(PrayerAlarmState state) {
    final use24h = ref.watch(timeFormatProvider) == TimeFormat.hour24;
    final l10n = context.l10n;
    final isRtl = ArabicTextUtils.isRtl(context);
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final times = state.todayTimes;
    if (times == null && state.config.locationLabel.isNotEmpty) {
      return InkWell(
        onTap: state.isLoading
            ? null
            : ref.read(prayerAlarmProvider.notifier).fetchTodayPrayerTimes,
        child: _heroShell(
          icon: Icons.schedule,
          title: state.isLoading
              ? l10n.salahSettingsLoadingTimes
              : l10n.salahSettingsTimesUnavailable,
          subtitle: state.isLoading
              ? state.config.locationLabel
              : l10n.salahSettingsCheckConnRetry,
          accent: context.sukoonColors.textSecondary,
        ),
      );
    }
    if (times == null) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _showLocationSearch = true;
            _showCalcMethod = false;
            _showAsrSchool = false;
          });
        },
        child: _heroShell(
          icon: Icons.location_searching_rounded,
          title: l10n.salahSettingsSetYourLocation,
          subtitle: l10n.salahSettingsAutoDetectOrSearch,
          accent: context.sukoonColors.textSecondary,
        ),
      );
    }
    if (_nextPrayerName.isEmpty) {
      final now = DateTime.now();
      final tomorrow = DateTime(now.year, now.month, now.day + 1);
      final fajr = state.effectiveTimeFor('Fajr', tomorrow);
      if (fajr != null && fajr.isNotEmpty) {
        final h = _timeUntilNext.inHours;
        final m = _timeUntilNext.inMinutes.remainder(60);
        final countdown = _timeUntilNext > Duration.zero
            ? (h > 0
                  ? l10n.commonHoursMinutes(h, m)
                  : l10n.commonMinutesShort(m))
            : null;
        return Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          decoration: BoxDecoration(
            color: context.sukoonColors.accentSoft,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: context.sukoonColors.success.withAlpha(45),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.sukoonColors.success.withAlpha(28),
                ),
                child: Icon(
                  Icons.wb_twilight_rounded,
                  size: 22,
                  color: context.sukoonColors.success,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isRtl
                          ? l10n.commonTomorrow
                          : l10n.commonTomorrow.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: ArabicTextUtils.safeLetterSpacing(
                          context,
                          1.5,
                        ),
                        color: context.sukoonColors.success.withAlpha(180),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          l10n.prayerName('Fajr'),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: context.sukoonColors.textPrimary,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              -0.4,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          swFmt12h(fajr, locale: localeTag, use24h: use24h),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: context.sukoonColors.textSecondary,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (countdown != null) ...[
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      l10n.salahSettingsInWord,
                      style: TextStyle(
                        fontSize: 10,
                        color: context.sukoonColors.textMuted,
                      ),
                    ),
                    Text(
                      countdown,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: context.sukoonColors.success,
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
      return _heroShell(
        icon: Icons.nightlight_round,
        title: l10n.salahSettingsNoUpcomingToday,
        subtitle: l10n.salahSettingsViewTomorrow,
        accent: context.sukoonColors.success,
      );
    }
    final h = _timeUntilNext.inHours;
    final m = _timeUntilNext.inMinutes.remainder(60);
    final s = _timeUntilNext.inSeconds.remainder(60);
    final countdown = h > 0
        ? l10n.commonHoursMinutes(h, m)
        : m > 0
        ? l10n.commonMinutesShort(m)
        : l10n.commonSecondsShort(s);
    final timeStr = swFmt12h(
      state.effectiveTimeFor(_nextPrayerName) ?? '',
      locale: localeTag,
      use24h: use24h,
    );
    final icon = kPrayerIcons[_nextPrayerName] ?? Icons.access_time_rounded;

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        color: context.sukoonColors.accentSoft,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: context.sukoonColors.success.withAlpha(45)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.sukoonColors.success.withAlpha(28),
            ),
            child: Icon(icon, size: 22, color: context.sukoonColors.success),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.salahSettingsNextPrayerUpper,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      1.5,
                    ),
                    color: context.sukoonColors.success.withAlpha(180),
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.prayerName(_nextPrayerName),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: context.sukoonColors.textPrimary,
                          letterSpacing: ArabicTextUtils.safeLetterSpacing(
                            context,
                            -0.4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timeStr,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: context.sukoonColors.textSecondary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                l10n.salahSettingsInWord,
                style: TextStyle(
                  fontSize: 10,
                  color: context.sukoonColors.textMuted,
                ),
              ),
              Text(
                countdown,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: context.sukoonColors.success,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heroShell({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withAlpha(10),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withAlpha(22),
            ),
            child: Icon(icon, size: 22, color: accent.withAlpha(210)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: context.sukoonColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.3,
                    color: context.sukoonColors.textSecondary.withAlpha(160),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  FASTING FOOTER
  // ══════════════════════════════════════════════════════

  // ══════════════════════════════════════════════════════
  //  LOCATION EXPANDED PANEL
  // ══════════════════════════════════════════════════════

  Widget _buildLocationExpanded(PrayerAlarmState state) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withAlpha(8),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_isLocating) ...[
            Row(
              children: [
                SizedBox(
                  width: 11,
                  height: 11,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.3,
                    color: context.sukoonColors.success.withAlpha(130),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.salahSettingsDetectingLocation,
                  style: TextStyle(
                    fontSize: 11,
                    color: context.sukoonColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ] else if (_autoDetectedCity != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: context.sukoonColors.success.withAlpha(15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: context.sukoonColors.success.withAlpha(40),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.my_location_rounded,
                    size: 12,
                    color: context.sukoonColors.success.withAlpha(150),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.salahSettingsAutoDetected(_autoDetectedCity!),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: context.sukoonColors.success.withAlpha(190),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 12,
                    color: context.sukoonColors.success.withAlpha(130),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          CompositedTransformTarget(
            link: _searchLayerLink,
            child: TextField(
              controller: _cityController,
              focusNode: _searchFocusNode,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 13,
              ),
              decoration: InputDecoration(
                hintText: l10n.salahSettingsSearchCityHint,
                hintStyle: TextStyle(
                  color: context.sukoonColors.textMuted.withAlpha(80),
                  fontSize: 13,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 15,
                  color: context.sukoonColors.textMuted.withAlpha(60),
                ),
                suffixIcon: _isLocating || _isSearching
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 1.5),
                        ),
                      )
                    : _cityController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          size: 14,
                          color: context.sukoonColors.textMuted,
                        ),
                        onPressed: () {
                          _cityController.clear();
                          setState(() {
                            _searchResults = [];
                            _autoDetectedCity = null;
                          });
                          _removeSearchOverlay();
                        },
                      )
                    : IconButton(
                        icon: Icon(
                          Icons.my_location_rounded,
                          size: 16,
                          color: context.sukoonColors.textMuted,
                        ),
                        tooltip: l10n.salahSettingsAutoDetectTooltip,
                        onPressed: _detectLocation,
                      ),
                filled: true,
                fillColor: context.sukoonColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: context.sukoonColors.textPrimary.withAlpha(15),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: context.sukoonColors.textPrimary.withAlpha(15),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: context.sukoonColors.success.withAlpha(100),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                isDense: true,
              ),
              onChanged: (v) {
                if (_autoDetectedCity != null && v != _autoDetectedCity) {
                  setState(() => _autoDetectedCity = null);
                }
                _onCitySearch(v);
              },
            ),
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  void _showSearchOverlay() {
    if (_searchOverlay != null || _searchResults.isEmpty) return;
    _searchOverlay = OverlayEntry(
      builder: (context) {
        return Positioned(
          width:
              MediaQuery.of(context).size.width -
              60, // Match panel width minus margins
          child: CompositedTransformFollower(
            link: _searchLayerLink,
            showWhenUnlinked: false,
            offset: const Offset(0, 48),
            child: Material(
              color: Colors.transparent,
              child: Container(
                constraints: const BoxConstraints(maxHeight: 220),
                decoration: BoxDecoration(
                  color: context.sukoonColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: context.sukoonColors.textPrimary.withAlpha(25),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: context.sukoonColors.background.withAlpha(150),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  itemCount: _searchResults.length,
                  itemBuilder: (_, i) {
                    final r = _searchResults[i];
                    return InkWell(
                      onTap: () => _selectSearchResult(r),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Text(
                          r['name'] as String,
                          style: TextStyle(
                            fontSize: 13,
                            color: context.sukoonColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
    Overlay.of(context).insert(_searchOverlay!);
  }

  // ══════════════════════════════════════════════════════
  //  CALC METHOD PANEL
  // ══════════════════════════════════════════════════════

  Widget _buildCalcMethodPanel(PrayerAlarmState state) {
    final l10n = context.l10n;
    final selectedId = state.config.calculationMethod;
    final methods = AladhanApiService.calculationMethods;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withAlpha(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              l10n.salahSettingsCalcMethodUpper,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.0),
                color: context.sukoonColors.textMuted,
              ),
            ),
          ),
          // On-theme scrollable selection list — replaces the stock
          // DropdownButtonFormField (whose Material popup clashed with the
          // card design). Selected method is highlighted in the accent color.
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 244),
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const ClampingScrollPhysics(),
              itemCount: methods.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (_, i) {
                final m = methods[i];
                final id = m['id'] as int;
                final name = l10n.calculationMethodName(
                  id,
                  fallback: m['name'] as String,
                );
                final sel = id == selectedId;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    ref
                        .read(prayerAlarmProvider.notifier)
                        .setCalculationMethod(id);
                    setState(() => _showCalcMethod = false);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 140),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: sel
                          ? context.sukoonColors.success.withAlpha(18)
                          : context.sukoonColors.textPrimary.withAlpha(4),
                      border: Border.all(
                        color: sel
                            ? context.sukoonColors.success.withAlpha(50)
                            : context.sukoonColors.textPrimary.withAlpha(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          sel
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          size: 15,
                          color: sel
                              ? context.sukoonColors.success
                              : context.sukoonColors.textMuted,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: sel
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: sel
                                  ? context.sukoonColors.textPrimary
                                  : context.sukoonColors.textSecondary,
                            ),
                          ),
                        ),
                        if (sel)
                          Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: context.sukoonColors.success,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  ASR SCHOOL PANEL
  // ══════════════════════════════════════════════════════

  Widget _buildAsrSchoolPanel(PrayerAlarmState state) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withAlpha(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.salahSettingsAsrSchoolTitle,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.6),
              color: context.sukoonColors.textMuted,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              AsrOption(
                label: l10n.asrSchoolShafii,
                sublabel: l10n.asrSchoolStandard,
                selected: state.config.asrCalculationSchool == 0,
                onTap: () {
                  ref
                      .read(prayerAlarmProvider.notifier)
                      .setAsrCalculationSchool(0);
                  setState(() => _showAsrSchool = false);
                },
              ),
              const SizedBox(width: 8),
              AsrOption(
                label: l10n.asrSchoolHanafi,
                sublabel: l10n.asrSchoolIndoPak,
                selected: state.config.asrCalculationSchool == 1,
                onTap: () {
                  ref
                      .read(prayerAlarmProvider.notifier)
                      .setAsrCalculationSchool(1);
                  setState(() => _showAsrSchool = false);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  //  HELPERS
  // ══════════════════════════════════════════════════════

  String _calcMethodName(BuildContext context, int id) {
    final l10n = context.l10n;
    for (final m in AladhanApiService.calculationMethods) {
      if (m['id'] == id) {
        final name = l10n.calculationMethodName(
          id,
          fallback: m['name'] as String,
        );
        return name.length > 25 ? '${name.substring(0, 25)}…' : name;
      }
    }
    return l10n.salahSettingsDefaultMethod;
  }

  Future<bool> _openPermissionSetup() async {
    return await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PermissionSetupScreen(
              onAllGranted: () async {
                await ref
                    .read(prayerAlarmProvider.notifier)
                    .rescheduleAllAlarms();
                if (!mounted) return;
                Navigator.of(context).pop(true);
              },
              onSkipped: () => Navigator.of(context).pop(false),
            ),
            fullscreenDialog: true,
          ),
        ) ??
        false;
  }

  Future<bool> _isLocationServiceEnabled() async {
    try {
      return await Permission.location.serviceStatus == ServiceStatus.enabled;
    } catch (_) {
      return true; // assume enabled if can't check
    }
  }

  /// Turns the device GPS on with a single system tap (the Google Play
  /// "Turn on location?" dialog) — no manual trip to Settings. Returns true
  /// once the location service is enabled.
  Future<bool> _ensureLocationOn() async {
    if (await _isLocationServiceEnabled()) return true;
    try {
      return await loc.Location().requestService();
    } catch (_) {
      return false;
    }
  }

  Future<void> _detectLocation() async {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    var locationStatus = await Permission.location.status;
    if (locationStatus.isPermanentlyDenied) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.salahSettingsLocPermPermanent,
            style: TextStyle(color: context.sukoonColors.danger),
          ),
          backgroundColor: context.sukoonColors.surfaceRaised,
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: l10n.salahSettingsOpenSettingsAction,
            textColor: context.sukoonColors.danger,
            onPressed: () => openAppSettings(),
          ),
        ),
      );
      return;
    }
    if (locationStatus.isDenied) {
      locationStatus = await Permission.location.request();
      if (!locationStatus.isGranted) return;
    }
    // Turn the GPS service on with one system tap if it's off.
    if (!await _ensureLocationOn()) return;
    setState(() {
      _isLocating = true;
      _showLocationSearch = true;
      _showCalcMethod = false;
      _showAsrSchool = false;
      _autoDetectedCity = null;
    });
    try {
      final coords = await LocationService.getCurrentLocation();
      final lat = coords['lat']!;
      final lng = coords['lng']!;
      final cityName = await LocationService.getCityName(
        lat,
        lng,
        acceptLanguage: lang,
        fallbackBuilder: l10n.locationLatLngFallback,
      );
      if (!mounted) return;
      _cityController.text = cityName;
      setState(() {
        _searchResults = [];
        _isLocating = false;
        _autoDetectedCity = cityName;
      });
      ref
          .read(prayerAlarmProvider.notifier)
          .updateConfig(
            latitude: lat,
            longitude: lng,
            timezone: await AladhanApiService.deviceTimeZone(),
            locationLabel: cityName,
          );
    } on LocationException catch (e) {
      if (!mounted) return;
      final errL10n = context.l10n;
      setState(() {
        _isLocating = false;
        _autoDetectedCity = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.localizedMessage(errL10n),
            style: TextStyle(color: context.sukoonColors.danger),
          ),
          backgroundColor: context.sukoonColors.surfaceRaised,
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: errL10n.settingsTitle,
            textColor: context.sukoonColors.danger,
            onPressed: () => openAppSettings(),
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLocating = false;
        _autoDetectedCity = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.salahSettingsCouldNotDetectLoc),
          backgroundColor: context.sukoonColors.border,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _onCitySearch(String query) async {
    final lang = Localizations.localeOf(context).languageCode;
    final request = ++_cityQuery;
    if (query.trim().length < 2) {
      _removeSearchOverlay();
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
      return;
    }
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    if (request != _cityQuery) return;
    setState(() => _isSearching = true);
    try {
      final results = await LocationService.searchCity(
        query,
        acceptLanguage: lang,
      );
      if (!mounted || request != _cityQuery) return;
      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
      if (results.isNotEmpty && _searchFocusNode.hasFocus) {
        if (_searchOverlay == null) {
          _showSearchOverlay();
        } else {
          _searchOverlay!.markNeedsBuild();
        }
      } else {
        _removeSearchOverlay();
      }
    } catch (_) {
      if (!mounted || request != _cityQuery) return;
      setState(() => _isSearching = false);
      _removeSearchOverlay();
    }
  }

  void _selectSearchResult(Map<String, dynamic> result) async {
    _cityQuery++;
    final lat = result['lat'] as double;
    final lng = result['lng'] as double;
    final name = result['name'] as String;
    _cityController.text = name;
    setState(() => _searchResults = []);
    _removeSearchOverlay();
    FocusScope.of(context).unfocus();
    ref
        .read(prayerAlarmProvider.notifier)
        .updateConfig(
          latitude: lat,
          longitude: lng,
          timezone: await AladhanApiService.deviceTimeZone(),
          locationLabel: name,
        );
  }

  Future<void> _setFastingMode(String label, String mode) async {
    final l10n = context.l10n;
    final use24h = ref.read(timeFormatProvider) == TimeFormat.hour24;
    final isSuhoor = label == 'Suhoor';
    final displayLabel = isSuhoor ? l10n.fastingSuhoor : l10n.fastingIftar;
    try {
      final alarmId = isSuhoor ? 1010 : 1011;
      String message;
      if (mode == 'off') {
        await PrayerAlarmService.cancelFastingAlarm(label, alarmId);
        message = l10n.salahSettingsAlarmTurnedOff(displayLabel);
      } else {
        final times = ref.read(fastingProvider).times;
        final time = (isSuhoor ? times?.sahur : times?.iftar)?.trim() ?? '';
        if (time.isEmpty) {
          throw StateError(l10n.salahSettingsTimeUnavailableErr(displayLabel));
        }
        final parsed = DateFormat(
          time.contains(' ') ? 'h:mm a' : 'H:mm',
          'en_US',
        ).parseStrict(time);
        final now = DateTime.now();
        var target = DateTime(
          now.year,
          now.month,
          now.day,
          parsed.hour,
          parsed.minute,
        );
        if (!target.isAfter(now)) {
          target = DateTime(
            now.year,
            now.month,
            now.day + 1,
            parsed.hour,
            parsed.minute,
          );
        }
        final formattedTime = localeTime(context, target, use24Hour: use24h);
        await PrayerAlarmService.scheduleFastingAlarm(
          label: label,
          alarmTime: target,
          alarmId: alarmId,
          notifType: mode,
        );
        message = l10n.salahSettingsAlarmSetFor(displayLabel, formattedTime);
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(isSuhoor ? _kSuhoorModeKey : _kIftarModeKey, mode);
      if (mounted) {
        setState(() {
          if (isSuhoor) {
            _suhoorMode = mode;
          } else {
            _iftarMode = mode;
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: context.sukoonColors.surface,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.l10n.salahSettingsCouldNotSetAlarm('$e'),
              style: TextStyle(color: context.sukoonColors.danger),
            ),
            backgroundColor: context.sukoonColors.surfaceRaised,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
  // ══════════════════════════════════════════════════════
  //  HOME WIDGET TOGGLE
  // ══════════════════════════════════════════════════════

  Widget _buildWidgetToggle() {
    final displaySettings = ref.watch(displaySettingsProvider);
    final isEnabled = displaySettings.showPrayerWidget;

    return Container(
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withAlpha(10),
        ),
      ),
      child: Column(
        children: [
          // Main toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: context.sukoonColors.success.withAlpha(20),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.widgets_rounded,
                    size: 18,
                    color: context.sukoonColors.success.withAlpha(200),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.salahSettingsHomeWidget,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.sukoonColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.salahSettingsHomeWidgetSub,
                        style: TextStyle(
                          fontSize: 11,
                          color: context.sukoonColors.textMuted.withAlpha(150),
                        ),
                      ),
                    ],
                  ),
                ),
                CupertinoSwitch(
                  value: isEnabled,
                  activeTrackColor: context.sukoonColors.success,
                  inactiveTrackColor: context.sukoonColors.textPrimary
                      .withAlpha(20),
                  onChanged: (val) {
                    ref
                        .read(displaySettingsProvider.notifier)
                        .setShowPrayerWidget(val);
                  },
                ),
              ],
            ),
          ),

          // Expanded options
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity, height: 0),
            secondChild: Column(
              children: [
                Divider(
                  height: 1,
                  color: context.sukoonColors.textPrimary.withAlpha(10),
                ),
                // Style Selector
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 44),
                      Expanded(
                        child: Text(
                          context.l10n.salahSettingsWidgetStyle,
                          style: TextStyle(
                            fontSize: 13,
                            color: context.sukoonColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsetsDirectional.only(
                          start: 10,
                          end: 4,
                        ),
                        decoration: BoxDecoration(
                          color: context.sukoonColors.textPrimary.withAlpha(10),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: displaySettings.homePrayerWidgetType,
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: context.sukoonColors.textSecondary,
                              size: 16,
                            ),
                            isDense: true,
                            dropdownColor: context.sukoonColors.surface,
                            style: TextStyle(
                              fontSize: 12,
                              color: context.sukoonColors.textPrimary,
                            ),
                            items: [
                              DropdownMenuItem(
                                value: 'prayer_time',
                                child: Text(
                                  context.l10n.salahSettingsWidgetStandard,
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'salah_wake',
                                child: Text(context.l10n.salahWakeTitle),
                              ),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                ref
                                    .read(displaySettingsProvider.notifier)
                                    .setHomePrayerWidgetType(val);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            crossFadeState: isEnabled
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
            sizeCurve: Curves.easeOutCubic,
          ),
        ],
      ),
    );
  }
}
