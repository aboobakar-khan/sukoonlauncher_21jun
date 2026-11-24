import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/hub_theme_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/notification_filter_provider.dart';
import '../services/native_app_blocker_service.dart';
import '../utils/arabic_text_utils.dart';
import '../widgets/swipe_back_wrapper.dart';

/// Notification Filter settings screen — styled after Focus & Kahf Mode.
class NotificationFilterSettingsScreen extends ConsumerStatefulWidget {
  const NotificationFilterSettingsScreen({super.key});

  @override
  ConsumerState<NotificationFilterSettingsScreen> createState() =>
      _NotificationFilterSettingsScreenState();
}

class _NotificationFilterSettingsScreenState
    extends ConsumerState<NotificationFilterSettingsScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  static const _seed = Color(0xff698068);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: 1);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(notificationFilterProvider.notifier).recheckPermission();
      }
    });
    _searchController.addListener(() {
      setState(
        () => _searchQuery = ArabicTextUtils.normalizeForSearch(_searchController.text),
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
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
    final filterState = ref.watch(notificationFilterProvider);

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
                _FilteredNotificationsTab(filterState: filterState),
                _SettingsTab(
                  filterState: filterState,
                  searchController: _searchController,
                  searchQuery: _searchQuery,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FilteredNotificationsTab extends ConsumerWidget {
  final NotificationFilterState filterState;

  const _FilteredNotificationsTab({required this.filterState});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final groups = filterState.groupedNotifications;

    return Column(
      children: [
        Expanded(
          child: groups.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      l10n.notifEmptyFiltered,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: cs.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.only(top: 6, bottom: 24),
                  itemCount: groups.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    indent: 20,
                    endIndent: 20,
                    color: cs.outlineVariant.withValues(alpha: 0.4),
                  ),
                  itemBuilder: (context, i) {
                    final g = groups[i];
                    final latest = g.notifications.first;
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                g.appName,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: cs.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (g.count > 1) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: cs.primaryContainer,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${g.count}',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: cs.onPrimaryContainer,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                              const Spacer(),
                              Text(
                                _formatTime(context, latest.postedAt),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          if (latest.title.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              latest.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                          if (latest.text.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              latest.text,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
        ),
        if (groups.isNotEmpty) ...[
          Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.4)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                const Spacer(),
                TextButton.icon(
                  onPressed: () {
                    ref.read(notificationFilterProvider.notifier).dismissAll();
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

  String _formatTime(BuildContext context, DateTime dt) {
    final l10n = context.l10n;
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return l10n.notifTimeNow;
    if (diff.inMinutes < 60) return l10n.notifTimeMinutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.notifTimeHoursAgo(diff.inHours);
    return l10n.notifTimeDaysAgo(diff.inDays);
  }
}

class _SettingsTab extends ConsumerStatefulWidget {
  final NotificationFilterState filterState;
  final TextEditingController searchController;
  final String searchQuery;

  const _SettingsTab({
    required this.filterState,
    required this.searchController,
    required this.searchQuery,
  });

  @override
  ConsumerState<_SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends ConsumerState<_SettingsTab> {
  bool _searchVisible = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final allApps = ref.watch(installedAppsProvider);

    final allowed = allApps
        .where((a) => widget.filterState.allowedPackages.contains(a.packageName))
        .toList()
      ..sort((a, b) =>
          a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));
    final notAllowed = allApps
        .where((a) => !widget.filterState.allowedPackages.contains(a.packageName))
        .toList()
      ..sort((a, b) =>
          a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));

    final l10n = context.l10n;
    final items = widget.searchQuery.isNotEmpty
        ? (allApps
            .where((a) =>
                ArabicTextUtils.normalizeForSearch(a.displayName)
                    .contains(widget.searchQuery) ||
                ArabicTextUtils.normalizeForSearch(a.appName)
                    .contains(widget.searchQuery))
            .toList()
          ..sort((a, b) {
            final aAllowed =
                widget.filterState.allowedPackages.contains(a.packageName);
            final bAllowed =
                widget.filterState.allowedPackages.contains(b.packageName);
            if (aAllowed != bAllowed) return aAllowed ? -1 : 1;
            return a.displayName
                .toLowerCase()
                .compareTo(b.displayName.toLowerCase());
          }))
        : [...allowed, ...notAllowed];

    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsetsDirectional.fromSTEB(20, 8, 16, 8),
          title: Text(l10n.notifFilterDistractions),
          subtitle: Text(l10n.notifOngoingVisible),
          value: widget.filterState.featureEnabled,
          onChanged: (v) {
            HapticFeedback.selectionClick();
            ref.read(notificationFilterProvider.notifier).setEnabled(v);
          },
        ),
        if (widget.filterState.featureEnabled && !widget.filterState.hasPermission)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Card(
              elevation: 0,
              color: cs.errorContainer.withValues(alpha: 0.45),
              child: ListTile(
                leading: Icon(Icons.notifications_none_rounded,
                    color: cs.onErrorContainer),
                title: Text(
                  l10n.notifGrantAccess,
                  style: TextStyle(color: cs.onErrorContainer),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                onTap: NativeAppBlockerService.requestNotificationListenerPermission,
              ),
            ),
          ),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.4)),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: _searchVisible
                    ? TextField(
                        controller: widget.searchController,
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: l10n.commonSearchApps,
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      )
                    : Text(
                        l10n.notifAllowFrom,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
              IconButton(
                icon: Icon(
                  _searchVisible ? Icons.close_rounded : Icons.search_rounded,
                ),
                onPressed: () {
                  setState(() {
                    _searchVisible = !_searchVisible;
                    if (!_searchVisible) widget.searchController.clear();
                  });
                },
              ),
            ],
          ),
        ),
        Divider(height: 1, color: cs.outlineVariant.withValues(alpha: 0.4)),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.only(bottom: 36),
            itemCount: items.length,
            separatorBuilder: (_, __) => Divider(
              height: 1,
              indent: 20,
              endIndent: 20,
              color: cs.outlineVariant.withValues(alpha: 0.25),
            ),
            itemBuilder: (context, i) {
              final app = items[i];
              final isAllowed =
                  widget.filterState.allowedPackages.contains(app.packageName);
              return SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                title: Text(app.displayName),
                value: isAllowed,
                onChanged: (_) {
                  HapticFeedback.selectionClick();
                  ref
                      .read(notificationFilterProvider.notifier)
                      .toggleApp(app.packageName);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
