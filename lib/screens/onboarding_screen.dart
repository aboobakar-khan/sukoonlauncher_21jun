import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../models/productivity_models.dart';
import '../providers/locale_provider.dart';
import '../theme/app_palette.dart';
import '../utils/hive_box_manager.dart';
import 'warmup_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  static const _pageCount = 4;
  static const _languagePage = _pageCount - 1;
  static const _focusDurations = [15, 25, 45, 60];

  int _page = 0;
  int _focusMinutes = 25;
  bool _openingHomeSettings = false;
  bool _finishing = false;
  late final AnimationController _pageController;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    )..forward();
    _fade = CurvedAnimation(parent: _pageController, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.035), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _pageController, curve: Curves.easeOutCubic),
        );
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _pageController.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    super.dispose();
  }

  void _goTo(int page) {
    if (page < 0 || page >= _pageCount || page == _page) return;
    _pageController.reset();
    setState(() => _page = page);
    _pageController.forward();
  }

  Future<void> _selectFocusDuration(int minutes) async {
    setState(() => _focusMinutes = minutes);
    await _persistFocusDuration(minutes);
  }

  Future<void> _persistFocusDuration(int minutes) async {
    final box = await HiveBoxManager.get<PomodoroSettings>('pomodoro_settings');
    if (box.isEmpty) {
      await box.add(PomodoroSettings(focusMinutes: minutes));
      return;
    }
    final current = box.getAt(0)!;
    current.focusMinutes = minutes;
    await box.putAt(0, current);
  }

  Future<void> _setAsHomeApp() async {
    if (_openingHomeSettings) return;
    setState(() => _openingHomeSettings = true);
    try {
      await const MethodChannel(
        'com.sukoon.launcher/launcher',
      ).invokeMethod('openHomeLauncherSettings');
    } catch (error) {
      debugPrint('Home settings error: $error');
    }
    if (!mounted) return;
    setState(() => _openingHomeSettings = false);
    _goTo(_languagePage);
  }

  Future<void> _finish() async {
    if (_finishing) return;
    _finishing = true;
    await _persistFocusDuration(_focusMinutes);
    final settings = await HiveBoxManager.get('settingsBox');
    await settings.put('onboarding_completed', true);
    if (mounted) _navigateToLauncher();
  }

  void _navigateToLauncher() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => const WarmupScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 450),
      ),
    );
  }

  Widget _buildPage(AppLocaleMode localeMode) {
    switch (_page) {
      case 0:
        return _WelcomePage(key: const ValueKey('welcome'));
      case 1:
        return _FocusPage(
          key: const ValueKey('focus'),
          selectedMinutes: _focusMinutes,
          onSelect: _selectFocusDuration,
        );
      case 2:
        return _HomePage(
          key: const ValueKey('home'),
          openingSettings: _openingHomeSettings,
          onSetAsHome: _setAsHomeApp,
        );
      case 3:
        return _LanguagePage(
          key: const ValueKey('language'),
          selectedMode: localeMode,
          onSelect: (mode) =>
              ref.read(localeProvider.notifier).setLocaleMode(mode),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeMode = ref.watch(localeProvider).mode;
    final isFirst = _page == 0;
    final isLast = _page == _languagePage;

    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 16, 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: isFirst
                        ? null
                        : IconButton(
                            tooltip: l10n.commonBack,
                            onPressed: () => _goTo(_page - 1),
                            icon: const Icon(Icons.arrow_back_rounded),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ProgressMarks(current: _page, count: _pageCount),
                  ),
                  if (!isLast) ...[
                    const SizedBox(width: 14),
                    TextButton(
                      onPressed: () => _goTo(_languagePage),
                      child: Text(l10n.commonSkip),
                    ),
                  ] else
                    const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(position: _slide, child: child),
                ),
                child: KeyedSubtree(
                  key: ValueKey(_page),
                  child: FadeTransition(
                    opacity: _fade,
                    child: SlideTransition(
                      position: _slide,
                      child: _buildPage(localeMode),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 20),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton.icon(
                  onPressed: isLast ? _finish : () => _goTo(_page + 1),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                  label: Text(
                    isLast ? l10n.onboardingGetStarted : l10n.onboardingNext,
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

class _ProgressMarks extends StatelessWidget {
  const _ProgressMarks({required this.current, required this.count});

  final int current;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    return Row(
      children: List.generate(count, (index) {
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            height: 3,
            margin: EdgeInsetsDirectional.only(end: index == count - 1 ? 0 : 6),
            decoration: BoxDecoration(
              color: index <= current
                  ? colors.accent
                  : colors.textPrimary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}

class _PageFrame extends StatelessWidget {
  const _PageFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(26, 14, 26, 20),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: math.max(0.0, constraints.maxHeight - 34),
            maxWidth: 520,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomePage extends StatelessWidget {
  const _WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.sukoonColors;
    return _PageFrame(
      children: [
        Center(
          child: CustomPaint(
            size: const Size.square(174),
            painter: _ClockFacePainter(
              line: colors.textPrimary,
              accent: colors.accent,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Sukoon',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.accent,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 30),
        Text(
          l10n.onboardingIntroTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 29,
            height: 1.18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingIntroBody,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 15,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 18,
          runSpacing: 10,
          children: [
            _TrustItem(
              icon: Icons.shield_outlined,
              label: l10n.onboardingTrustPrivate,
            ),
            _TrustItem(
              icon: Icons.money_off_outlined,
              label: l10n.onboardingTrustFree,
            ),
            _TrustItem(
              icon: Icons.campaign_outlined,
              label: l10n.onboardingTrustAdFree,
            ),
          ],
        ),
      ],
    );
  }
}

class _ClockFacePainter extends CustomPainter {
  const _ClockFacePainter({required this.line, required this.accent});

  final Color line;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * 0.46;
    final outline = Paint()
      ..color = line.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7;
    canvas.drawCircle(center, radius, outline);

    final ticks = Paint()
      ..color = line.withValues(alpha: 0.72)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (var index = 0; index < 12; index++) {
      final angle = index * math.pi / 6 - math.pi / 2;
      final major = index % 3 == 0;
      final start = radius * (major ? 0.87 : 0.91);
      final end = radius * 0.98;
      canvas.drawLine(
        center + Offset(math.cos(angle) * start, math.sin(angle) * start),
        center + Offset(math.cos(angle) * end, math.sin(angle) * end),
        ticks..strokeWidth = major ? 1.8 : 1.25,
      );
    }

    final hourAngle = -math.pi / 2 + math.pi / 3;
    final minuteAngle = -math.pi / 2 + math.pi * 0.72;
    canvas.drawLine(
      center,
      center +
          Offset(
            math.cos(hourAngle) * radius * 0.48,
            math.sin(hourAngle) * radius * 0.48,
          ),
      Paint()
        ..color = line
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      center,
      center +
          Offset(
            math.cos(minuteAngle) * radius * 0.72,
            math.sin(minuteAngle) * radius * 0.72,
          ),
      Paint()
        ..color = accent
        ..strokeWidth = 2.3
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(center, 4.2, Paint()..color = line);
  }

  @override
  bool shouldRepaint(_ClockFacePainter oldDelegate) =>
      oldDelegate.line != line || oldDelegate.accent != accent;
}

class _TrustItem extends StatelessWidget {
  const _TrustItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: colors.accent),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(color: colors.textSecondary, fontSize: 13),
        ),
      ],
    );
  }
}

class _FocusPage extends StatelessWidget {
  const _FocusPage({
    super.key,
    required this.selectedMinutes,
    required this.onSelect,
  });

  final int selectedMinutes;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.sukoonColors;
    return _PageFrame(
      children: [
        Icon(Icons.hourglass_bottom_rounded, size: 34, color: colors.accent),
        const SizedBox(height: 24),
        Text(
          l10n.onboardingFocusQuestion,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 27,
            height: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingFocusHint,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final spacing = 10.0;
            final width = (constraints.maxWidth - spacing) / 2;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final minutes in _OnboardingScreenState._focusDurations)
                  _FocusChoice(
                    width: width,
                    minutes: minutes,
                    selected: selectedMinutes == minutes,
                    label: l10n.commonMinutesShort(minutes),
                    onTap: () => onSelect(minutes),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _FocusChoice extends StatelessWidget {
  const _FocusChoice({
    required this.width,
    required this.minutes,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final double width;
  final int minutes;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: width,
          height: 78,
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: selected ? colors.accentSoft : colors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? colors.accent : colors.border,
              width: selected ? 1.6 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: colors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                size: 20,
                color: selected ? colors.accent : colors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage({
    super.key,
    required this.openingSettings,
    required this.onSetAsHome,
  });

  final bool openingSettings;
  final VoidCallback onSetAsHome;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.sukoonColors;
    return _PageFrame(
      children: [
        Center(
          child: Icon(Icons.home_outlined, size: 38, color: colors.accent),
        ),
        const SizedBox(height: 22),
        Text(
          l10n.onboardingHomeTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 28,
            height: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingHomeBody,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 14,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 26),
        _FeatureLine(
          icon: Icons.access_time_rounded,
          title: l10n.onboardingFeaturePrayerTitle,
        ),
        _FeatureLine(
          icon: Icons.menu_book_outlined,
          title: l10n.onboardingFeatureLibraryTitle,
        ),
        _FeatureLine(
          icon: Icons.spa_outlined,
          title: l10n.onboardingFeatureWellnessTitle,
        ),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: openingSettings ? null : onSetAsHome,
          icon: openingSettings
              ? const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.home_work_outlined, size: 18),
          label: Text(l10n.onboardingHomeAction),
        ),
      ],
    );
  }
}

class _FeatureLine extends StatelessWidget {
  const _FeatureLine({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(icon, size: 19, color: colors.accent),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: TextStyle(color: colors.textPrimary, fontSize: 15),
            ),
          ),
          Icon(Icons.check_rounded, size: 18, color: colors.textMuted),
        ],
      ),
    );
  }
}

class _LanguagePage extends StatelessWidget {
  const _LanguagePage({
    super.key,
    required this.selectedMode,
    required this.onSelect,
  });

  final AppLocaleMode selectedMode;
  final ValueChanged<AppLocaleMode> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.sukoonColors;
    final choices = [
      (
        AppLocaleMode.system,
        l10n.languageSystemDefault,
        l10n.languageSystemDefaultDesc,
      ),
      (AppLocaleMode.english, 'English', null),
      (AppLocaleMode.arabic, 'العربية', null),
      (AppLocaleMode.indonesian, 'Bahasa Indonesia', null),
    ];
    return _PageFrame(
      children: [
        Icon(Icons.translate_rounded, size: 34, color: colors.accent),
        const SizedBox(height: 24),
        Text(
          l10n.onboardingLanguageTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textPrimary,
            fontSize: 27,
            height: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l10n.onboardingLanguageBody,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        for (final (mode, label, description) in choices)
          _LanguageChoice(
            label: label,
            description: description,
            selected: selectedMode == mode,
            onTap: () => onSelect(mode),
          ),
      ],
    );
  }
}

class _LanguageChoice extends StatelessWidget {
  const _LanguageChoice({
    required this.label,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String? description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.sukoonColors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            constraints: const BoxConstraints(minHeight: 58),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: selected ? colors.accentSoft : colors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: selected ? colors.accent : colors.border,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (description != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          description!,
                          style: TextStyle(
                            color: colors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(
                  selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                  size: 20,
                  color: selected ? colors.accent : colors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
