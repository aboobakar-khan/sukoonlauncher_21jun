import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/theme_provider.dart';
import '../providers/swipe_gesture_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../utils/arabic_text_utils.dart';

Future<void> showSwipeActionPicker(
  BuildContext context,
  WidgetRef ref, {
  required String direction,
  required SwipeAction current,
  required void Function(SwipeAction, {String? appPackage}) onSelect,
}) async {
  final gold = ref.read(themeColorProvider).color;
  final l10n = context.l10n;
  final route = ModalBottomSheetRoute<SwipeAction>(
    backgroundColor: context.sukoonColors.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      final bottomPad =
          MediaQuery.of(ctx).viewInsets.bottom +
          MediaQuery.of(ctx).padding.bottom +
          16;
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 24, 20, bottomPad),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Text(
              direction,
              style: TextStyle(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.85),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.swipeChooseActionSubtitle(direction),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: (context.sukoonColors.isLight
                    ? context.sukoonColors.textSecondary
                    : context.sukoonColors.textPrimary.withValues(alpha: 0.35)),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 20),
            // Options
            ...SwipeAction.values.map((action) {
              final selected = action == current;
              return GestureDetector(
                onTap: () {
                  Navigator.pop(ctx, action);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? gold.withValues(alpha: 0.12)
                        : context.sukoonColors.textPrimary.withValues(
                            alpha: 0.03,
                          ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected
                          ? gold.withValues(alpha: 0.35)
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.05,
                            ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: selected
                              ? gold.withValues(alpha: 0.12)
                              : context.sukoonColors.textPrimary.withValues(
                                  alpha: 0.04,
                                ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          action.icon,
                          size: 18,
                          color: selected
                              ? gold
                              : (context.sukoonColors.isLight
                                    ? context.sukoonColors.textSecondary
                                    : context.sukoonColors.textPrimary
                                          .withValues(alpha: 0.55)),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.swipeActionLabel(action),
                              style: TextStyle(
                                color: selected
                                    ? gold
                                    : context.sukoonColors.textPrimary
                                          .withValues(alpha: 0.8),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.swipeActionDescription(action),
                              style: TextStyle(
                                color: (context.sukoonColors.isLight
                                    ? context.sukoonColors.textSecondary
                                    : context.sukoonColors.textPrimary
                                          .withValues(alpha: 0.35)),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (selected)
                        Icon(
                          Icons.check_circle_rounded,
                          color: gold.withValues(alpha: 0.8),
                          size: 20,
                        ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      );
    },
  );
  final action = await Navigator.of(context).push(route);
  // Remove the picker before the callback can open another route or app.
  await route.completed;
  if (!context.mounted || action == null) return;
  if (action == SwipeAction.openApp) {
    final package = await _showAppPickerForSwipe(context, ref);
    if (!context.mounted || package == null) return;
    onSelect(action, appPackage: package);
  } else {
    onSelect(action);
  }
}

Future<String?> _showAppPickerForSwipe(
  BuildContext context,
  WidgetRef ref,
) async {
  final allApps = ref.read(visibleInstalledAppsProvider);
  final searchController = TextEditingController();
  final l10n = context.l10n;

  final route = ModalBottomSheetRoute<String>(
    backgroundColor: context.sukoonColors.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setState) {
          final query = ArabicTextUtils.normalizeForSearch(
            searchController.text,
          );
          final filtered = query.isEmpty
              ? allApps
              : allApps
                    .where(
                      (a) =>
                          ArabicTextUtils.normalizeForSearch(
                            a.appName,
                          ).contains(query) ||
                          ArabicTextUtils.normalizeForSearch(
                            a.displayName,
                          ).contains(query),
                    )
                    .toList();

          return DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.4,
            maxChildSize: 0.85,
            expand: false,
            builder: (_, scrollController) => Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                children: [
                  // Title
                  Text(
                    l10n.settingsChooseAppTitle,
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.85,
                      ),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.settingsChooseAppSwipeSubtitle,
                    style: TextStyle(
                      color: (context.sukoonColors.isLight
                          ? context.sukoonColors.textSecondary
                          : context.sukoonColors.textPrimary.withValues(
                              alpha: 0.35,
                            )),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Search field
                  TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.85,
                      ),
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.commonSearchApps,
                      hintStyle: TextStyle(
                        color: (context.sukoonColors.isLight
                            ? context.sukoonColors.textSecondary
                            : context.sukoonColors.textPrimary.withValues(
                                alpha: 0.25,
                              )),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: (context.sukoonColors.isLight
                            ? context.sukoonColors.textSecondary
                            : context.sukoonColors.textPrimary.withValues(
                                alpha: 0.3,
                              )),
                        size: 20,
                      ),
                      filled: true,
                      fillColor: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.05,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // App list
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: filtered.length,
                      itemBuilder: (_, i) {
                        final app = filtered[i];
                        return GestureDetector(
                          onTap: () {
                            Navigator.pop(ctx, app.packageName);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 13,
                            ),
                            decoration: BoxDecoration(
                              color: context.sukoonColors.textPrimary
                                  .withValues(alpha: 0.03),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.app_shortcut_rounded,
                                  size: 18,
                                  color: (context.sukoonColors.isLight
                                      ? context.sukoonColors.textSecondary
                                      : context.sukoonColors.textPrimary
                                            .withValues(alpha: 0.5)),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    app.appName,
                                    style: TextStyle(
                                      color: context.sukoonColors.textPrimary
                                          .withValues(alpha: 0.85),
                                      fontSize: 14,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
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
            ),
          );
        },
      );
    },
  );
  final package = await Navigator.of(context).push(route);
  await route.completed;
  searchController.dispose();
  return package;
}
