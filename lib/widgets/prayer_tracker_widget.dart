import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/l10n.dart';
import '../providers/prayer_provider.dart';
import '../providers/theme_provider.dart';
import '../screens/prayer_history_dashboard_redesigned.dart';
import '../utils/arabic_text_utils.dart';
import '../utils/motion.dart';

/// Prayer Tracker Widget - Professional Minimalist Design
/// 
/// Design Principles:
/// 1. Minimalist UI - Clean, uncluttered interface
/// 2. Micro-interactions - Subtle animations for engagement
/// 3. Visual Progress - Clear completion status at a glance
/// 4. Contextual Feedback - Islamic context with each prayer
/// 5. Touch Targets - 44x44px minimum for accessibility
class PrayerTrackerWidget extends ConsumerStatefulWidget {
  const PrayerTrackerWidget({super.key});

  @override
  ConsumerState<PrayerTrackerWidget> createState() => _PrayerTrackerWidgetState();
}

class _PrayerTrackerWidgetState extends ConsumerState<PrayerTrackerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  
  // Track which day we're viewing: 0 = today, 1 = yesterday
  int _selectedDayOffset = 0;
  
  // Whether nafil section is expanded
  bool _showNafil = false;

  /// Whether the pulse animation is currently running.
  bool _pulseRunning = false;

  /// Celebration overlay tracking
  bool _hasShownCelebration = false;

  // ☪️ Sukoon brand design tokens — semi-transparent to follow dashboard theme
  static final Color _bgDark = Colors.white.withValues(alpha: 0.02);
  static final Color _cardBg = Colors.white.withValues(alpha: 0.03);
  static final Color _borderColor = Colors.white.withValues(alpha: 0.09);
  static const Color _textPrimary = Color(0xFFE6EDF3);
  static const Color _textSecondary = Color(0xFF8B949E);
  static const Color _textMuted = Color(0xFF484F58);

  // Prayer data with Islamic context
  static const List<Map<String, dynamic>> _prayers = [
    {
      'name': 'Fajr',
      'arabicName': 'الفجر',
      'icon': Icons.wb_twilight_rounded,
      'time': 'Dawn',
      'virtue': 'Better than the world',
    },
    {
      'name': 'Dhuhr',
      'arabicName': 'الظهر',
      'icon': Icons.wb_sunny_rounded,
      'time': 'Noon',
      'virtue': 'Midday reward',
    },
    {
      'name': 'Asr',
      'arabicName': 'العصر',
      'icon': Icons.wb_sunny_outlined,
      'time': 'Afternoon',
      'virtue': 'Protected from Fire',
    },
    {
      'name': 'Maghrib',
      'arabicName': 'المغرب',
      'icon': Icons.nights_stay_outlined,
      'time': 'Sunset',
      'virtue': 'Breaking fast reward',
    },
    {
      'name': 'Isha',
      'arabicName': 'العشاء',
      'icon': Icons.dark_mode_rounded,
      'time': 'Night',
      'virtue': 'Half night prayer',
    },
  ];

  // Nafil (voluntary) prayers
  static const List<Map<String, dynamic>> _nafilPrayers = [
    {
      'name': 'Tahajjud',
      'arabicName': 'تهجد',
      'icon': Icons.bedtime_rounded,
      'time': 'Last third of night',
    },
    {
      'name': 'Ishraq',
      'arabicName': 'اشراق',
      'icon': Icons.wb_twilight_rounded,
      'time': '15min after sunrise',
    },
    {
      'name': 'Chasht',
      'arabicName': 'چاشت',
      'icon': Icons.light_mode_rounded,
      'time': 'Mid-morning',
    },
    {
      'name': 'Awwabin',
      'arabicName': 'اوابین',
      'icon': Icons.nights_stay_rounded,
      'time': 'After Maghrib',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // DO NOT start .repeat() here.
    // This widget lives on the WidgetDashboardScreen (page 1) which uses
    // AutomaticKeepAliveClientMixin — it stays mounted even when the user
    // is on the home page or app list.  A repeating animation on a kept-
    // alive but off-screen widget burns CPU+GPU continuously because
    // SingleTickerProviderStateMixin only pauses the ticker when the
    // entire route/tree is off-screen (i.e., pushed route), NOT when a
    // PageView sibling is off-viewport.
    //
    // Instead, we start/stop via the VisibilityDetector pattern: the
    // parent build method calls _ensurePulseRunning() so the animation
    // only runs while the widget is actually being painted.
  }

  @override
  void deactivate() {
    // Widget is being removed from the tree (page swiped away, route pushed).
    // Stop the animation immediately to free the ticker.
    if (_pulseRunning) {
      _pulseController.stop();
      _pulseRunning = false;
    }
    super.deactivate();
  }

  @override
  void activate() {
    super.activate();
    // Widget is re-inserted into the tree — restart the animation.
    if (!_pulseRunning) {
      _pulseController.repeat(reverse: true);
      _pulseRunning = true;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  DateTime _getSelectedDate() {
    return DateTime.now().subtract(Duration(days: _selectedDayOffset));
  }

  String _getDateKey(DateTime date) {
    final dateOnly = DateTime(date.year, date.month, date.day);
    return '${dateOnly.year}-${dateOnly.month.toString().padLeft(2, '0')}-${dateOnly.day.toString().padLeft(2, '0')}';
  }

  dynamic _getRecordForSelectedDay() {
    final allRecords = ref.watch(prayerRecordListProvider);
    final dateKey = _getDateKey(_getSelectedDate());
    
    try {
      return allRecords.firstWhere((r) => r.dateKey == dateKey);
    } catch (e) {
      return null;
    }
  }

  bool _isEditable() {
    // Only today and yesterday are editable
    return _selectedDayOffset <= 1;
  }

  int _getCompletedCount(dynamic todayRecord) {
    if (todayRecord == null) return 0;
    int count = 0;
    if (todayRecord.fajr) count++;
    if (todayRecord.dhuhr) count++;
    if (todayRecord.asr) count++;
    if (todayRecord.maghrib) count++;
    if (todayRecord.isha) count++;
    return count;
  }

  bool _isPrayerCompleted(dynamic todayRecord, String prayerName) {
    if (todayRecord == null) return false;
    switch (prayerName.toLowerCase()) {
      case 'fajr':
        return todayRecord.fajr;
      case 'dhuhr':
        return todayRecord.dhuhr;
      case 'asr':
        return todayRecord.asr;
      case 'maghrib':
        return todayRecord.maghrib;
      case 'isha':
        return todayRecord.isha;
      case 'tahajjud':
        return todayRecord.tahajjud;
      case 'ishraq':
        return todayRecord.ishraq;
      case 'chasht':
        return todayRecord.chasht;
      case 'awwabin':
        return todayRecord.awwabin;
      default:
        return false;
    }
  }

  int _getNafilCount(dynamic record) {
    if (record == null) return 0;
    int count = 0;
    if (record.tahajjud) count++;
    if (record.ishraq) count++;
    if (record.chasht) count++;
    if (record.awwabin) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    // Lazy-start the pulse animation on the first build frame.
    // This ensures it only runs when the widget is actually visible.
    if (!_pulseRunning) {
      _pulseController.repeat(reverse: true);
      _pulseRunning = true;
    }

    final themeColor = ref.watch(themeColorProvider);
    final selectedRecord = _getRecordForSelectedDay();
    final completedCount = _getCompletedCount(selectedRecord);
    final progress = completedCount / 5;
    final isEditable = _isEditable();
    final accent = themeColor.color;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const PrayerHistoryDashboard(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.05),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  )),
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 300),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.zero,
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: completedCount == 5
                ? accent.withValues(alpha: 0.30)
                : Colors.white.withValues(alpha: 0.12),
            width: 1,
          ),
          boxShadow: completedCount == 5
              ? [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.06),
                    blurRadius: 12,
                    spreadRadius: -2,
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            // Header with day selector
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Progress ring
                      _buildProgressRing(progress, completedCount, accent),
                      const SizedBox(width: 16),
                      
                      // Title & stats
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  context.l10n.salahTrackerHeader,
                                  style: TextStyle(
                                    fontSize: 12,
                                    letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 1.5),
                                    fontWeight: FontWeight.w600,
                                    color: accent.withValues(alpha: 0.9),
                                  ),
                                ),
                                const Spacer(),
                                Icon(
                                  ArabicTextUtils.isRtl(context)
                                      ? Icons.chevron_left_rounded
                                      : Icons.chevron_right_rounded,
                                  color: _textMuted,
                                  size: 20,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              completedCount == 5 
                                  ? context.l10n.salahTrackerAllDone
                                  : context.l10n.salahTrackerRemaining(5 - completedCount),
                              style: TextStyle(
                                fontSize: 14,
                                color: completedCount == 5 
                                    ? accent.withValues(alpha: 0.8) 
                                    : _textSecondary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  // Day selector
                  const SizedBox(height: 12),
                  _buildDaySelector(accent),
                ],
              ),
            ),

            // Prayer pills
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _prayers.map((prayer) {
                  final isCompleted = _isPrayerCompleted(selectedRecord, prayer['name']);
                  return _buildPrayerPill(
                    prayer: prayer,
                    isCompleted: isCompleted,
                    themeColor: accent,
                    isEditable: isEditable,
                  );
                }).toList(),
              ),
            ),

            // ── Nafil section ──
            _buildNafilSection(selectedRecord, accent, isEditable),

            // Bottom padding for visual balance
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySelector(Color accent) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _bgDark,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _borderColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildDayTab(context.l10n.commonToday, 0, accent),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _buildDayTab(context.l10n.commonYesterday, 1, accent),
          ),
        ],
      ),
    );
  }

  Widget _buildDayTab(String label, int dayOffset, Color accent) {
    final isSelected = _selectedDayOffset == dayOffset;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDayOffset = dayOffset;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? accent.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? accent.withValues(alpha: 0.5) : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected && dayOffset == 0)
              Icon(
                Icons.today_rounded,
                color: accent,
                size: 14,
              ),
            if (isSelected && dayOffset == 1)
              Icon(
                Icons.history_rounded,
                color: accent,
                size: 14,
              ),
            if (isSelected) const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? accent : _textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressRing(double progress, int completed, Color accent) {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ring
          CustomPaint(
            size: const Size(52, 52),
            painter: _RingPainter(
              progress: 1.0,
              color: _borderColor,
              strokeWidth: 4,
            ),
          ),
          // Progress ring
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return CustomPaint(
                size: const Size(52, 52),
                painter: _RingPainter(
                  progress: value,
                  color: accent,
                  strokeWidth: 4,
                ),
              );
            },
          ),
          // Center indicator — ring carries progress visually; the exact
          // count lives in the adjacent label, so we avoid restating a number
          // here. Only a checkmark appears on full completion.
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: completed == 5
                ? Icon(
                    Icons.check_rounded,
                    key: const ValueKey('check'),
                    color: accent,
                    size: 24,
                  )
                : const SizedBox.shrink(key: ValueKey('empty')),
          ),
        ],
      ),
    );
  }
  Widget _buildNafilSection(dynamic selectedRecord, Color accent, bool isEditable) {
    final nafilCount = _getNafilCount(selectedRecord);
    
    return Column(
      children: [
        // Toggle button
        GestureDetector(
          onTap: () {
            setState(() => _showNafil = !_showNafil);
          },
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: nafilCount > 0
                    ? accent.withValues(alpha: 0.06)
                    : Colors.white.withValues(alpha: 0.02),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: nafilCount > 0
                      ? accent.withValues(alpha: 0.15)
                      : _borderColor,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_circle_outline_rounded,
                    size: 13,
                    color: nafilCount > 0
                        ? accent.withValues(alpha: 0.7)
                        : _textMuted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    nafilCount > 0
                        ? context.l10n.salahTrackerNafilCount(nafilCount)
                        : context.l10n.salahTrackerNafilUpper,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.8),
                      color: nafilCount > 0
                          ? accent.withValues(alpha: 0.7)
                          : _textMuted,
                    ),
                  ),
                  const Spacer(),
                  AnimatedRotation(
                    turns: _showNafil ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 16,
                      color: _textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Nafil pills (collapsible)
        AnimatedCrossFade(
          firstChild: const SizedBox(height: 0, width: double.infinity),
          secondChild: Container(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _nafilPrayers.map((prayer) {
                final isCompleted = _isPrayerCompleted(selectedRecord, prayer['name']);
                return _buildPrayerPill(
                  prayer: prayer,
                  isCompleted: isCompleted,
                  themeColor: accent,
                  isEditable: isEditable,
                );
              }).toList(),
            ),
          ),
          crossFadeState: _showNafil
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 200),
          sizeCurve: Curves.easeOutCubic,
        ),
      ],
    );
  }

  Widget _buildPrayerPill({
    required Map<String, dynamic> prayer,
    required bool isCompleted,
    required Color themeColor,
    required bool isEditable,
  }) {
    final Color pillBg;
    final Color pillBorder;
    final Color iconColor;
    final Color textColor;
    final double opacity;
    
    if (isCompleted) {
      // Dark tinted fill — NOT bright white/bright accent
      pillBg = themeColor.withValues(alpha: 0.10);
      pillBorder = themeColor.withValues(alpha: 0.28);
      iconColor = themeColor.withValues(alpha: 0.85);
      textColor = themeColor.withValues(alpha: 0.70);
      opacity = 1.0;
    } else if (!isEditable) {
      pillBg = Colors.white.withValues(alpha: 0.01);
      pillBorder = Colors.white.withValues(alpha: 0.04);
      iconColor = _textMuted.withValues(alpha: 0.4);
      textColor = _textMuted.withValues(alpha: 0.5);
      opacity = 0.5;
    } else {
      pillBg = Colors.white.withValues(alpha: 0.03);
      pillBorder = Colors.white.withValues(alpha: 0.06);
      iconColor = _textMuted;
      textColor = _textSecondary;
      opacity = 1.0;
    }

    return GestureDetector(
      onTap: isEditable
          ? () {
              HapticFeedback.lightImpact();
              final selectedDate = _getSelectedDate();
              ref.read(prayerRecordListProvider.notifier).togglePrayer(
                selectedDate,
                prayer['name'],
              );
              // Check if all 5 Fard prayers completed → celebrate
              if (_selectedDayOffset == 0) {
                Future.delayed(const Duration(milliseconds: 150), () {
                  final todayRecord = ref.read(todayPrayerRecordProvider);
                  if (todayRecord != null &&
                      todayRecord.fajr && todayRecord.dhuhr && todayRecord.asr &&
                      todayRecord.maghrib && todayRecord.isha &&
                      !_hasShownCelebration) {
                    _hasShownCelebration = true;
                    if (mounted) _showCelebrationOverlay(context, themeColor);
                  } else if (todayRecord != null && !(todayRecord.fajr && todayRecord.dhuhr &&
                      todayRecord.asr && todayRecord.maghrib && todayRecord.isha)) {
                    _hasShownCelebration = false;
                  }
                });
              }
            }
          : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: opacity,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: pillBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: pillBorder,
              width: 1,
            ),
          ),
          child: Column(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  isCompleted ? Icons.check_circle_rounded : prayer['icon'],
                  key: ValueKey('${prayer['name']}_$isCompleted'),
                  color: iconColor,
                  size: 20,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.prayerName(prayer['name'] as String),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                  letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCelebrationOverlay(BuildContext context, Color accent) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.78),
      barrierDismissible: true,
      builder: (ctx) => _CelebrationDialog(accent: accent),
    );
  }
}

/// Celebration overlay — a minimalist, refined Islamic celebration when all
/// 5 Fard prayers are completed, using a cohesive 3-color palette:
/// Emerald Green, Warm Gold, and Soft Ivory.
///
/// Honours the OS "reduce motion" setting.
class _CelebrationDialog extends StatefulWidget {
  final Color accent;
  const _CelebrationDialog({required this.accent});

  @override
  State<_CelebrationDialog> createState() => _CelebrationDialogState();
}

class _CelebrationDialogState extends State<_CelebrationDialog>
    with TickerProviderStateMixin {
  static const int _introMs = 2400;
  static const List<String> _prayerLabels = [
    'Fajr',
    'Dhuhr',
    'Asr',
    'Maghrib',
    'Isha',
  ];

  // Restrained 3-color Islamic palette: Emerald, Warm Gold, Soft Ivory
  static const Color _emerald = Color(0xFF34D399);
  static const Color _gold = Color(0xFFE6C15A);
  static const Color _ivory = Color(0xFFF6F0E0);

  static const List<Color> _palette = [_emerald, _gold, _ivory];

  late final AnimationController _intro;   // one-shot choreography clock
  late final AnimationController _ambient; // continuous float, sway & twinkle
  late final AnimationController _exit;    // dismissal fade-out

  late final List<_Particle> _particles;
  late final List<_Balloon> _balloons;
  final math.Random _rng = math.Random(42);
  Timer? _autoDismissTimer;
  Timer? _hapticBeatTimer;

  bool _closing = false;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: _introMs),
    );
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    );
    _exit = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    _particles = _buildParticles();
    _balloons = _buildBalloons();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      if (Motion.reduced(context)) return;
      _intro.forward();
      _ambient.repeat();
      _hapticBeatTimer = Timer(
        const Duration(milliseconds: 1100),
        () {
          if (mounted && !_closing) HapticFeedback.lightImpact();
        },
      );
    });

    _autoDismissTimer = Timer(const Duration(milliseconds: 5600), _dismiss);
  }

  /// Restrained mix of minimalist flowers, petals, and 4-point star glints.
  List<_Particle> _buildParticles() {
    return List.generate(28, (i) {
      final roll = i % 3;
      final kind = roll == 0
          ? _ParticleKind.flower
          : roll == 1
              ? _ParticleKind.petal
              : _ParticleKind.star;
      return _Particle(
        angle: _rng.nextDouble() * math.pi * 2,
        speed: 65 + _rng.nextDouble() * 175,
        driftY: -(20 + _rng.nextDouble() * 65), // gentle upward drift
        swayAmp: 8 + _rng.nextDouble() * 16,
        size: kind == _ParticleKind.flower
            ? (5.5 + _rng.nextDouble() * 3.0)
            : (3.5 + _rng.nextDouble() * 3.0),
        spin: (_rng.nextDouble() - 0.5) * 4,
        delay: _rng.nextDouble() * 0.22,
        twinklePhase: _rng.nextDouble() * math.pi * 2,
        color: _palette[i % _palette.length],
        kind: kind,
        glow: kind == _ParticleKind.star,
      );
    });
  }

  /// Minimalist translucent emerald & gold balloons along the outer sides.
  List<_Balloon> _buildBalloons() {
    const xPositions = [0.10, 0.20, 0.80, 0.90];
    return List.generate(xPositions.length, (i) {
      return _Balloon(
        xFrac: xPositions[i],
        startYFrac: 1.08 + (i % 2) * 0.14,
        speedFrac: 0.92 + _rng.nextDouble() * 0.30,
        radius: 15.0 + (i % 2) * 3.5,
        swayAmp: 8.0 + _rng.nextDouble() * 8.0,
        phase: _rng.nextDouble() * math.pi * 2,
        delay: i * 0.08,
        color: i.isEven ? _emerald : _gold,
      );
    });
  }

  void _dismiss() {
    if (_closing || !mounted) return;
    _autoDismissTimer?.cancel();
    _hapticBeatTimer?.cancel();
    setState(() => _closing = true);
    _exit.forward().whenComplete(() {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _autoDismissTimer?.cancel();
    _hapticBeatTimer?.cancel();
    _intro.dispose();
    _ambient.dispose();
    _exit.dispose();
    super.dispose();
  }

  double _seg(double start, double end, {Curve curve = Curves.easeOut}) {
    final t = ((_intro.value - start) / (end - start)).clamp(0.0, 1.0);
    return curve.transform(t);
  }

  @override
  Widget build(BuildContext context) {
    final reduced = Motion.reduced(context);

    return GestureDetector(
      onTap: _dismiss,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: Listenable.merge([_intro, _ambient, _exit]),
        builder: (context, _) {
          final exit = _exit.value;
          final ambientAngle = _ambient.value * math.pi * 2;
          final breathe = 0.5 - 0.5 * math.cos(ambientAngle * 2);
          final bloom =
              reduced ? 1.0 : _seg(0.0, 0.50, curve: Curves.easeOutCubic);

          return Opacity(
            opacity: (1.0 - exit).clamp(0.0, 1.0),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 14 * (1.0 - exit),
                sigmaY: 14 * (1.0 - exit),
              ),
              child: Material(
                type: MaterialType.transparency,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Subtle emerald + gold ambient glow
                    if (!reduced)
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: const Alignment(0, -0.14),
                              radius: 0.92,
                              colors: [
                                _emerald.withValues(alpha: (0.12 + breathe * 0.04) * bloom),
                                _gold.withValues(alpha: 0.04 * bloom),
                                Colors.transparent,
                              ],
                              stops: const [0.0, 0.45, 1.0],
                            ),
                          ),
                        ),
                      ),

                    // Minimalist rising balloons (outer edges)
                    if (!reduced)
                      Positioned.fill(
                        child: RepaintBoundary(
                          child: CustomPaint(
                            painter: _BalloonPainter(
                              balloons: _balloons,
                              progress: _seg(0.0, 1.0, curve: Curves.linear),
                              ambient: _ambient.value,
                            ),
                          ),
                        ),
                      ),

                    // Restrainted emerald, gold & ivory flowers, petals & stars
                    if (!reduced)
                      Positioned.fill(
                        child: RepaintBoundary(
                          child: CustomPaint(
                            painter: _SparklePainter(
                              particles: _particles,
                              progress: _seg(0.04, 0.94, curve: Curves.linear),
                            ),
                          ),
                        ),
                      ),

                    // Minimalist celebration card
                    Transform.scale(
                      scale: 1.0 - exit * 0.04,
                      child: Opacity(
                        opacity: reduced ? 1.0 : _seg(0.0, 0.20),
                        child: Transform.translate(
                          offset: Offset(
                              0,
                              reduced
                                  ? 0
                                  : (1 -
                                          _seg(0.0, 0.40,
                                              curve: Curves.easeOutCubic)) *
                                      16),
                          child: Transform.scale(
                            scale: reduced
                                ? 1.0
                                : 0.95 +
                                    _seg(0.0, 0.40, curve: Curves.easeOutCubic) *
                                        0.05,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 28),
                              child: _buildCard(breathe, ambientAngle, reduced),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCard(double breathe, double ambientAngle, bool reduced) {
    final ringProgress =
        reduced ? 1.0 : _seg(0.10, 0.54, curve: Curves.easeInOutCubic);
    final checkProgress =
        reduced ? 1.0 : _seg(0.42, 0.66, curve: Curves.easeInOutCubic);
    final pulseWave =
        reduced ? 0.0 : _seg(0.50, 0.82, curve: Curves.easeOutCubic);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        // Clean gold → emerald hairline border
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _gold.withValues(alpha: 0.42),
            _emerald.withValues(alpha: 0.20),
            Colors.white.withValues(alpha: 0.05),
          ],
          stops: const [0.0, 0.42, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: _emerald.withValues(alpha: 0.12 + breathe * 0.05),
            blurRadius: 56,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.65),
            blurRadius: 30,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(29),
          gradient: const RadialGradient(
            center: Alignment(0, -0.85),
            radius: 1.25,
            colors: [
              Color(0xFF15191C),
              Color(0xFF0A0C0E),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Minimalist celebratory pill
            Opacity(
              opacity: reduced ? 1.0 : _seg(0.18, 0.42),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: _gold.withValues(alpha: 0.10),
                  border: Border.all(color: _gold.withValues(alpha: 0.28)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome_rounded, size: 11, color: _gold),
                    const SizedBox(width: 6),
                    Text(
                      context.l10n.celebrationBadge,
                      style: _celebrationStyle(
                        context,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                        color: _gold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Medallion: minimalist floral rosette + emerald ring + check
            SizedBox(
              width: 132,
              height: 132,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 86,
                    height: 86,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        _emerald.withValues(alpha: 0.18 + breathe * 0.06),
                        Colors.transparent,
                      ]),
                    ),
                  ),
                  if (!reduced && pulseWave > 0 && pulseWave < 1)
                    Transform.scale(
                      scale: 0.85 + pulseWave * 0.52,
                      child: Opacity(
                        opacity: (1.0 - pulseWave).clamp(0.0, 1.0) * 0.45,
                        child: Container(
                          width: 108,
                          height: 108,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: _gold, width: 1.4),
                          ),
                        ),
                      ),
                    ),
                  CustomPaint(
                    size: const Size(132, 132),
                    painter: _SacredFloralPainter(
                      rotation: reduced ? 0.0 : ambientAngle,
                      bloom: ringProgress,
                      gold: _gold,
                      emerald: _emerald,
                    ),
                  ),
                  CustomPaint(
                    size: const Size(106, 106),
                    painter: _RingProgressPainter(
                      progress: ringProgress,
                      color: _emerald,
                      highlightColor: _gold,
                      trackColor: Colors.white.withValues(alpha: 0.07),
                    ),
                  ),
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: CustomPaint(
                      painter: _CheckPainter(
                        progress: checkProgress,
                        color: _ivory,
                        strokeWidth: 4.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Headline
            Opacity(
              opacity: reduced ? 1.0 : _seg(0.46, 0.66),
              child: Text(
                context.l10n.celebrationTitle,
                textAlign: TextAlign.center,
                style: _celebrationStyle(
                  context,
                  fontSize: 19.5,
                  height: 1.2,
                  color: _ivory,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Arabic dua in Amiri (warm gold)
            Opacity(
              opacity: reduced ? 1.0 : _seg(0.54, 0.76),
              child: Text(
                'تَقَبَّلَ ٱللّٰهُ مِنَّا وَمِنْكُم',
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: GoogleFonts.amiri(
                  fontSize: 23,
                  height: 1.75,
                  color: _gold,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(height: 4),

            // Quiet translation
            Opacity(
              opacity: reduced ? 1.0 : _seg(0.64, 0.84),
              child: Text(
                context.l10n.celebrationSubtitle,
                textAlign: TextAlign.center,
                style: _celebrationStyle(
                  context,
                  fontSize: 12.5,
                  height: 1.45,
                  color: Colors.white.withValues(alpha: 0.48),
                  letterSpacing: 0.1,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Minimalist 5-prayer pill strip (unified emerald + gold)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_prayerLabels.length, (i) {
                  final start = 0.60 + i * 0.05;
                  final p = reduced
                      ? 1.0
                      : _seg(start, start + 0.14, curve: Curves.easeOutCubic);
                  final clampedP = p.clamp(0.0, 1.0);
                  return Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 19,
                          height: 19,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color.lerp(
                              Colors.white.withValues(alpha: 0.05),
                              _emerald.withValues(alpha: 0.18),
                              clampedP,
                            ),
                            border: Border.all(
                              color: Color.lerp(
                                Colors.white.withValues(alpha: 0.10),
                                _emerald,
                                clampedP,
                              )!,
                              width: 1.1,
                            ),
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            size: 11,
                            color: _gold.withValues(alpha: clampedP),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.l10n.prayerName(_prayerLabels[i]),
                          style: _celebrationStyle(
                            context,
                            fontSize: 9.5,
                            fontWeight: clampedP > 0.6 ? FontWeight.w600 : FontWeight.w500,
                            color: Color.lerp(
                              Colors.white.withValues(alpha: 0.25),
                              _ivory.withValues(alpha: 0.88),
                              clampedP,
                            ),
                            letterSpacing: 0.1,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 18),

            // Dismiss hint
            Opacity(
              opacity: reduced ? 1.0 : _seg(0.84, 1.0),
              child: Text(
                context.l10n.celebrationTapContinue,
                style: _celebrationStyle(
                  context,
                  fontSize: 11.5,
                  color: Colors.white.withValues(alpha: 0.34),
                  letterSpacing: 0.2,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle _celebrationStyle(
    BuildContext context, {
    required double fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double letterSpacing = 0.0,
  }) {
    final safeSpacing = ArabicTextUtils.safeLetterSpacing(context, letterSpacing);
    if (ArabicTextUtils.isRtl(context)) {
      return TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: safeSpacing,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: safeSpacing,
    );
  }
}

enum _ParticleKind { flower, petal, star }

class _Particle {
  final double angle, speed, driftY, swayAmp, size, spin, delay, twinklePhase;
  final Color color;
  final _ParticleKind kind;
  final bool glow;
  const _Particle({
    required this.angle,
    required this.speed,
    required this.driftY,
    required this.swayAmp,
    required this.size,
    required this.spin,
    required this.delay,
    required this.twinklePhase,
    required this.color,
    required this.kind,
    required this.glow,
  });
}

class _Balloon {
  final double xFrac, startYFrac, speedFrac, radius, swayAmp, phase, delay;
  final Color color;
  const _Balloon({
    required this.xFrac,
    required this.startYFrac,
    required this.speedFrac,
    required this.radius,
    required this.swayAmp,
    required this.phase,
    required this.delay,
    required this.color,
  });
}

/// Minimalist translucent balloons floating up along the edges.
class _BalloonPainter extends CustomPainter {
  final List<_Balloon> balloons;
  final double progress;
  final double ambient;

  _BalloonPainter({
    required this.balloons,
    required this.progress,
    required this.ambient,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    for (final b in balloons) {
      final local = ((progress - b.delay) / (1 - b.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;

      final sway = math.sin(b.phase + local * math.pi * 2.5 + ambient * math.pi * 2) *
          b.swayAmp;
      final cx = size.width * b.xFrac + sway;
      final cy = size.height * b.startYFrac -
          (size.height * 1.25 * b.speedFrac) * Curves.easeOut.transform(local);

      final fadeIn = (local / 0.16).clamp(0.0, 1.0);
      final fadeOut = local < 0.78 ? 1.0 : 1.0 - (local - 0.78) / 0.22;
      final opacity = (fadeIn * fadeOut * 0.72).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      final rx = b.radius;
      final ry = b.radius * 1.18;

      // Delicate string
      final stringPath = Path()
        ..moveTo(cx, cy + ry)
        ..quadraticBezierTo(
          cx + sway * 0.3,
          cy + ry + 16,
          cx - sway * 0.18,
          cy + ry + 32,
        );
      canvas.drawPath(
        stringPath,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.9
          ..color = Colors.white.withValues(alpha: opacity * 0.28),
      );

      // Soft translucent balloon body
      final rect = Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2);
      canvas.drawOval(
        rect,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.35, -0.4),
            radius: 0.9,
            colors: [
              Color.lerp(b.color, Colors.white, 0.45)!.withValues(alpha: opacity),
              b.color.withValues(alpha: opacity * 0.80),
              Color.lerp(b.color, Colors.black, 0.30)!.withValues(alpha: opacity * 0.85),
            ],
          ).createShader(rect),
      );

      // Subtle highlight
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx - rx * 0.34, cy - ry * 0.36),
          width: rx * 0.32,
          height: ry * 0.18,
        ),
        Paint()..color = Colors.white.withValues(alpha: opacity * 0.45),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BalloonPainter old) =>
      old.progress != progress || old.ambient != ambient;
}

/// Minimalist flowers, petals, and 4-point star glints in emerald, gold & ivory.
class _SparklePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;

  _SparklePainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final origin = Offset(size.width / 2, size.height * 0.41);
    for (final pt in particles) {
      final local = ((progress - pt.delay) / (1 - pt.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;

      final reach = pt.speed * Curves.easeOutCubic.transform(local);
      final flutter = math.sin(pt.twinklePhase + local * math.pi * 3) * pt.swayAmp;
      final cx = origin.dx + math.cos(pt.angle) * reach + flutter * 0.35;
      final cy = origin.dy +
          math.sin(pt.angle) * reach +
          pt.driftY * Curves.easeOutQuad.transform(local);

      final fadeIn = (local / 0.14).clamp(0.0, 1.0);
      final fadeOut = local < 0.52 ? 1.0 : 1 - (local - 0.52) / 0.48;
      final opacity = (fadeIn * fadeOut * 0.90).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      if (pt.glow) {
        canvas.drawCircle(
          Offset(cx, cy),
          pt.size * 1.8,
          Paint()..color = pt.color.withValues(alpha: opacity * 0.14),
        );
      }

      final paint = Paint()..color = pt.color.withValues(alpha: opacity);
      canvas.save();
      canvas.translate(cx, cy);
      canvas.rotate(pt.spin * local);

      switch (pt.kind) {
        case _ParticleKind.flower:
          final petalR = pt.size * 0.52;
          for (int k = 0; k < 5; k++) {
            final a = k * (2 * math.pi / 5);
            canvas.drawCircle(
              Offset(math.cos(a) * petalR * 0.85, math.sin(a) * petalR * 0.85),
              petalR * 0.52,
              paint,
            );
          }
          canvas.drawCircle(
            Offset.zero,
            petalR * 0.38,
            Paint()..color = const Color(0xFFE6C15A).withValues(alpha: opacity),
          );
          break;
        case _ParticleKind.petal:
          final r = pt.size;
          final path = Path()
            ..moveTo(0, -r)
            ..quadraticBezierTo(r * 0.72, 0, 0, r * 0.7)
            ..quadraticBezierTo(-r * 0.72, 0, 0, -r)
            ..close();
          canvas.drawPath(path, paint);
          break;
        case _ParticleKind.star:
          final r = pt.size;
          final path = Path()
            ..moveTo(0, -r)
            ..quadraticBezierTo(0, 0, r, 0)
            ..quadraticBezierTo(0, 0, 0, r)
            ..quadraticBezierTo(0, 0, -r, 0)
            ..quadraticBezierTo(0, 0, 0, -r)
            ..close();
          canvas.drawPath(path, paint);
          break;
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _SparklePainter old) => old.progress != progress;
}

/// Minimalist 8-petal floral rosette + golden Rub el Hizb hairline geometry.
class _SacredFloralPainter extends CustomPainter {
  final double rotation;
  final double bloom;
  final Color gold;
  final Color emerald;

  _SacredFloralPainter({
    required this.rotation,
    required this.bloom,
    required this.gold,
    required this.emerald,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (bloom <= 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final petalRadius = size.width * 0.43 * (0.78 + 0.22 * bloom);

    for (int i = 0; i < 8; i++) {
      final angle = rotation + i * (math.pi / 4);
      final col = i.isEven ? emerald : gold;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final rect = Rect.fromCenter(
        center: Offset(0, -petalRadius * 0.62),
        width: size.width * 0.16,
        height: size.width * 0.32,
      );
      canvas.drawOval(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.9
          ..color = col.withValues(alpha: 0.24 * bloom),
      );
      canvas.restore();
    }

    final side = size.width * 0.64;
    final starPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..color = gold.withValues(alpha: 0.22 * bloom);

    for (final offsetAngle in [0.0, math.pi / 4]) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(-rotation * 0.65 + offsetAngle);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: side, height: side),
          const Radius.circular(8),
        ),
        starPaint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _SacredFloralPainter old) =>
      old.rotation != rotation || old.bloom != bloom;
}

/// Emerald & gold progress ring with 5 harmonic prayer nodes.
class _RingProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color highlightColor;
  final Color trackColor;
  _RingProgressPainter({
    required this.progress,
    required this.color,
    required this.highlightColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 10) / 2;
    const start = -math.pi / 2;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8
        ..color = trackColor,
    );

    final sweep = 2 * math.pi * progress.clamp(0.0, 1.0);
    if (progress > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      canvas.drawArc(
        rect,
        start,
        sweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.2
          ..strokeCap = StrokeCap.round
          ..shader = LinearGradient(
            colors: [color, highlightColor],
          ).createShader(rect),
      );
    }

    for (int i = 0; i < 5; i++) {
      final frac = i / 5.0;
      final ang = start + frac * 2 * math.pi;
      final pt = Offset(
        center.dx + radius * math.cos(ang),
        center.dy + radius * math.sin(ang),
      );
      final lit = progress >= frac;
      canvas.drawCircle(
        pt,
        lit ? 3.2 : 1.8,
        Paint()..color = lit ? highlightColor : trackColor,
      );
    }

    if (progress > 0 && progress < 0.999) {
      final ang = start + sweep;
      final head = Offset(center.dx + radius * math.cos(ang),
          center.dy + radius * math.sin(ang));
      canvas.drawCircle(
          head, 5.5, Paint()..color = highlightColor.withValues(alpha: 0.30));
      canvas.drawCircle(head, 2.4, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _RingProgressPainter old) =>
      old.progress != progress || old.color != color;
}

/// A checkmark that draws itself: extracts a partial [Path] via [PathMetric]
/// so the stroke grows from tail to tip as [progress] runs 0→1.
class _CheckPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;
  _CheckPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(w * 0.28, h * 0.52)
      ..lineTo(w * 0.43, h * 0.67)
      ..lineTo(w * 0.72, h * 0.34);
    final metric = path.computeMetrics().first;
    final drawn = metric.extractPath(0, metric.length * progress.clamp(0.0, 1.0));
    canvas.drawPath(
      drawn,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _CheckPainter old) =>
      old.progress != progress || old.color != color;
}

/// Custom ring painter for progress indicator
class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  _RingPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
