import '../theme/app_palette.dart';
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:audioplayers/audioplayers.dart';
import '../l10n/l10n.dart';
import '../l10n/kahf_reminders.dart';
import '../providers/zen_mode_provider.dart';
import '../utils/arabic_text_utils.dart';

/// ─────────────────────────────────────────────
/// Zen Mode Active Screen
/// Full-screen lockdown with countdown timer
/// In-app navigation stays locked until the session deadline.
/// ─────────────────────────────────────────────

class ZenModeActiveScreen extends ConsumerStatefulWidget {
  const ZenModeActiveScreen({super.key});

  @override
  ConsumerState<ZenModeActiveScreen> createState() =>
      _ZenModeActiveScreenState();
}

class _ZenModeActiveScreenState extends ConsumerState<ZenModeActiveScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  Timer? _timer;
  Timer? _immersiveEnforcer;
  late AnimationController _breatheCtrl;
  int _quoteIndex = 0;
  final _random = Random();
  List<int> _quoteOrder = [];
  int _quotePosition = 0;
  Timer? _quoteTimer;

  // Audio
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isMelodyPlaying = false;
  int _selectedSoundIndex = 0;

  static const _blockerChannel = MethodChannel(
    'com.sukoon.launcher/app_blocker',
  );

  static const _soundFiles = [
    'sounds/gentle_water.mp3',
    'sounds/rain.mp3',
    'sounds/streamfall.mp3',
    'sounds/waterfall.mp3',
  ];

  String _soundName(AppLocalizations l10n, int index) {
    switch (index) {
      case 0:
        return l10n.zenSoundGentleWater;
      case 1:
        return l10n.zenSoundRain;
      case 2:
        return l10n.zenSoundStream;
      case 3:
        return l10n.zenSoundWaterfall;
      default:
        return l10n.zenSoundGentleWater;
    }
  }

  void _shuffleQuotes(int count) {
    final previous = _quoteIndex;
    _quoteOrder = List.generate(count, (i) => i)..shuffle(_random);
    if (count > 1 && _quoteOrder.first == previous) {
      final first = _quoteOrder.first;
      _quoteOrder[0] = _quoteOrder[1];
      _quoteOrder[1] = first;
    }
    _quotePosition = 0;
    _quoteIndex = _quoteOrder.first;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final count = kahfReminders(context.l10n).length;
    if (_quoteOrder.length != count) _shuffleQuotes(count);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // NATIVE: Show over lock screen + full immersive mode
    _enableNativeLockdown();

    // FLUTTER: Also set immersive sticky as fallback
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [],
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      ),
    );

    _breatheCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final zen = ref.read(zenModeProvider);
      if (!zen.isActive || zen.hasExpired) {
        _onTimerComplete();
        return;
      }
      setState(() {});
    });

    // A calm reading interval, with every reminder used before another cycle.
    _quoteTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted && _quoteOrder.isNotEmpty) {
        setState(() {
          if (_quotePosition + 1 == _quoteOrder.length) {
            _shuffleQuotes(_quoteOrder.length);
          } else {
            _quoteIndex = _quoteOrder[++_quotePosition];
          }
        });
      }
    });

    // Re-enforce immersive mode every 10 seconds.
    // Native service re-applies it on each foreground-app check (200ms),
    // so 10s here is a lightweight safety net only.
    _immersiveEnforcer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!mounted) return;
      _enforceImmersive();
    });
  }

  bool _changingSound = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    if (ref.read(zenModeProvider).isLocked) {
      _enableNativeLockdown();
    } else {
      _onTimerComplete();
    }
  }

  Future<void> _selectSound(int? index) async {
    if (_changingSound || _audioReleased) return;
    setState(() => _changingSound = true);
    try {
      if (index == null) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.setReleaseMode(ReleaseMode.loop);
        await _audioPlayer.setVolume(0.4);
        await _audioPlayer.play(AssetSource(_soundFiles[index]));
      }
      if (mounted) {
        setState(() {
          _isMelodyPlaying = index != null;
          if (index != null) _selectedSoundIndex = index;
        });
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.zenSoundError)));
      }
    } finally {
      if (mounted) setState(() => _changingSound = false);
    }
  }

  // ─── Native Lockdown ───

  Future<void> _enableNativeLockdown() async {
    if (!mounted || !ref.read(zenModeProvider).isLocked) return;
    if (!mounted || !ref.read(zenModeProvider).isLocked) return;
    try {
      await _blockerChannel.invokeMethod('enableZenLockScreen');
    } catch (_) {}
    try {
      await _blockerChannel.invokeMethod('enterFullImmersive');
    } catch (_) {}
  }

  Future<void> _enforceImmersive() async {
    if (!mounted || !ref.read(zenModeProvider).isLocked) return;
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [],
    );
    try {
      await _blockerChannel.invokeMethod('enterFullImmersive');
    } catch (_) {}
  }

  // Track whether audio has already been released to prevent double-dispose crash.
  bool _audioReleased = false;

  void _releaseAudio() {
    if (_audioReleased) return;
    _audioReleased = true;
    _audioPlayer.dispose();
  }

  bool _finishing = false;

  Future<void> _onTimerComplete() async {
    if (_finishing) return;
    _finishing = true;
    try {
      await ref.read(zenModeProvider.notifier).endZenMode();
      if (!mounted || ref.read(zenModeProvider).isActive) return;
      _timer?.cancel();
      _quoteTimer?.cancel();
      _immersiveEnforcer?.cancel();
      _releaseAudio();
      // Platform chrome restoration must never hold an expired route open.
      unawaited(
        SystemChrome.setEnabledSystemUIMode(
          SystemUiMode.edgeToEdge,
        ).catchError((Object _) {}),
      );
      final navigator = Navigator.of(context);
      final route = ModalRoute.of(context);
      if (route != null) {
        navigator.popUntil((r) => r == route || r.isFirst);
        if (route.isCurrent) navigator.pop();
      }
    } finally {
      _finishing = false;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _quoteTimer?.cancel();
    _immersiveEnforcer?.cancel();
    _breatheCtrl.dispose();
    _releaseAudio(); // safe — guards against double-dispose

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final zen = ref.watch(zenModeProvider);
    final quotes = kahfReminders(l10n);

    return PopScope(
      canPop: !zen.isLocked,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
      },
      child: GestureDetector(
        onVerticalDragStart: (_) {},
        onVerticalDragUpdate: (_) {},
        onVerticalDragEnd: (_) {},
        behavior: HitTestBehavior.opaque,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  context.sukoonColors.background,
                  context.sukoonColors.surface,
                  context.sukoonColors.accentSoft,
                ],
              ),
            ),
            child: Stack(
              children: [
                // Subtle animated wave/gradient overlay
                AnimatedBuilder(
                  animation: _breatheCtrl,
                  builder: (_, _) => CustomPaint(
                    size: MediaQuery.of(context).size,
                    painter: _WavePainter(
                      progress: _breatheCtrl.value,
                      color: context.sukoonColors.accent,
                    ),
                  ),
                ),

                // Main content
                SafeArea(
                  child: SizedBox.expand(
                    child: Column(
                      children: [
                        const Spacer(flex: 3),

                        // ─── Countdown Timer ───
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                zen.remainingFormatted,
                                style: TextStyle(
                                  color: context.sukoonColors.textPrimary,
                                  fontSize: 72,
                                  fontWeight: FontWeight.w200,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                  letterSpacing: 4,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ─── Motivational quote ───
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 600),
                          child: Padding(
                            key: ValueKey(_quoteIndex),
                            padding: const EdgeInsets.symmetric(horizontal: 28),
                            child: Text(
                              quotes[_quoteIndex % quotes.length],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: context.sukoonColors.textPrimary
                                    .withValues(alpha: 0.7),
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                letterSpacing:
                                    ArabicTextUtils.safeLetterSpacing(
                                      context,
                                      0.5,
                                    ),
                              ),
                            ),
                          ),
                        ),

                        const Spacer(flex: 2),

                        // ─── Melody Control ───
                        _buildMelodySection(l10n),

                        const Spacer(flex: 2),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Melody Section Widget ───
  Widget _buildMelodySection(AppLocalizations l10n) => TextButton.icon(
    style: TextButton.styleFrom(
      foregroundColor: context.sukoonColors.textPrimary,
    ),
    icon: Icon(
      _isMelodyPlaying ? Icons.volume_up_outlined : Icons.volume_off_outlined,
    ),
    label: Text(
      _isMelodyPlaying
          ? _soundName(l10n, _selectedSoundIndex)
          : l10n.zenAmbientSoundOff,
    ),
    onPressed: _changingSound
        ? null
        : () async {
            final choice = await showDialog<int>(
              context: context,
              builder: (ctx) => SimpleDialog(
                title: Text(ctx.l10n.zenAmbientSound),
                children: [
                  for (int i = -1; i < _soundFiles.length; i++)
                    ListTile(
                      trailing:
                          i == (_isMelodyPlaying ? _selectedSoundIndex : -1)
                          ? const Icon(Icons.check)
                          : null,
                      title: Text(
                        i < 0 ? ctx.l10n.commonOff : _soundName(ctx.l10n, i),
                      ),
                      onTap: () => Navigator.pop(ctx, i),
                    ),
                ],
              ),
            );
            if (mounted && choice != null) {
              await _selectSound(choice < 0 ? null : choice);
            }
          },
  );
}

/// ─────────────────────────────────────────────
/// Animated wave/hill painter for background
/// ─────────────────────────────────────────────
class _WavePainter extends CustomPainter {
  final double progress;
  final Color color;

  _WavePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.03)
      ..style = PaintingStyle.fill;

    // Gentle rolling hills
    final path = Path();
    path.moveTo(0, size.height * 0.7);

    for (double x = 0; x <= size.width; x += 1) {
      final y =
          size.height * 0.7 +
          sin((x / size.width) * pi * 2 + progress * pi * 2) * 20 +
          sin((x / size.width) * pi * 3 + progress * pi) * 15;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // Second wave
    final paint2 = Paint()
      ..color = color.withValues(alpha: 0.02)
      ..style = PaintingStyle.fill;

    final path2 = Path();
    path2.moveTo(0, size.height * 0.75);

    for (double x = 0; x <= size.width; x += 1) {
      final y =
          size.height * 0.75 +
          sin((x / size.width) * pi * 2.5 + progress * pi * 1.5 + 1) * 25 +
          cos((x / size.width) * pi * 1.5 + progress * pi * 2) * 10;
      path2.lineTo(x, y);
    }

    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) => old.progress != progress;
}
