import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../providers/app_folder_provider.dart';
import '../providers/installed_apps_provider.dart';
import '../providers/theme_provider.dart';

/// A live folder view for a home favorite. The caller owns app launching so
/// the same blocker and timer checks apply as for an individual favorite.
class FavoriteFolderSheet extends ConsumerWidget {
  const FavoriteFolderSheet({
    super.key,
    required this.folderName,
    required this.onLaunchApp,
  });

  final String folderName;
  final ValueChanged<String> onLaunchApp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(appFolderProvider);
    final folders = ref.read(appFolderProvider.notifier);
    final colors = context.sukoonColors;
    final folderExists = folders.getAllFolderNames().contains(folderName);
    final apps =
        ref.watch(visibleInstalledAppsProvider).where((app) {
          return folderExists &&
              folders.getCategoryFor(app.packageName) == folderName;
        }).toList()..sort(
          (a, b) => a.displayName.toLowerCase().compareTo(
            b.displayName.toLowerCase(),
          ),
        );

    return SafeArea(
      top: false,
      child: FractionallySizedBox(
        heightFactor: 0.65,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 12, 8),
              child: Row(
                children: [
                  Icon(Icons.folder_outlined, color: colors.accent, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.folderName(folderName),
                          style: Theme.of(context).textTheme.titleLarge,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          context.l10n.favoritesFolderAppCount(apps.length),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.commonClose,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: apps.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          context.l10n.favoritesEmptyFolder,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: colors.textSecondary),
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: apps.length,
                      itemBuilder: (context, index) {
                        final app = apps[index];
                        return ListTile(
                          key: ValueKey(
                            'favorite-folder-app-${app.packageName}',
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 4,
                          ),
                          title: Text(
                            app.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.chevron_left_rounded
                                : Icons.chevron_right_rounded,
                            size: 20,
                          ),
                          onTap: () {
                            Navigator.of(context).pop();
                            onLaunchApp(app.packageName);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
