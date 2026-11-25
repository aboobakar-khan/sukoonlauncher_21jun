import '../theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/premium_provider.dart';
import '../widgets/swipe_back_wrapper.dart';
import '../utils/smooth_page_route.dart';
import 'zen_mode_permissions_screen.dart';
import 'premium_paywall_screen.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Kahf Mode Entry Screen  (formerly Muraqaba)
// Sacred minimalism: distraction-free deep focus.
// ─────────────────────────────────────────────────────────────────────────────

class ZenModeEntryScreen extends ConsumerStatefulWidget {
  const ZenModeEntryScreen({super.key});

  @override
  ConsumerState<ZenModeEntryScreen> createState() => _ZenModeEntryScreenState();
}

class _ZenModeEntryScreenState extends ConsumerState<ZenModeEntryScreen> {
  int _selectedMinutes = 5;
  Color get _bg => context.sukoonColors.background;
  Color get _text => context.sukoonColors.textPrimary;
  Color get _textSoft => context.sukoonColors.textSecondary;
  Color get _accent => context.sukoonColors.accent;
  static const _presets = [5, 15, 30, 60];

  Future<void> _customDuration() async {
    var input = _selectedMinutes.toString();
    String? error;
    final l10n = context.l10n;
    final minutes = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (_, update) => AlertDialog(
          scrollable: true,
          title: Text(l10n.zenCustomDuration),
          content: TextFormField(
            initialValue: input,
            onChanged: (value) => update(() {
              input = value;
              error = null;
            }),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (value) {
              final m = int.tryParse(value);
              if (m != null && m >= 5 && m <= 775) {
                Navigator.pop(ctx, m);
              } else {
                update(() => error = l10n.zenEnterMinutesError);
              }
            },
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l10n.zenMinutesLabel,
              helperText: l10n.zenMinutesHelper,
              errorText: error,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () {
                final m = int.tryParse(input.trim());
                if (m == null || m < 5 || m > 775) {
                  update(() => error = l10n.zenEnterMinutesError);
                } else {
                  Navigator.pop(ctx, m);
                }
              },
              child: Text(l10n.zenSetDuration),
            ),
          ],
        ),
      ),
    );
    if (mounted && minutes != null) setState(() => _selectedMinutes = minutes);
  }

  void _proceed() {
    if (!ref.read(hasFeatureProvider(PremiumFeature.focusModeCustomization))) {
      showPremiumPaywall(context, triggerFeature: 'Kahf Mode Focus');
      return;
    }
    Navigator.push(
      context,
      SmoothForwardRoute(
        child: ZenModePermissionsScreen(durationMinutes: _selectedMinutes),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: _bg,
        appBar: AppBar(
          backgroundColor: _bg,
          foregroundColor: _text,
          title: Text(l10n.zenModeTitle),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
            children: [
              Text(
                l10n.zenEntryHeadline,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: _text,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.zenEntryDesc(_selectedMinutes),
                style: TextStyle(color: _text, fontSize: 17, height: 1.5),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.zenEntryNote,
                style: TextStyle(color: _textSoft, height: 1.5),
              ),
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 16),
              Text(
                l10n.zenSessionLength,
                style: TextStyle(
                  color: _text,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final m in _presets)
                    ChoiceChip(
                      label: Text(l10n.commonMinutesSpaced(m)),
                      selected: _selectedMinutes == m,
                      onSelected: (_) => setState(() => _selectedMinutes = m),
                    ),
                  ChoiceChip(
                    selected: !_presets.contains(_selectedMinutes),
                    label: Text(
                      _presets.contains(_selectedMinutes)
                          ? l10n.zenCustomChip
                          : l10n.zenCustomMinEdit(_selectedMinutes),
                    ),
                    onSelected: (_) => _customDuration(),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: context.sukoonColors.onAccent,
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: _proceed,
                child: Text(l10n.zenReviewSessionBtn(_selectedMinutes)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
