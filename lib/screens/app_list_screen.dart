import 'dart:async';
import 'dart:math' as math;
import '../utils/smooth_page_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:super_sliver_list/super_sliver_list.dart';
import '../l10n/l10n.dart';
import '../utils/arabic_text_utils.dart';
import '../utils/app_alphabet.dart';
import 'rate_sukoon_screen.dart';
import '../utils/launcher_physics.dart';
import '../models/installed_app.dart';
import '../providers/favorite_apps_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/recent_apps_provider.dart';
import '../providers/productivity_provider.dart';
import '../services/app_settings_service.dart';
import '../widgets/blocked_app_screen.dart';
import '../widgets/app_session_timer_sheet.dart';
import '../widgets/edge_to_edge.dart';
import '../providers/screen_time_provider.dart';
import '../providers/launcher_page_provider.dart';
import '../providers/keyboard_auto_open_provider.dart';
import '../utils/usage_permission_helper.dart';
import 'settings_screen.dart';
import 'donation_screen.dart';
import '../providers/app_folder_provider.dart';

/// App List Screen — Premium minimalist launcher
/// Unified surface: no top/bottom division, single scrolling body
/// Swipe-down to dismiss, staggered entry animations, zero lag
class AppListScreen extends ConsumerStatefulWidget {
  /// [isOverlay] = true when pushed as a slide-up route (not in PageView).
  /// Paints a solid black background so the screen behind is hidden.
  final bool isOverlay;

  /// When true, auto-opens the search bar as soon as the screen mounts.
  /// Used when swipe-down/up from home navigates here instead of the overlay.
  final bool autoOpenSearch;

  const AppListScreen({
    super.key,
    this.isOverlay = false,
    this.autoOpenSearch = false,
  });

  @override
  ConsumerState<AppListScreen> createState() => _AppListScreenState();
}

class _AppListScreenState extends ConsumerState<AppListScreen>
    with
        WidgetsBindingObserver,
        AutomaticKeepAliveClientMixin,
        TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  final ListController _listController = ListController();
  String _searchQuery = '';
  bool _hasAutoLaunched = false;
  Timer? _autoLaunchDebounce;
  bool _recentlyInstalledExpanded = true;

  // Search bar visibility — hidden by default, shown on float button tap
  bool _searchVisible = false;

  // Keyboard height tracked independently via didChangeMetrics —
  // this works even when the parent Scaffold has resizeToAvoidBottomInset:false
  // which would otherwise keep viewInsets.bottom always at 0.
  double _keyboardHeight = 0;

  // Throttle refresh — max once per 10 min

  @override
  bool get wantKeepAlive => true;

  PageController? _pageController;
  bool _wasOnAppListPage = false;
  Timer? _pageScrollDebounce;

  // ── Premium entry animation ──
  late AnimationController _entryController;
  late Animation<double> _contentFade;
  late Animation<Offset> _searchSlide;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _searchController.addListener(_onSearchChanged);

    // Auto-open search when launched from swipe gesture on home screen
    if (widget.autoOpenSearch) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showSearch();
      });
    }

    // Entry animation — staggered fade+slide for premium feel
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _contentFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );
    _searchSlide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _entryController,
            curve: const Interval(0.2, 1.0, curve: Cubic(0.25, 1.0, 0.25, 1.0)),
          ),
        );

    // Start entry animation after frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _entryController.forward();

      _pageController = ref.read(launcherPageControllerProvider);
      _pageController?.addListener(_onPageScroll);

      // Auto-focus if standalone route
      if (_pageController == null || !_pageController!.hasClients) {
        final autoOpen = ref.read(keyboardAutoOpenProvider);
        if (autoOpen && mounted && !_searchFocusNode.hasFocus) {
          Future.delayed(const Duration(milliseconds: 350), () {
            if (mounted && !_searchFocusNode.hasFocus) {
              _searchFocusNode.requestFocus();
            }
          });
        }
      }
    });
  }

  void _onPageScroll() {
    final page = _pageController?.page;
    if (page == null) return;

    // Page layout: [Islamic(0), Widget(1), Home(2), Apps(3), Productivity(4)]
    const appListIndex = 3;
    final onAppListPage = (page - appListIndex).abs() < 0.4;

    if (onAppListPage && !_wasOnAppListPage) {
      _wasOnAppListPage = true;
      _pageScrollDebounce?.cancel();
      final autoOpen = ref.read(keyboardAutoOpenProvider);
      if (autoOpen && mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !_searchFocusNode.hasFocus) {
            _searchFocusNode.requestFocus();
          }
        });
      }
    } else if (!onAppListPage && _wasOnAppListPage) {
      _wasOnAppListPage = false;
      _pageScrollDebounce?.cancel();
      _pageScrollDebounce = Timer(const Duration(milliseconds: 80), () {
        if (!mounted) return;
        if (_searchFocusNode.hasFocus) _searchFocusNode.unfocus();
        if (_searchController.text.isNotEmpty) _searchController.clear();
        if (_searchVisible) setState(() => _searchVisible = false);
      });
    }
  }

  void _showSearch() {
    setState(() => _searchVisible = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _searchVisible) _searchFocusNode.requestFocus();
    });
  }

  void _hideSearch() {
    _searchController.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _searchVisible = false;
      _searchQuery = '';
      _hasAutoLaunched = false;
    });
  }

  void _onSearchChanged() {
    final newQuery = _searchController.text;
    if (newQuery != _searchQuery) {
      setState(() {
        _searchQuery = newQuery;
        _hasAutoLaunched = false;
      });
      _autoLaunchDebounce?.cancel();
      if (newQuery.length >= 2) {
        _autoLaunchDebounce = Timer(const Duration(milliseconds: 300), () {
          _checkAutoLaunch();
        });
      }
    }
  }

  void _checkAutoLaunch() {
    if (!_searchFocusNode.hasFocus ||
        _hasAutoLaunched ||
        _searchQuery.length < 2)
      return;
    final notifier = ref.read(installedAppsProvider.notifier);
    final app = notifier.bestAutoLaunchMatch(_searchQuery);
    if (app != null) {
      _hasAutoLaunched = true;
      _launchApp(app.packageName);
      _searchController.clear();
    }
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    // PlatformDispatcher gives us the raw keyboard inset even when the
    // parent Scaffold has resizeToAvoidBottomInset:false (which freezes
    // MediaQuery.viewInsets at 0 for PageView children).
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final insets = view.viewInsets;
    final pixelRatio = view.devicePixelRatio;
    final kbPx = insets.bottom;
    final kbDp = kbPx / pixelRatio;
    if (mounted && kbDp != _keyboardHeight) {
      setState(() => _keyboardHeight = kbDp);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      _refreshAppList();
    }
  }

  Future<void> _refreshAppList() async {
    await ref.read(installedAppsProvider.notifier).refreshApps();
  }

  @override
  void dispose() {
    _searchFocusNode.unfocus();
    _entryController.dispose();
    _pageScrollDebounce?.cancel();
    _autoLaunchDebounce?.cancel();
    _pageController?.removeListener(_onPageScroll);
    WidgetsBinding.instance.removeObserver(this);
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    _listController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _launchApp(String packageName) async {
    if (ref.read(installedAppsProvider.notifier).isHidden(packageName)) return;
    _searchFocusNode.unfocus();

    // Check app blocker
    final blocker = ref.read(appBlockRuleProvider.notifier);
    if (blocker.isAppBlocked(packageName)) {
      if (mounted) _showBlockedAppScreen(packageName);
      return;
    }

    // App Time Intent
    final screenTime = ref.read(screenTimeProvider);
    int? timerMinutes;
    String? timerAppName;
    if (screenTime.featureEnabled && screenTime.hasTimerFor(packageName)) {
      if (!mounted) return;
      final hasPermission = await UsagePermissionHelper.ensureGranted(context);
      if (!hasPermission) return;

      final allApps = ref.read(installedAppsProvider);
      timerAppName =
          allApps
              .where((a) => a.packageName == packageName)
              .map((a) => a.appName)
              .firstOrNull ??
          packageName.split('.').last;
      final config = screenTime.appConfigs[packageName];
      final defaultMins = config?.defaultMinutes ?? 15;

      if (!mounted) return;
      final chosenMinutes = await AppSessionPrompt.show(
        context,
        packageName: packageName,
        appName: timerAppName,
        defaultMinutes: defaultMins,
      );
      if (chosenMinutes == null || chosenMinutes <= 0) return;
      timerMinutes = chosenMinutes;
    }

    if (!mounted ||
        ref.read(installedAppsProvider.notifier).isHidden(packageName))
      return;
    ref.read(recentAppsProvider.notifier).addRecent(packageName);

    if (timerMinutes != null) {
      if (!mounted) return;
      try {
        if (packageName == 'com.google.android.apps.nbu.paisa.user') {
          await AppSettingsService.launchGooglePay();
        } else {
          await const MethodChannel(
            'com.sukoon.launcher/apps',
          ).invokeMethod('launchApp', {'packageName': packageName});
        }

        // Start the session on the native side
        ref
            .read(screenTimeProvider.notifier)
            .startSession(
              packageName,
              timerAppName ?? packageName,
              timerMinutes,
            );

        // Return to home launcher
        if (_pageController != null && _pageController!.hasClients) {
          _pageController!.jumpToPage(3);
        }
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('launcher_last_page_index', 3);
      } catch (e) {
        debugPrint('Launch app error: $e');
      }
      return;
    }

    // Default launch logic (non-timed apps)
    try {
      if (packageName == 'com.google.android.apps.nbu.paisa.user') {
        await AppSettingsService.launchGooglePay();
      } else {
        await const MethodChannel(
          'com.sukoon.launcher/apps',
        ).invokeMethod('launchApp', {'packageName': packageName});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.homeCannotOpenApp(e.toString())),
            duration: const Duration(seconds: 3),
          ),
        );
      }
      return;
    }

    // Return to home launcher
    if (_pageController != null && _pageController!.hasClients) {
      _pageController!.jumpToPage(3);
    }
    SharedPreferences.getInstance().then((prefs) {
      prefs.setInt('launcher_last_page_index', 3);
    });
  }

  void _showBlockedAppScreen(String packageName) {
    final allApps = ref.read(installedAppsProvider);
    final appName =
        allApps
            .where((a) => a.packageName == packageName)
            .map((a) => a.appName)
            .firstOrNull ??
        packageName.split('.').last;
    BlockedAppScreen.showAsDialog(context, appName);
  }

  List<InstalledApp>? _catalog;
  AppFolderState? _folder;
  String? _query;
  bool? _rowsArabicFirst;
  List<InstalledApp> _searchResults = [];
  List<InstalledApp> _filtered = [];
  List<InstalledApp> _rows = [];
  Map<String, int> _sectionFlatIndex = {};
  Map<String, int> _folderCounts = {};
  List<String> _activeFolders = [];

  void _updateRows(
    List<InstalledApp> catalog,
    AppFolderState folder,
    InstalledAppsNotifier notifier,
    AppFolderNotifier folders,
  ) {
    final searchChanged =
        !identical(_catalog, catalog) || _query != _searchQuery;
    final arabicFirst = Directionality.of(context) == TextDirection.rtl;
    if (!searchChanged &&
        identical(_folder, folder) &&
        _rowsArabicFirst == arabicFirst)
      return;
    _rowsArabicFirst = arabicFirst;
    if (searchChanged) _searchResults = notifier.filterApps(_searchQuery);
    _catalog = catalog;
    _query = _searchQuery;
    _folder = folder;
    _filtered = folders.filterByActiveFolder(_searchResults);
    _sectionFlatIndex = {};
    _rows = [];
    if (_searchQuery.isNotEmpty) return;
    if (folder.enabled) {
      _folderCounts = {};
      for (final app in _searchResults) {
        final name = folders.getCategoryFor(app.packageName);
        if (name != null)
          _folderCounts.update(name, (n) => n + 1, ifAbsent: () => 1);
      }
      _activeFolders = folders.getActiveFolders(_folderCounts);
    }
    final groups = <String, List<InstalledApp>>{};
    for (final app in _filtered) {
      groups.putIfAbsent(_appLetter(app), () => []).add(app);
    }
    final letters = AppAlphabet.ordered(groups.keys, arabicFirst: arabicFirst);
    for (final letter in letters) {
      _sectionFlatIndex[letter] = _rows.length;
      _rows.addAll(groups[letter]!);
    }
  }

  void _scrollToLetter(String letter) {
    final targetIndex = _sectionFlatIndex[letter];
    if (targetIndex == null ||
        !_listController.isAttached ||
        !_scrollController.hasClients)
      return;
    _listController.jumpToItem(
      index: targetIndex,
      scrollController: _scrollController,
      alignment: 0.0,
    );
  }

  Widget _buildAlphabetSidebar(
    List<InstalledApp> filteredApps,
    AppThemeColor themeColor,
  ) {
    return _AlphabetSidebar(
      apps: filteredApps,
      arabicFirst: Directionality.of(context) == TextDirection.rtl,
      accent: themeColor.color,
      scrollController: _scrollController,
      onScrollToLetter: (letter, apps) {
        _scrollToLetter(letter);
      },
    );
  }

  void _showRenameDialog(
    BuildContext context,
    InstalledApp app,
    WidgetRef ref,
    AppThemeColor themeColor,
  ) {
    final l10n = context.l10n;
    final controller = TextEditingController(
      text: app.customName ?? app.appName,
    );
    final accent = themeColor.color;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        title: Text(
          l10n.appListRenameTitle,
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.appListOriginalName(app.appName),
              style: TextStyle(
                color: (context.sukoonColors.isLight
                    ? context.sukoonColors.textSecondary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.35)),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              autofocus: true,
              style: TextStyle(
                color: context.sukoonColors.textPrimary,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: l10n.appListEnterNewName,
                hintStyle: TextStyle(
                  color: (context.sukoonColors.isLight
                      ? context.sukoonColors.textSecondary
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.25,
                        )),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: accent.withValues(alpha: 0.25)),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: accent, width: 2),
                ),
              ),
            ),
          ],
        ),
        actions: [
          if (app.customName != null)
            TextButton(
              onPressed: () async {
                await ref
                    .read(installedAppsProvider.notifier)
                    .renameApp(app.packageName, '');
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: Text(
                l10n.commonReset,
                style: TextStyle(
                  color: (context.sukoonColors.isLight
                      ? context.sukoonColors.textSecondary
                      : context.sukoonColors.textPrimary.withValues(
                          alpha: 0.45,
                        )),
                ),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              l10n.commonCancel,
              style: TextStyle(
                color: (context.sukoonColors.isLight
                    ? context.sukoonColors.textSecondary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.6)),
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              final newName = controller.text.trim();
              if (newName.isNotEmpty && newName != app.appName) {
                await ref
                    .read(installedAppsProvider.notifier)
                    .renameApp(app.packageName, newName);
              } else {
                await ref
                    .read(installedAppsProvider.notifier)
                    .renameApp(app.packageName, '');
              }
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: Text(l10n.commonSave, style: TextStyle(color: accent)),
          ),
        ],
      ),
    );
  }

  void _showAppOptions(BuildContext context, InstalledApp app, WidgetRef ref) {
    final l10n = context.l10n;
    final themeColor = ref.read(themeColorProvider);
    final isFav = ref
        .read(favoriteAppsProvider.notifier)
        .isFavorite(app.packageName);
    final accent = themeColor.color;
    final currentCategory = ref
        .read(appFolderProvider.notifier)
        .getCategoryFor(app.packageName);

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: context.sukoonColors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(
            top: BorderSide(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.10),
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Text(
                app.displayName,
                style: TextStyle(
                  color: accent.withValues(alpha: 0.9),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Divider(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
              height: 24,
            ),

            // Rename
            _optionTile(
              icon: Icons.edit_outlined,
              label: l10n.appListRenameApp,
              color: accent,
              subtitle: app.customName != null
                  ? l10n.appListOriginalShort(app.appName)
                  : null,
              onTap: () {
                Navigator.pop(context);
                _showRenameDialog(context, app, ref, themeColor);
              },
            ),

            // Favorite toggle
            _optionTile(
              icon: isFav ? Icons.star : Icons.star_outline,
              label: isFav
                  ? l10n.appListRemoveFromFavorites
                  : l10n.appListAddToFavorites,
              color: accent,
              subtitle: !isFav ? l10n.appListMax7Apps : null,
              onTap: () async {
                final success = await ref
                    .read(favoriteAppsProvider.notifier)
                    .toggleFavorite(app.packageName, app.appName);
                if (!context.mounted) return;
                Navigator.pop(context);
                if (!success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.appListMax7Reached),
                      backgroundColor: const Color(0xFFE8915A),
                    ),
                  );
                } else {}
              },
            ),

            // Hide app
            _optionTile(
              icon: Icons.visibility_off_outlined,
              label: l10n.appListHideApp,
              color: accent,
              subtitle: l10n.appListHideAppSubtitle,
              onTap: () async {
                Navigator.pop(context);
                await ref
                    .read(installedAppsProvider.notifier)
                    .hideApp(app.packageName);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.appListHiddenToast(app.displayName)),
                    backgroundColor: context.sukoonColors.surface,
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
            ),

            // Move to folder
            if (ref.read(appFolderProvider).enabled)
              _optionTile(
                icon: Icons.folder_outlined,
                label: l10n.appListMoveToFolder,
                color: accent,
                subtitle: currentCategory != null
                    ? l10n.folderName(currentCategory)
                    : l10n.appListUncategorized,
                onTap: () {
                  Navigator.pop(context);
                  _showMoveToFolderSheet(context, app, ref);
                },
              ),

            // Uninstall
            _optionTile(
              icon: Icons.delete_outline,
              label: l10n.appListUninstallApp,
              color: const Color(0xFFEF5350),
              onTap: () async {
                Navigator.pop(context);
                await _confirmUninstall(app);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionTile({
    required IconData icon,
    required String label,
    required Color color,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color.withValues(alpha: 0.65), size: 22),
      title: Text(
        label,
        style: TextStyle(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.85),
          fontSize: 15,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(
                color: (context.sukoonColors.isLight
                    ? context.sukoonColors.textSecondary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.3)),
                fontSize: 11,
              ),
            )
          : null,
      onTap: onTap,
    );
  }

  Future<void> _confirmUninstall(InstalledApp app) async {
    // Open the system uninstall dialog — do NOT remove the app from the list
    // prematurely. The user may cancel the uninstall.
    await AppSettingsService.uninstallApp(app.packageName);
  }

  // ═══════════════════════════════════════════════════════════════════
  //  BUILD — unified single-surface layout
  // ═══════════════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    super.build(context);

    final allApps = ref.watch(installedAppsProvider);
    final installedAppsNotifier = ref.read(installedAppsProvider.notifier);
    final themeColor = ref.watch(themeColorProvider);
    final accent = themeColor.color;
    final mq = MediaQuery.of(context);

    // Folder filtering
    final folderState = ref.watch(appFolderProvider);
    final folderNotifier = ref.read(appFolderProvider.notifier);
    _updateRows(allApps, folderState, installedAppsNotifier, folderNotifier);
    final filteredApps = _filtered;

    // Match the app drawer surface to the selected appearance.
    Widget overlayBg = const SizedBox.shrink();
    if (widget.isOverlay) {
      overlayBg = Positioned.fill(
        child: ColoredBox(color: context.sukoonColors.background),
      );
    }

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        _searchFocusNode.unfocus();
      },
      child: Material(
        color: Colors.transparent,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Wallpaper background (only for overlay mode)
            if (widget.isOverlay) overlayBg,

            // ── Tap-anywhere-to-dismiss (overlay mode only) ──────────────
            // Full-screen transparent detector sits behind all content.
            // Tapping empty space pops the route back to home.
            if (widget.isOverlay)
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  _searchFocusNode.unfocus();
                  Navigator.of(context).maybePop();
                },
              ),

            FadeTransition(
              opacity: _contentFade,
              child: EdgeToEdge(
                top: false,
                bottom: false,
                child: Column(
                  children: [
                    // ── Status bar spacer ──
                    SizedBox(height: math.max(mq.padding.top, 32.0)),

                    // ── Folder category pills (Top of the app list, above search) ──
                    if (folderState.enabled &&
                        _searchQuery.isEmpty &&
                        allApps.isNotEmpty)
                      _buildFolderStrip(
                        themeColor,
                        folderState,
                        folderNotifier,
                        mq,
                      ),

                    // ── Top search bar — hidden by default, shown on float tap ──
                    AnimatedSize(
                      key: const ValueKey('searchBarContainer'),
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: _searchVisible
                          ? SlideTransition(
                              position: _searchSlide,
                              child: _buildTopSearchBar(themeColor, mq),
                            )
                          : const SizedBox.shrink(),
                    ),

                    // ── App list ──
                    Expanded(
                      key: const ValueKey('appListExpanded'),
                      child: allApps.isEmpty
                          ? _buildLoadingState(accent)
                          : filteredApps.isEmpty
                          ? _buildEmptyState(accent)
                          : Stack(
                              children: [
                                AnimatedPadding(
                                  duration: const Duration(milliseconds: 200),
                                  curve: Curves.easeOutCubic,
                                  padding: EdgeInsets.only(
                                    bottom: _keyboardHeight > 0
                                        ? _keyboardHeight
                                        : 0,
                                  ),
                                  child: Builder(
                                    builder: (_) {
                                      return CustomScrollView(
                                        controller: _scrollController,
                                        physics: const BouncingScrollPhysics(
                                          parent:
                                              AlwaysScrollableScrollPhysics(),
                                        ),
                                        slivers: [
                                          // Recently installed
                                          if (_searchQuery.isEmpty)
                                            ..._buildRecentlyInstalledSection(
                                              themeColor,
                                            ),

                                          // All apps — super_sliver_list powered
                                          SliverPadding(
                                            padding:
                                                const EdgeInsetsDirectional.only(
                                                  start: 24,
                                                  end: 40,
                                                ),
                                            sliver: _buildSuperSliverAppList(
                                              filteredApps,
                                              themeColor,
                                            ),
                                          ),

                                          // ── App Settings & Support Links ──
                                          if (_searchQuery.isEmpty)
                                            SliverPadding(
                                              padding:
                                                  const EdgeInsetsDirectional.only(
                                                    start: 24,
                                                    end: 40,
                                                    top: 16,
                                                    bottom: 20,
                                                  ),
                                              sliver: SliverToBoxAdapter(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    _buildFooterButton(
                                                      context: context,
                                                      icon:
                                                          Icons.groups_rounded,
                                                      label: context
                                                          .l10n
                                                          .appListFooterCommunity,
                                                      onTap: () {
                                                        launchUrl(
                                                          Uri.parse(
                                                            'https://chat.whatsapp.com/FY0RsAPri7sENTWFtxC1GK',
                                                          ),
                                                          mode: LaunchMode
                                                              .externalApplication,
                                                        );
                                                      },
                                                      accent: accent,
                                                    ),
                                                    _buildFooterButton(
                                                      context: context,
                                                      icon: Icons
                                                          .settings_rounded,
                                                      label: context
                                                          .l10n
                                                          .settingsTitle,
                                                      onTap: () => Navigator.push(
                                                        context,
                                                        SmoothForwardRoute(
                                                          child:
                                                              const SettingsScreen(),
                                                        ),
                                                      ),
                                                      accent: accent,
                                                    ),
                                                    _buildFooterButton(
                                                      context: context,
                                                      icon: Icons
                                                          .favorite_rounded,
                                                      label: context
                                                          .l10n
                                                          .appListFooterDonate,
                                                      onTap: () =>
                                                          showDonationScreen(
                                                            context,
                                                          ),
                                                      accent: accent,
                                                    ),
                                                    _buildFooterButton(
                                                      context: context,
                                                      icon: Icons
                                                          .star_rate_rounded,
                                                      label: context
                                                          .l10n
                                                          .appListFooterRate,
                                                      onTap: () async =>
                                                          await showRateSukoonPage(
                                                            context,
                                                          ),
                                                      accent: accent,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                          // Bottom breathing room
                                          const SliverToBoxAdapter(
                                            child: SizedBox(height: 80),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),

                                // Alphabet sidebar — trailing edge only
                                if (_searchQuery.isEmpty)
                                  _buildAlphabetSidebar(
                                    filteredApps,
                                    themeColor,
                                  ),

                                // ── Floating search button ──────────────────
                                PositionedDirectional(
                                  end: 20,
                                  bottom: 24 + mq.padding.bottom,
                                  child: _buildFloatingSearchButton(accent),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState(Color accent) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              color: accent.withValues(alpha: 0.4),
              strokeWidth: 2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.appListLoadingApps,
            style: TextStyle(
              color: accent.withValues(alpha: 0.4),
              fontSize: 14,
              fontWeight: FontWeight.w300,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.5),
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(Color accent) {
    return SizedBox.expand(
      child: Center(
        child: Text(
          context.l10n.appListNoAppsFound,
          style: TextStyle(
            color: accent.withValues(alpha: 0.3),
            fontSize: 16,
            fontWeight: FontWeight.w300,
            letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.5),
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildRecentlyInstalledSection(AppThemeColor themeColor) {
    final recentApps = ref
        .read(installedAppsProvider.notifier)
        .recentlyInstalled;
    if (recentApps.isEmpty) return [];

    final accent = themeColor.color;
    return [
      SliverToBoxAdapter(
        child: GestureDetector(
          onTap: () => setState(
            () => _recentlyInstalledExpanded = !_recentlyInstalledExpanded,
          ),
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 10, 22, 4),
            child: Row(
              children: [
                Text(
                  context.l10n.appListRecentlyInstalled,
                  style: TextStyle(
                    color: accent.withValues(alpha: 0.45),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      0.8,
                    ),
                    decoration: TextDecoration.none,
                  ),
                ),
                const SizedBox(width: 6),
                AnimatedRotation(
                  turns: _recentlyInstalledExpanded ? 0.0 : 0.5,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  child: Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color: accent.withValues(alpha: 0.25),
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      if (_recentlyInstalledExpanded)
        SliverPadding(
          padding: const EdgeInsetsDirectional.only(start: 24, end: 22),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildAppItem(recentApps[index], themeColor),
              childCount: recentApps.length,
            ),
          ),
        ),
      // Minimal spacing instead of gradient divider
      const SliverToBoxAdapter(child: SizedBox(height: 8)),
    ];
  }

  /// Builds the app list using a single SuperSliverList for pixel-perfect
  /// alphabet scrolling via ListController.jumpToItem.
  Widget _buildSuperSliverAppList(
    List<InstalledApp> apps,
    AppThemeColor themeColor,
  ) {
    // Search mode: results in a rounded card container with dividers
    if (_searchQuery.isNotEmpty) {
      final accent = themeColor.color;
      return SliverToBoxAdapter(
        child: Container(
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
              width: 0.5,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              apps.length > 8 ? 8 : apps.length, // Cap visible results
              (index) {
                final app = apps[index];
                final isBlocked = ref
                    .read(appBlockRuleProvider.notifier)
                    .isAppBlocked(app.packageName);
                final itemColor = isBlocked
                    ? context.sukoonColors.textPrimary.withValues(alpha: 0.10)
                    : accent.withValues(alpha: 0.85);
                return Column(
                  children: [
                    _ScaleTapAppItem(
                      onTap: () => _launchApp(app.packageName),
                      onLongPress: () => _showAppOptions(context, app, ref),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        child: Text(
                          app.displayName,
                          style: TextStyle(
                            color: itemColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              0.1,
                            ),
                            decoration: TextDecoration.none,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    // Divider between items (not after last)
                    if (index < (apps.length > 8 ? 7 : apps.length - 1))
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Container(
                          height: 0.5,
                          color: context.sukoonColors.textPrimary.withValues(
                            alpha: 0.06,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      );
    }

    // Normal mode: a clean flat list of apps — no inline letter headers.
    // (Fast scrolling is handled by the A–Z sidebar on the right edge.)
    return SuperSliverList(
      listController: _listController,
      delegate: SliverChildBuilderDelegate((context, index) {
        return _buildAppItem(_rows[index], themeColor);
      }, childCount: _rows.length),
    );
  }

  Widget _buildFloatingSearchButton(Color accent) {
    return AnimatedOpacity(
      opacity: _searchVisible ? 0.0 : 1.0,
      duration: const Duration(milliseconds: 180),
      child: IgnorePointer(
        ignoring: _searchVisible,
        child: _GlassSearchButton(accent: accent, onTap: _showSearch),
      ),
    );
  }

  Widget _buildTopSearchBar(AppThemeColor themeColor, MediaQueryData mq) {
    final accent = themeColor.color;
    return ListenableBuilder(
      listenable: _searchFocusNode,
      builder: (context, _) {
        final isFocused = _searchFocusNode.hasFocus;
        final hasText = _searchController.text.isNotEmpty;

        return GestureDetector(
          onTap: () {
            if (!_searchFocusNode.hasFocus) {
              _searchFocusNode.requestFocus();
            }
          },
          behavior: HitTestBehavior.translucent,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Capsule search bar ──
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.06,
                    ),
                    border: Border.all(
                      color: hasText
                          ? accent.withValues(alpha: 0.35)
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: isFocused ? 0.15 : 0.08,
                            ),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          focusNode: _searchFocusNode,
                          style: TextStyle(
                            color: context.sukoonColors.textPrimary.withValues(
                              alpha: 0.90,
                            ),
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              0.3,
                            ),
                            decoration: TextDecoration.none,
                          ),
                          textInputAction: TextInputAction.search,
                          cursorColor: accent.withValues(alpha: 0.65),
                          cursorWidth: 1.2,
                          decoration: InputDecoration(
                            hintText: context.l10n.commonSearchApps,
                            hintStyle: TextStyle(
                              color: context.sukoonColors.isLight
                                  ? context.sukoonColors.textSecondary
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: isFocused ? 0.30 : 0.40,
                                    ),
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                              letterSpacing: ArabicTextUtils.safeLetterSpacing(
                                context,
                                0.3,
                              ),
                            ),
                            isDense: true,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      if (hasText)
                        GestureDetector(
                          onTap: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                              _hasAutoLaunched = false;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: (context.sukoonColors.isLight
                                  ? context.sukoonColors.textSecondary
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: 0.40,
                                    )),
                            ),
                          ),
                        )
                      else ...[
                        GestureDetector(
                          onTap: _hideSearch,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.keyboard_arrow_up_rounded,
                              size: 18,
                              color: (context.sukoonColors.isLight
                                  ? context.sukoonColors.textSecondary
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: 0.30,
                                    )),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        // ── Settings gear ──
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              SmoothForwardRoute(child: const SettingsScreen()),
                            );
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.settings_outlined,
                              size: 18,
                              color: (context.sukoonColors.isLight
                                  ? context.sukoonColors.textSecondary
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: 0.30,
                                    )),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // ── "Search on" action strip — animated appearance ──
                AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: hasText
                      ? _SearchOnStrip(query: _searchQuery, accent: accent)
                      : const SizedBox.shrink(),
                ),

                const SizedBox(height: 4),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppItem(InstalledApp app, AppThemeColor themeColor) {
    final isBlocked = ref
        .read(appBlockRuleProvider.notifier)
        .isAppBlocked(app.packageName);
    final itemColor = isBlocked
        ? (context.sukoonColors.isLight
              ? context.sukoonColors.textMuted
              : context.sukoonColors.textPrimary.withValues(alpha: 0.10))
        : context.sukoonColors.textPrimary.withValues(alpha: 0.88);

    return RepaintBoundary(
      child: _ScaleTapAppItem(
        onTap: () {
          _launchApp(app.packageName);
        },
        onLongPress: () => _showAppOptions(context, app, ref),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 2),
          child: Text(
            app.displayName,
            style: TextStyle(
              color: itemColor,
              fontSize: 16.5,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.1),
              fontWeight: FontWeight.w300,
              decoration: TextDecoration.none,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  // ── Folder pill strip ────────────────────────────────────────────
  Widget _buildFolderStrip(
    AppThemeColor themeColor,
    AppFolderState folderState,
    AppFolderNotifier folderNotifier,
    MediaQueryData mq,
  ) {
    final accent = themeColor.color;
    final folders = _activeFolders;
    final counts = _folderCounts;

    return AnimatedSize(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      child: SizedBox(
        height: 64, // taller strip — easier finger reach
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsetsDirectional.fromSTEB(
            24,
            14, // extra top padding pushes pills lower in strip
            56, // leave space for alphabet sidebar
            8,
          ),
          itemCount: folders.length + 1, // +1 for "All" pill
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            // First pill is always "All"
            if (index == 0) {
              final isActive = folderState.activeFolder == null;
              return _FolderPill(
                label: context.l10n.commonAll,
                isActive: isActive,
                accent: accent,
                onTap: () => folderNotifier.selectFolder(null),
              );
            }

            final folderName = folders[index - 1];
            final isActive = folderState.activeFolder == folderName;
            final count = counts[folderName] ?? 0;
            final isCustom = !folderNotifier.isDefaultFolder(folderName);

            return _FolderPill(
              label: context.l10n.folderName(folderName),
              isActive: isActive,
              accent: accent,
              count: count,
              onTap: () {
                folderNotifier.selectFolder(isActive ? null : folderName);
              },
              onLongPress: isCustom
                  ? () => _showFolderOptions(
                      context,
                      folderName,
                      folderNotifier,
                      accent,
                    )
                  : null,
            );
          },
        ),
      ),
    );
  }

  /// Long-press menu for custom (user-created) folders
  void _showFolderOptions(
    BuildContext context,
    String folderName,
    AppFolderNotifier notifier,
    Color accent,
  ) {
    final l10n = context.l10n;
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: context.sukoonColors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(
            top: BorderSide(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.10),
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Text(
                l10n.folderName(folderName),
                style: TextStyle(
                  color: accent.withValues(alpha: 0.9),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Divider(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
              height: 24,
            ),
            _optionTile(
              icon: Icons.edit_outlined,
              label: l10n.appListRenameFolder,
              color: accent,
              onTap: () {
                Navigator.pop(ctx);
                _showRenameFolderDialog(context, folderName, notifier, accent);
              },
            ),
            _optionTile(
              icon: Icons.delete_outline,
              label: l10n.appListDeleteFolder,
              color: const Color(0xFFEF5350),
              subtitle: l10n.appListDeleteFolderSubtitle,
              onTap: () async {
                Navigator.pop(ctx);
                await notifier.deleteFolder(folderName);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Rename dialog for custom folders
  void _showRenameFolderDialog(
    BuildContext context,
    String folderName,
    AppFolderNotifier notifier,
    Color accent,
  ) {
    final l10n = context.l10n;
    final controller = TextEditingController(text: folderName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.appListRenameFolderTitle,
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 16,
          ),
          decoration: InputDecoration(
            hintText: l10n.appListFolderNameHint,
            hintStyle: TextStyle(
              color: (context.sukoonColors.isLight
                  ? context.sukoonColors.textSecondary
                  : context.sukoonColors.textPrimary.withValues(alpha: 0.25)),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: accent.withValues(alpha: 0.25)),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: accent, width: 2),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.commonCancel,
              style: TextStyle(
                color: (context.sukoonColors.isLight
                    ? context.sukoonColors.textSecondary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.5)),
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              final newName = controller.text.trim();
              if (newName.isNotEmpty) {
                await notifier.renameFolder(folderName, newName);
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text(l10n.commonSave, style: TextStyle(color: accent)),
          ),
        ],
      ),
    );
  }

  /// Bottom sheet for choosing which folder to move an app into
  void _showMoveToFolderSheet(
    BuildContext context,
    InstalledApp app,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final notifier = ref.read(appFolderProvider.notifier);
    final themeColor = ref.read(themeColorProvider);
    final accent = themeColor.color;
    final currentFolder = notifier.getCategoryFor(app.packageName);
    final allFolders = notifier.getAllFolderNames();

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Container(
          decoration: BoxDecoration(
            color: context.sukoonColors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.10),
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: context.sukoonColors.textPrimary.withValues(
                    alpha: 0.15,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.appListMoveAppTo(app.displayName),
                        style: TextStyle(
                          color: context.sukoonColors.textPrimary.withValues(
                            alpha: 0.85,
                          ),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    // Create new folder button
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(ctx);
                        _showCreateFolderDialog(context, app, ref);
                      },
                      child: Icon(
                        Icons.add,
                        color: accent.withValues(alpha: 0.7),
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.06),
                height: 20,
              ),
              // "None / Auto" option
              ListTile(
                leading: Icon(
                  Icons.auto_awesome_outlined,
                  color: currentFolder == null
                      ? accent
                      : (context.sukoonColors.isLight
                            ? context.sukoonColors.textSecondary
                            : context.sukoonColors.textPrimary.withValues(
                                alpha: 0.3,
                              )),
                  size: 20,
                ),
                title: Text(
                  l10n.appListAutoNoOverride,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary.withValues(
                      alpha: 0.85,
                    ),
                    fontSize: 14,
                  ),
                ),
                trailing: currentFolder == null
                    ? Icon(Icons.check_rounded, color: accent, size: 18)
                    : null,
                onTap: () async {
                  await notifier.removeAppFromFolder(app.packageName);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              ),
              // All available folders
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 320),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: allFolders.length,
                  itemBuilder: (_, i) {
                    final folder = allFolders[i];
                    final isSelected = currentFolder == folder;
                    return ListTile(
                      leading: Icon(
                        Icons.folder_outlined,
                        color: isSelected
                            ? accent
                            : (context.sukoonColors.isLight
                                  ? context.sukoonColors.textSecondary
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: 0.3,
                                    )),
                        size: 20,
                      ),
                      title: Text(
                        l10n.folderName(folder),
                        style: TextStyle(
                          color: context.sukoonColors.textPrimary.withValues(
                            alpha: 0.85,
                          ),
                          fontSize: 14,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(Icons.check_rounded, color: accent, size: 18)
                          : null,
                      onTap: () async {
                        await notifier.moveAppToFolder(app.packageName, folder);
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Create a brand-new custom folder and immediately assign this app to it
  void _showCreateFolderDialog(
    BuildContext context,
    InstalledApp app,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final notifier = ref.read(appFolderProvider.notifier);
    final themeColor = ref.read(themeColorProvider);
    final accent = themeColor.color;
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.foldersNewFolderTitle,
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: TextStyle(
            color: context.sukoonColors.textPrimary,
            fontSize: 16,
          ),
          decoration: InputDecoration(
            hintText: l10n.appListNewFolderExampleHint,
            hintStyle: TextStyle(
              color: (context.sukoonColors.isLight
                  ? context.sukoonColors.textSecondary
                  : context.sukoonColors.textPrimary.withValues(alpha: 0.25)),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: accent.withValues(alpha: 0.25)),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: accent, width: 2),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.commonCancel,
              style: TextStyle(
                color: (context.sukoonColors.isLight
                    ? context.sukoonColors.textSecondary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.5)),
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                await notifier.createFolder(name);
                await notifier.moveAppToFolder(app.packageName, name);
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text(l10n.commonCreate, style: TextStyle(color: accent)),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color accent,
  }) {
    return _ScaleTapAppItem(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 2),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.88),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.88),
                fontSize: 16.5,
                letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 0.1),
                fontWeight: FontWeight.w300,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────
// _ScaleTapAppItem — Micro-interaction: scale-on-tap for app items
// ───────────────────────────────────────────────────────────────────

class _ScaleTapAppItem extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const _ScaleTapAppItem({required this.child, this.onTap, this.onLongPress});

  @override
  State<_ScaleTapAppItem> createState() => _ScaleTapAppItemState();
}

class _ScaleTapAppItemState extends State<_ScaleTapAppItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 180),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
        reverseCurve: LauncherEasing.emphasizedDecelerate,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap?.call();
      },
      onTapCancel: () => _controller.reverse(),
      onLongPress: () {
        _controller.reverse();
        widget.onLongPress?.call();
      },
      behavior: HitTestBehavior.opaque,
      child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
    );
  }
}

//  Gaussian wave push: selected letter + neighbours push LEFT with
//  a smooth bell-curve. Dynamic vertical repositioning follows
//  finger if dragged outside boundaries. Circle indicator.
// ═══════════════════════════════════════════════════════════════════

class _AlphabetSidebar extends StatefulWidget {
  final List<InstalledApp> apps;
  final bool arabicFirst;
  final Color accent;
  final ScrollController scrollController;
  final void Function(String letter, List<InstalledApp> apps) onScrollToLetter;

  const _AlphabetSidebar({
    required this.apps,
    required this.arabicFirst,
    required this.accent,
    required this.scrollController,
    required this.onScrollToLetter,
  });

  @override
  State<_AlphabetSidebar> createState() => _AlphabetSidebarState();
}

class _AlphabetSidebarState extends State<_AlphabetSidebar>
    with SingleTickerProviderStateMixin {
  static const _kLetterHeight = 20.0;
  static const _kStripWidth = 42.0;

  late AnimationController _controller;
  late Set<String> _availableLetters;
  late List<String> _stripLetters;

  final GlobalKey _columnKey = GlobalKey();

  String _selectedLetter = '';
  bool _isDragging = false;
  Offset _dragPosition = Offset.zero;
  int _selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    _buildAvailableLetters();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 50),
      vsync: this,
    );
  }

  @override
  void didUpdateWidget(covariant _AlphabetSidebar old) {
    super.didUpdateWidget(old);
    if (old.apps != widget.apps || old.arabicFirst != widget.arabicFirst) {
      _buildAvailableLetters();
    }
  }

  void _buildAvailableLetters() {
    _availableLetters = widget.apps.map(_appLetter).toSet();
    _stripLetters = AppAlphabet.sidebar(
      _availableLetters,
      arabicFirst: widget.arabicFirst,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ── Resolve to nearest available letter (data-driven) ──
  // Finds the closest letter that actually has apps, walking outward
  // from the selected position in both directions.
  String _resolveNearest(String letter) {
    if (_availableLetters.contains(letter)) return letter;
    if (_availableLetters.isEmpty) return letter;
    final idx = _stripLetters.indexOf(letter);
    // Walk outward from idx: check idx-1, idx+1, idx-2, idx+2, ...
    for (int delta = 1; delta < _stripLetters.length; delta++) {
      final before = idx - delta;
      final after = idx + delta;
      if (before >= 0 && _availableLetters.contains(_stripLetters[before])) {
        return _stripLetters[before];
      }
      if (after < _stripLetters.length &&
          _availableLetters.contains(_stripLetters[after])) {
        return _stripLetters[after];
      }
    }
    return letter;
  }

  // ── Drag handlers ──
  void _onDragStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
      _updateSelectionFromPosition(details.globalPosition);
    });
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _updateSelectionFromPosition(details.globalPosition);
  }

  void _onDragEnd(DragEndDetails details) {
    setState(() {
      _isDragging = false;
      _selectedIndex = -1;
      _selectedLetter = '';
    });
    _controller.forward(from: 0.0);
  }

  void _updateSelectionFromPosition(Offset globalPosition) {
    final RenderBox? box =
        _columnKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;

    final localPos = box.globalToLocal(globalPosition);
    final letterHeight = math.min(
      _kLetterHeight,
      box.size.height / _stripLetters.length,
    );
    if (letterHeight <= 0) return;
    final totalHeight = letterHeight * _stripLetters.length;
    final startY = (box.size.height - totalHeight) / 2;

    // Compute which letter index the finger is on — from local position
    int index = ((localPos.dy - startY) / letterHeight).floor();
    index = index.clamp(0, _stripLetters.length - 1);

    // Map index → letter, then resolve to nearest letter that has apps
    final rawLetter = _stripLetters[index];
    final resolved = _resolveNearest(rawLetter);
    final prevLetter = _selectedLetter;

    setState(() {
      _dragPosition = globalPosition;
      _selectedLetter = resolved;
      _selectedIndex = _stripLetters.indexOf(resolved);
    });

    // Only fire scroll + haptic when letter actually changes
    if (resolved != prevLetter) {
      widget.onScrollToLetter(resolved, widget.apps);
    }
  }

  // ── Gaussian bell-curve offset (pushes inward from trailing edge) ──
  double _calculateOffset(BuildContext context, int index) {
    if (!_isDragging || _selectedIndex == -1) return 0.0;

    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final distance = (index - _selectedIndex).abs();
    final edgeDist = isRtl
        ? _dragPosition.dx
        : (screenWidth - _dragPosition.dx);

    final maxOffset = (edgeDist + 60).clamp(0.0, screenWidth - 100);

    // Gaussian bell: divisor controls curve width
    final divisor = (edgeDist / 4.0) + 12.0;
    final gaussian = math.exp(-(math.pow(distance, 2) / divisor));
    final offset = maxOffset * gaussian;

    return isRtl ? offset : -offset;
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenH = mq.size.height;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return PositionedDirectional(
      end: 0,
      top: 0,
      bottom: 0,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (details) {
          _updateSelectionFromPosition(details.globalPosition);
          setState(() => _selectedLetter = '');
        },
        onVerticalDragStart: _onDragStart,
        onVerticalDragUpdate: _onDragUpdate,
        onVerticalDragEnd: _onDragEnd,
        child: Container(
          width: _kStripWidth,
          height: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.transparent),
          ),
          child: Stack(
            alignment: AlignmentDirectional.centerEnd,
            clipBehavior: Clip.none,
            children: [
              // Letter column — AnimatedPositionedDirectional for dynamic vertical shift
              AnimatedPositionedDirectional(
                duration: const Duration(milliseconds: 50),
                end: 0,
                top: 0,
                bottom: 0,
                child: Column(
                  key: _columnKey,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_stripLetters.length, (index) {
                    final letter = _stripLetters[index];
                    final isSelected = letter == _selectedLetter && _isDragging;
                    final hasApps = _availableLetters.contains(letter);

                    // Opacity: selected = bright, nearby = moderate, far = dim
                    double alpha;
                    if (isSelected) {
                      alpha = 1.0;
                    } else if (_isDragging) {
                      final dist = (_selectedIndex - index).abs();
                      alpha = (0.15 + 0.40 * math.exp(-dist * 0.4)).clamp(
                        0.0,
                        1.0,
                      );
                    } else {
                      alpha = hasApps ? 0.45 : 0.18;
                    }

                    return Flexible(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 50),
                        width: _kStripWidth,
                        height: _kLetterHeight,
                        padding: const EdgeInsetsDirectional.only(end: 10),
                        transform: Matrix4.translationValues(
                          _calculateOffset(context, index),
                          0,
                          0,
                        ),
                        child: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Text(
                            letter,
                            style: TextStyle(
                              fontSize: isSelected
                                  ? 18
                                  : (_stripLetters.length > 30 ? 9.5 : 11),
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              color: isSelected
                                  ? widget.accent
                                  : context.sukoonColors.isLight && hasApps
                                  ? context.sukoonColors.textSecondary
                                  : context.sukoonColors.textPrimary.withValues(
                                      alpha: alpha,
                                    ),
                              height: isRtl ? 1.25 : 1.0,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // ── Floating circle indicator ──
              if (_isDragging && _selectedIndex != -1)
                PositionedDirectional(
                  end: 30 + _calculateOffset(context, _selectedIndex).abs(),
                  top: (_dragPosition.dy - 25 - mq.padding.top - 70).clamp(
                    0.0,
                    screenH - 100,
                  ),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: widget.accent.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: widget.accent.withValues(alpha: 0.50),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.accent.withValues(alpha: 0.10),
                          blurRadius: 14,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Directionality(
                        textDirection: isRtl
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        child: Text(
                          _selectedLetter,
                          style: TextStyle(
                            color: widget.accent,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            height: isRtl ? 1.25 : 1.0,
                            decoration: TextDecoration.none,
                          ),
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
  }
}

// ═══════════════════════════════════════════════════════════════════════
String _appLetter(InstalledApp app) => AppAlphabet.letter(app.displayName);

// _GlassSearchButton — flat minimalist FAB, no glow, no gradient
// ═══════════════════════════════════════════════════════════════════════

class _GlassSearchButton extends StatefulWidget {
  final Color accent;
  final VoidCallback onTap;
  const _GlassSearchButton({required this.accent, required this.onTap});

  @override
  State<_GlassSearchButton> createState() => _GlassSearchButtonState();
}

class _GlassSearchButtonState extends State<_GlassSearchButton> {
  bool _pressed = false;

  void _setPressed(bool v) {
    if (_pressed != v) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    const size = 56.0; // bigger tap target

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) {
        _setPressed(false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.90 : 1.0,
        duration: Duration(milliseconds: _pressed ? 80 : 260),
        curve: _pressed ? Curves.easeOut : Curves.easeOutBack,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.sukoonColors.textPrimary.withValues(
              alpha: _pressed ? 0.12 : 0.08,
            ),
            border: Border.all(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.18),
              width: 1,
            ),
          ),
          child: Center(
            child: Icon(
              Icons.search_rounded,
              size: 28, // larger icon
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.80),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// _FolderPill — Minimalist pill chip for the folder category strip
// ═══════════════════════════════════════════════════════════════════════

class _FolderPill extends StatefulWidget {
  final String label;
  final bool isActive;
  final Color accent;
  final int count;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _FolderPill({
    required this.label,
    required this.isActive,
    required this.accent,
    required this.onTap,
    this.count = 0,
    this.onLongPress,
  });

  @override
  State<_FolderPill> createState() => _FolderPillState();
}

class _FolderPillState extends State<_FolderPill>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      duration: const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnim = Tween<double>(
      begin: 1.0,
      end: 0.94,
    ).animate(CurvedAnimation(parent: _pressCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.isActive;

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressCtrl.reverse(),
      onLongPress: widget.onLongPress,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            // Active: soft accent fill; Inactive: very subtle frosted
            color: isActive
                ? context.sukoonColors.textPrimary.withValues(alpha: 0.12)
                : Colors.transparent,
            border: Border.all(
              color: isActive
                  ? (context.sukoonColors.isLight
                        ? context.sukoonColors.textSecondary
                        : context.sukoonColors.textPrimary.withValues(
                            alpha: 0.25,
                          ))
                  : context.sukoonColors.textPrimary.withValues(alpha: 0.12),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: TextStyle(
                color: isActive
                    ? context.sukoonColors.textPrimary
                    : (context.sukoonColors.isLight
                          ? context.sukoonColors.textSecondary
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.45,
                            )),
                fontSize: 12.5,
                fontWeight: isActive ? FontWeight.w500 : FontWeight.w300,
                letterSpacing: 0.3,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// _SearchOnStrip — "Search on" action pills (Web, Contacts, Map, Call)
// Appears below the search bar when the user types a query.
// Staggered scale+fade animation for each pill.
// ═══════════════════════════════════════════════════════════════════════

class _SearchOnStrip extends StatefulWidget {
  final String query;
  final Color accent;

  const _SearchOnStrip({required this.query, required this.accent});

  @override
  State<_SearchOnStrip> createState() => _SearchOnStripState();
}

class _SearchOnStripState extends State<_SearchOnStrip>
    with SingleTickerProviderStateMixin {
  late AnimationController _staggerCtrl;

  @override
  void initState() {
    super.initState();
    _staggerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    )..forward();
  }

  @override
  void dispose() {
    _staggerCtrl.dispose();
    super.dispose();
  }

  void _handleAction(String actionKey) {
    final q = Uri.encodeComponent(widget.query);
    switch (actionKey) {
      case 'web':
        launchUrl(
          Uri.parse('https://www.google.com/search?q=$q'),
          mode: LaunchMode.externalApplication,
        );
        break;
      case 'contacts':
        launchUrl(
          Uri.parse('content://com.android.contacts/contacts'),
          mode: LaunchMode.externalApplication,
        );
        break;
      case 'map':
        launchUrl(
          Uri.parse('geo:0,0?q=$q'),
          mode: LaunchMode.externalApplication,
        );
        break;
      case 'call':
        launchUrl(
          Uri.parse('tel:${widget.query}'),
          mode: LaunchMode.externalApplication,
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    final l10n = context.l10n;
    final actions = [
      (key: 'web', icon: Icons.language_rounded, label: l10n.searchOnWeb),
      (
        key: 'contacts',
        icon: Icons.contacts_outlined,
        label: l10n.searchOnContacts,
      ),
      (key: 'map', icon: Icons.map_outlined, label: l10n.searchOnMap),
      (key: 'call', icon: Icons.call_outlined, label: l10n.searchOnCall),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // "✦ Search on" label
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  size: 13,
                  color: accent.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.searchOnTitle,
                  style: TextStyle(
                    color: (context.sukoonColors.isLight
                        ? context.sukoonColors.textSecondary
                        : context.sukoonColors.textPrimary.withValues(
                            alpha: 0.40,
                          )),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: ArabicTextUtils.safeLetterSpacing(
                      context,
                      0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Action pills row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(actions.length, (i) {
              final action = actions[i];
              // Stagger: each pill starts after 50ms × index
              final begin = (i * 0.15).clamp(0.0, 0.6);
              final end = (begin + 0.5).clamp(0.0, 1.0);
              final animation = CurvedAnimation(
                parent: _staggerCtrl,
                curve: Interval(begin, end, curve: Curves.easeOutBack),
              );

              return AnimatedBuilder(
                animation: animation,
                builder: (context, child) => Transform.scale(
                  scale: 0.6 + (0.4 * animation.value),
                  child: Opacity(
                    opacity: animation.value.clamp(0.0, 1.0).toDouble(),
                    child: child,
                  ),
                ),
                child: _SearchActionPill(
                  icon: action.icon,
                  label: action.label,
                  accent: accent,
                  onTap: () => _handleAction(action.key),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// _SearchActionPill — Individual action pill with scale-on-tap
// ═══════════════════════════════════════════════════════════════════════

class _SearchActionPill extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final VoidCallback onTap;

  const _SearchActionPill({
    required this.icon,
    required this.label,
    required this.accent,
    required this.onTap,
  });

  @override
  State<_SearchActionPill> createState() => _SearchActionPillState();
}

class _SearchActionPillState extends State<_SearchActionPill>
    with SingleTickerProviderStateMixin {
  late AnimationController _tapCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _tapCtrl = AnimationController(
      duration: const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnim = Tween<double>(
      begin: 1.0,
      end: 0.92,
    ).animate(CurvedAnimation(parent: _tapCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _tapCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;

    return GestureDetector(
      onTapDown: (_) => _tapCtrl.forward(),
      onTapUp: (_) {
        _tapCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _tapCtrl.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: accent.withValues(alpha: 0.10),
            border: Border.all(color: accent.withValues(alpha: 0.30), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 15,
                color: accent.withValues(alpha: 0.75),
              ),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: TextStyle(
                  color: accent.withValues(alpha: 0.85),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
