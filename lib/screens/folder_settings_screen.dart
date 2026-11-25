import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/app_folder_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/app_category_utils.dart';
import '../utils/arabic_text_utils.dart';
import 'folder_detail_screen.dart';

class FolderSettingsScreen extends ConsumerWidget {
  const FolderSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folderState = ref.watch(appFolderProvider);
    final themeColor = ref.watch(themeColorProvider);
    final accent = themeColor.color;

    return Scaffold(
      backgroundColor: context.sukoonColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.05,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.9,
                        ),
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    context.l10n.settingsAppFolders,
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary.withValues(
                        alpha: 0.95,
                      ),
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      letterSpacing: ArabicTextUtils.safeLetterSpacing(
                        context,
                        -0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── Settings List ──
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: context.sukoonColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: context.sukoonColors.textPrimary.withValues(
                          alpha: 0.05,
                        ),
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        value: folderState.enabled,
                        onChanged: (val) {
                          ref.read(appFolderProvider.notifier).toggleFeature();
                        },
                        activeThumbColor: accent,
                        activeTrackColor: accent.withValues(alpha: 0.2),
                        inactiveThumbColor: context.sukoonColors.textPrimary
                            .withValues(alpha: 0.4),
                        inactiveTrackColor: context.sukoonColors.textPrimary
                            .withValues(alpha: 0.1),
                        title: Text(
                          context.l10n.foldersEnableTitle,
                          style: TextStyle(
                            color: context.sukoonColors.textPrimary.withValues(
                              alpha: 0.9,
                            ),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            context.l10n.foldersEnableDesc,
                            style: TextStyle(
                              color: context.sukoonColors.textMuted,
                              fontSize: 13,
                              height: 1.3,
                            ),
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (folderState.enabled) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Text(
                        context.l10n.foldersAutoCategorizeNote,
                        style: TextStyle(
                          color: context.sukoonColors.textMuted,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.l10n.foldersYourFoldersHeader,
                          style: TextStyle(
                            color: context.sukoonColors.textMuted,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              1.2,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () =>
                              _showCreateFolderDialog(context, ref, accent),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.add_rounded,
                                  size: 14,
                                  color: accent,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  context.l10n.foldersNewButton,
                                  style: TextStyle(
                                    color: accent,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...AppCategories.defaultNames.map(
                      (folder) => _buildFolderTile(
                        context,
                        folder,
                        isDefault: true,
                        accent: accent,
                      ),
                    ),
                    ...folderState.customFolders.map(
                      (folder) => _buildFolderTile(
                        context,
                        folder,
                        isDefault: false,
                        accent: accent,
                        ref: ref,
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFolderTile(
    BuildContext context,
    String folderName, {
    required bool isDefault,
    required Color accent,
    WidgetRef? ref,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: context.sukoonColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.03),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        title: Text(
          context.l10n.folderName(folderName),
          style: TextStyle(
            color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        subtitle: isDefault
            ? Text(
                context.l10n.foldersDefaultCategory,
                style: TextStyle(
                  color: context.sukoonColors.textMuted,
                  fontSize: 12,
                ),
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isDefault)
              IconButton(
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red.withValues(alpha: 0.7),
                  size: 20,
                ),
                onPressed: () {
                  ref
                      ?.read(appFolderProvider.notifier)
                      .deleteFolder(folderName);
                },
              ),
            Icon(
              Icons.chevron_right_rounded,
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.2),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FolderDetailScreen(folderName: folderName),
            ),
          );
        },
      ),
    );
  }

  void _showCreateFolderDialog(
    BuildContext context,
    WidgetRef ref,
    Color accent,
  ) {
    final ctrl = TextEditingController();
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.sukoonColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.foldersNewFolderTitle,
          style: TextStyle(color: context.sukoonColors.textPrimary),
        ),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: TextStyle(color: context.sukoonColors.textPrimary),
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: l10n.foldersNameHint,
            hintStyle: TextStyle(color: context.sukoonColors.textMuted),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.2),
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: accent),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.commonCancel,
              style: TextStyle(color: context.sukoonColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                ref
                    .read(appFolderProvider.notifier)
                    .createFolder(ctrl.text.trim());
              }
              Navigator.pop(ctx);
            },
            child: Text(
              l10n.commonCreate,
              style: TextStyle(color: accent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
