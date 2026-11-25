import '../theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/zen_mode_provider.dart';
import 'zen_mode_active_screen.dart';

const _blocker = MethodChannel('com.sukoon.launcher/app_blocker');
const _dnd = MethodChannel('com.sukoon.launcher/dnd');

String _permUsageName(AppLocalizations l10n) => l10n.zenPermUsageName;
String _permUsageWhy(AppLocalizations l10n) => l10n.zenPermUsageWhy;
String _permOverlayName(AppLocalizations l10n) => l10n.zenPermOverlayName;
String _permOverlayWhy(AppLocalizations l10n) => l10n.zenPermOverlayWhy;
String _permDndName(AppLocalizations l10n) => l10n.zenPermDndName;
String _permDndWhy(AppLocalizations l10n) => l10n.zenPermDndWhy;

const _permissions = [
  (
    name: _permUsageName,
    why: _permUsageWhy,
    icon: Icons.apps_rounded,
    channel: _blocker,
    check: 'hasUsageStatsPermission',
    request: 'requestUsageStatsPermission',
  ),
  (
    name: _permOverlayName,
    why: _permOverlayWhy,
    icon: Icons.layers_outlined,
    channel: _blocker,
    check: 'hasOverlayPermission',
    request: 'requestOverlayPermission',
  ),
  (
    name: _permDndName,
    why: _permDndWhy,
    icon: Icons.notifications_paused_outlined,
    channel: _dnd,
    check: 'hasDndPermission',
    request: 'requestDndPermission',
  ),
];

class ZenModePermissionsScreen extends ConsumerStatefulWidget {
  final int durationMinutes;
  const ZenModePermissionsScreen({super.key, required this.durationMinutes});

  @override
  ConsumerState<ZenModePermissionsScreen> createState() => _PermissionsState();
}

class _PermissionsState extends ConsumerState<ZenModePermissionsScreen>
    with WidgetsBindingObserver {
  Color get _ink => context.sukoonColors.textPrimary;
  Color get _secondary => context.sukoonColors.textSecondary;
  Color get _accent => context.sukoonColors.accent;
  List<bool?> _grants = List.filled(_permissions.length, null);
  bool _checking = true;
  bool _acting = false;
  int _generation = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<bool> _refresh() async {
    final generation = ++_generation;
    setState(() => _checking = true);
    final grants = await Future.wait(
      _permissions.map((p) async {
        try {
          return await p.channel.invokeMethod<bool>(p.check);
        } on Exception {
          return null;
        }
      }),
    );
    if (!mounted || generation != _generation) return false;
    setState(() {
      _grants = grants;
      _checking = false;
    });
    return true;
  }

  Future<void> _act() async {
    if (_checking || _acting) return;
    final retry = _grants.contains(null);
    setState(() {
      _acting = true;
      _error = null;
    });
    try {
      if (!await _refresh() || retry || _grants.contains(null)) return;
      final index = _grants.indexOf(false);
      if (index >= 0) {
        final p = _permissions[index];
        await p.channel.invokeMethod(p.request);
        return;
      }
      await ref
          .read(zenModeProvider.notifier)
          .startZenMode(widget.durationMinutes);
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const ZenModeActiveScreen()),
        );
      }
    } on Exception {
      if (!mounted) return;
      setState(() => _error = context.l10n.zenPermContinueError);
      await _refresh();
    } finally {
      if (mounted) setState(() => _acting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final missing = _grants.indexOf(false);
    final label = _checking
        ? l10n.zenPermCheckingAccess
        : _grants.contains(null)
        ? l10n.zenPermCheckAgain
        : missing >= 0
        ? l10n.zenPermOpenSettings(_permissions[missing].name(l10n))
        : l10n.zenPermStartSession(widget.durationMinutes);
    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: _ink,
        title: Text(l10n.zenModeTitle),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          children: [
            Text(
              l10n.zenPermTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: _ink,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(l10n.zenPermSubtitle, style: TextStyle(color: _secondary)),
            const SizedBox(height: 24),
            for (final (i, p) in _permissions.indexed) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(p.icon, color: _accent),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name(l10n),
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: _ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            p.why(l10n),
                            style: TextStyle(color: _secondary),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _checking
                                ? l10n.zenPermStatusChecking
                                : switch (_grants[i]) {
                                    true => l10n.zenPermStatusEnabled,
                                    false => l10n.zenPermStatusNeeded,
                                    null => l10n.zenPermStatusFailed,
                                  },
                            style: TextStyle(
                              color: _accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
            ],
            const SizedBox(height: 22),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_outline, size: 18, color: _secondary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.zenPermPrivacyNote,
                    style: TextStyle(color: _secondary),
                  ),
                ),
              ],
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  _error!,
                  style: TextStyle(color: context.sukoonColors.danger),
                ),
              ),
            const SizedBox(height: 22),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _accent,
                foregroundColor: context.sukoonColors.onAccent,
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: _checking || _acting ? null : _act,
              child: Text(label, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
