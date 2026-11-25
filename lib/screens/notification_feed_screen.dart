import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../l10n/l10n.dart';
import '../providers/hub_theme_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/notification_filter_provider.dart';
import '../services/native_app_blocker_service.dart';
import '../utils/arabic_text_utils.dart';
import '../widgets/swipe_back_wrapper.dart';

/// Unified Notifications screen — styled after Focus & Kahf Mode:
/// calm sage Material 3 minimalism with two tabs:
///   TAB 0 — FILTERED (held notifications feed)
///   TAB 1 — SETTINGS (master toggle + per-app allow-list)
class NotificationFeedScreen extends ConsumerStatefulWidget {
  const NotificationFeedScreen({super.key});

  @override
  ConsumerState<NotificationFeedScreen> createState() =>
      _NotificationFeedScreenState();
}

class _NotificationFeedScreenState extends ConsumerState<NotificationFeedScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _recheckPending = false;

  static const _seed = Color(0xff698068);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tabController = TabController(length: 2, vsync: this, initialIndex: 0);
    _searchController.addListener(() {
      setState(
        () => _searchQuery = ArabicTextUtils.normalizeForSearch(_searchController.text),
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationFilterProvider.notifier).recheckPermission();
      ref.read(notificationFilterProvider.notifier).refreshNotifications();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appState) {
    if (appState == AppLifecycleState.resumed && _recheckPending) {
      _recheckPending = false;
      ref.read(notificationFilterProvider.notifier).recheckPermission();
    }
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

    return Theme(
      data: theme,
      child: SwipeBackWrapper(
        child: Scaffold(
          backgroundColor: cs.surface,
          appBar: AppBar(
            backgroundColor: cs.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(l10n.notifFilterTitle),
            centerTitle: false,
            bottom: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: cs.outlineVariant.withValues(alpha: 0.4),
              tabs: [
                Tab(text: l10n.notifTabFiltered),
                Tab(text: l10n.notifTabSettings),
              ],
            ),
          ),
          body: SafeArea(
            top: false,
            child: TabBarView(
              controller: _tabController,
              children: [
                _FeedTab(
                  onGoToSettings: () => _tabController.animateTo(1),
                  onRequestAccess: () => setState(() => _recheckPending = true),
                ),
                _SettingsTab(
                  searchController: _searchController,
                  searchQuery: _searchQuery,
                  onClearSearch: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TAB 0 — FILTERED NOTIFICATIONS
// ─────────────────────────────────────────────────────────────────────────────

class _FeedTab extends ConsumerStatefulWidget {
  final VoidCallback onGoToSettings;
  final VoidCallback onRequestAccess;

  const _FeedTab({
    required this.onGoToSettings,
    required this.onRequestAccess,
  });

  @override
  ConsumerState<_FeedTab> createState() => _FeedTabState();
}

class _FeedTabState extends ConsumerState<_FeedTab> {
  List<CapturedNotification> _notifs = [];

  Future<bool?> _confirmClearAll() {
    final l10n = context.l10n;
    final count = _notifs.length;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.notifClearAllConfirmTitle),
        content: Text(l10n.notifClearAllConfirmBody(count)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.commonClearAll),
          ),
        ],
      ),
    );
  }

  Future<bool?> _confirmDeleteOne(CapturedNotification notif) {
    final l10n = context.l10n;
    final title = notif.title.isNotEmpty ? notif.title : notif.appName;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.notifRemoveOneTitle),
        content: Text(
          l10n.notifRemoveOneBody(title),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.commonRemove),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(notificationFilterProvider);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    if (!state.featureEnabled) {
      return _CenteredMessage(
        icon: Icons.notifications_paused_outlined,
        title: l10n.notifFilterOffTitle,
        subtitle: l10n.notifFilterOffSubtitle,
        actionLabel: l10n.notifOpenSettings,
        onAction: widget.onGoToSettings,
      );
    }

    if (!state.hasPermission) {
      return _CenteredMessage(
        icon: Icons.notifications_none_rounded,
        title: l10n.notifAccessNeededTitle,
        subtitle: l10n.notifAccessNeededSubtitle,
        actionLabel: l10n.commonGrantAccess,
        onAction: () {
          widget.onRequestAccess();
          NativeAppBlockerService.requestNotificationListenerPermission();
        },
      );
    }

    _notifs = [...state.filteredNotifications]
      ..sort((a, b) => b.postedAt.compareTo(a.postedAt));

    return Column(
      children: [
        Expanded(
          child: _notifs.isEmpty
              ? _CenteredMessage(
                  icon: Icons.inbox_outlined,
                  title: l10n.notifAllQuietTitle,
                  subtitle: l10n.notifAllQuietSubtitle,
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  itemCount: _notifs.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    indent: 20,
                    endIndent: 20,
                    color: cs.outlineVariant.withValues(alpha: 0.45),
                  ),
                  itemBuilder: (ctx, i) => _NotifTile(
                    notif: _notifs[i],
                    onConfirmDismiss: _confirmDeleteOne,
                    onClear: (key) => ref
                        .read(notificationFilterProvider.notifier)
                        .dismissNotification(key),
                  ),
                ),
        ),
        if (_notifs.isNotEmpty) ...[
          Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.45)),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
            child: Row(
              children: [
                Text(
                  l10n.notifHeldCount(_notifs.length),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () async {
                    final confirmed = await _confirmClearAll();
                    if (confirmed == true && mounted) {
                      ref.read(notificationFilterProvider.notifier).dismissAll();
                    }
                  },
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: Text(l10n.commonClearAll),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TAB 1 — SETTINGS
// ─────────────────────────────────────────────────────────────────────────────

class _SettingsTab extends ConsumerStatefulWidget {
  final TextEditingController searchController;
  final String searchQuery;
  final VoidCallback onClearSearch;

  const _SettingsTab({
    required this.searchController,
    required this.searchQuery,
    required this.onClearSearch,
  });

  @override
  ConsumerState<_SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends ConsumerState<_SettingsTab> {
  bool _searchVisible = false;
  late final FocusNode _searchFocus;

  @override
  void initState() {
    super.initState();
    _searchFocus = FocusNode();
  }

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  void _openSearch() {
    setState(() => _searchVisible = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  void _closeSearch() {
    widget.onClearSearch();
    _searchFocus.unfocus();
    setState(() => _searchVisible = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(notificationFilterProvider);
    final allApps = ref.watch(installedAppsProvider);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final searchQuery = widget.searchQuery;

    final visibleApps = searchQuery.isEmpty
        ? allApps
        : allApps
            .where((a) =>
                ArabicTextUtils.normalizeForSearch(a.appName).contains(searchQuery))
            .toList();

    final sortedApps = [...visibleApps]..sort((a, b) {
      final aAllowed = state.allowedPackages.contains(a.packageName);
      final bAllowed = state.allowedPackages.contains(b.packageName);
      if (aAllowed != bAllowed) return aAllowed ? -1 : 1;
      return a.appName.toLowerCase().compareTo(b.appName.toLowerCase());
    });

    return ListView(
      padding: const EdgeInsets.only(bottom: 36),
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.notifFilterDistractions,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.notifOngoingAlwaysVisible,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: state.featureEnabled,
                onChanged: (v) {
                  HapticFeedback.selectionClick();
                  ref.read(notificationFilterProvider.notifier).setEnabled(v);
                },
              ),
            ],
          ),
        ),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.45)),
        if (!state.featureEnabled)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: _CenteredMessage(
              icon: Icons.notifications_paused_outlined,
              title: l10n.notifFilterTurnedOffTitle,
              subtitle: l10n.notifFilterTurnedOffSub,
            ),
          )
        else if (!state.hasPermission)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.notifAccessNeededTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.notifAccessDesc,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.lock_outline, size: 18, color: cs.onSurfaceVariant),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.notifAccessPrivacy,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: () {
                    NativeAppBlockerService.requestNotificationListenerPermission();
                    Future.delayed(const Duration(seconds: 2), () {
                      if (mounted) {
                        ref
                            .read(notificationFilterProvider.notifier)
                            .recheckPermission();
                      }
                    });
                  },
                  child: Text(l10n.notifOpenAccessSettings),
                ),
              ],
            ),
          )
        else ...[
          InkWell(
            onTap: _searchVisible ? _closeSearch : _openSearch,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.notifAllowFrom,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.notifPassThroughRule,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: _searchVisible ? l10n.notifCloseSearch : l10n.notifSearchApps,
                    onPressed: _searchVisible ? _closeSearch : _openSearch,
                    icon: Icon(
                      _searchVisible ? Icons.close_rounded : Icons.search_rounded,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: _searchVisible
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: TextField(
                      controller: widget.searchController,
                      focusNode: _searchFocus,
                      decoration: InputDecoration(
                        hintText: l10n.commonSearchApps,
                        prefixIcon: const Icon(Icons.search_rounded, size: 20),
                        suffixIcon: searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () {
                                  widget.onClearSearch();
                                  _searchFocus.requestFocus();
                                },
                              )
                            : null,
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.45)),
          if (searchQuery.isNotEmpty && sortedApps.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Text(
                  l10n.notifNoAppsMatch(searchQuery),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            )
          else
            for (final app in sortedApps) ...[
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                title: Text(
                  app.appName,
                  style: theme.textTheme.bodyLarge,
                ),
                value: state.allowedPackages.contains(app.packageName),
                onChanged: (_) {
                  HapticFeedback.selectionClick();
                  ref
                      .read(notificationFilterProvider.notifier)
                      .toggleApp(app.packageName);
                },
              ),
              Divider(
                height: 1,
                indent: 20,
                endIndent: 20,
                color: cs.outlineVariant.withValues(alpha: 0.25),
              ),
            ],
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

class _CenteredMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _CenteredMessage({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: cs.onSurfaceVariant.withValues(alpha: 0.55)),
            const SizedBox(height: 14),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
                height: 1.45,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              FilledButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final CapturedNotification notif;
  final void Function(String key) onClear;
  final Future<bool?> Function(CapturedNotification notif) onConfirmDismiss;

  const _NotifTile({
    required this.notif,
    required this.onClear,
    required this.onConfirmDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Dismissible(
      key: ValueKey(notif.key),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => onConfirmDismiss(notif),
      onDismissed: (_) => onClear(notif.key),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 24),
        color: cs.errorContainer.withValues(alpha: 0.45),
        child: Icon(Icons.delete_outline_rounded, color: cs.onErrorContainer),
      ),
      child: InkWell(
        onTap: () async {
          await NativeAppBlockerService.openNotificationIntent(notif.key);
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      notif.appName,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    _formatTime(context, notif.postedAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              if (notif.title.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  notif.title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (notif.text.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  notif.text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1.35,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(BuildContext context, DateTime time) {
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final notifDay = DateTime(time.year, time.month, time.day);
    final timePattern = MediaQuery.alwaysUse24HourFormatOf(context)
        ? 'HH:mm' : 'h:mm a';
    final hhmm = DateFormat(timePattern, localeTag);

    if (notifDay == today) {
      return hhmm.format(time);
    } else if (notifDay == today.subtract(const Duration(days: 1))) {
      return context.l10n.notifYesterdayTime(hhmm.format(time));
    } else {
      return DateFormat('d MMM $timePattern', localeTag).format(time);
    }
  }
}
