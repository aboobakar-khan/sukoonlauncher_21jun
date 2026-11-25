import '../theme/app_palette.dart';
import 'package:sukoon_launcher/widgets/religious_content_notice.dart';
import '../features/quran/providers/quran_provider.dart';
import '../l10n/dashboard_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/saved_verses_provider.dart';
import '../providers/arabic_font_provider.dart';
import '../providers/theme_provider.dart';
import '../features/quran/widgets/tafseer_bottom_sheet.dart';
import '../widgets/swipe_back_wrapper.dart';

/// Saved Verses Screen — displays bookmarked verses from "Verse of the Moment"
class SavedVersesScreen extends ConsumerWidget {
  const SavedVersesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verses = ref.watch(savedVersesProvider);
    final arabicFont = ref.watch(arabicFontProvider);
    final accent = ref.watch(themeColorProvider).color;

    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: context.sukoonColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context, accent, verses.length),
              Expanded(
                child: verses.isEmpty
                    ? _buildEmptyState(context, accent)
                    : ListView.builder(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          20,
                          8,
                          20,
                          40,
                        ),
                        physics: BouncingScrollPhysics(),
                        itemCount: verses.length,
                        itemBuilder: (context, index) => _buildVerseCard(
                          context,
                          ref,
                          verses[index],
                          arabicFont,
                          accent,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Color accent, int count) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(20, 16, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.7),
                size: 18,
              ),
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.dashboardSavedVerses,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing:
                        Localizations.localeOf(context).languageCode == 'ar'
                        ? 0
                        : -0.3,
                  ),
                ),
                if (count > 0)
                  Text(
                    context.l10n.dashboardSavedVersesCount(count),
                    style: TextStyle(
                      color: context.sukoonColors.textPrimary.withValues(alpha: 0.3),
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          Icon(
            Icons.bookmark_rounded,
            color: accent.withValues(alpha: 0.5),
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, Color accent) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.bookmark_border_rounded,
            color: accent.withValues(alpha: 0.2),
            size: 48,
          ),
          SizedBox(height: 14),
          Text(
            context.l10n.dashboardNoSavedVerses,
            style: TextStyle(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.5),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6),
          Text(
            context.l10n.dashboardBookmarkHint,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.sukoonColors.textPrimary.withValues(alpha: 0.25),
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerseCard(
    BuildContext context,
    WidgetRef ref,
    SavedVerse verse,
    dynamic arabicFont,
    Color accent,
  ) {
    var displaySurahName = verse.surahName;
    if (Localizations.localeOf(context).languageCode == 'ar') {
      final surahs = ref.watch(surahsProvider).valueOrNull;
      if (surahs != null) {
        for (final surah in surahs) {
          if (surah.id == verse.surahId) {
            displaySurahName = surah.name;
            break;
          }
        }
      }
    }
    return Dismissible(
      key: ValueKey(verse.key),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        ref.read(savedVersesProvider.notifier).removeVerse(verse.key);
      },
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: EdgeInsetsDirectional.only(end: 24),
        margin: EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          Icons.delete_outline_rounded,
          color: Colors.red.withValues(alpha: 0.6),
          size: 22,
        ),
      ),
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.sukoonColors.textPrimary.withValues(alpha: 0.025),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withValues(alpha: 0.08)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Arabic text
            Text(
              verse.arabic,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: context.sukoonColors.textPrimary.withValues(alpha: 0.9),
                fontSize: 20,
                height: 1.85,
                fontFamily: arabicFont.fontFamily,
              ),
            ),
            if (Localizations.localeOf(context).languageCode != 'ar' &&
                verse.translation.isNotEmpty) ...[
              SizedBox(height: 10),
              ReligiousContentNotice.source(
                color: context.sukoonColors.textSecondary,
                child: Text(
                  verse.translation,
                  style: TextStyle(
                    color: context.sukoonColors.textPrimary.withValues(alpha: 0.45),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ],
            SizedBox(height: 12),
            // Footer
            Row(
              children: [
                Text(
                  '$displaySurahName ${MaterialLocalizations.of(context).formatDecimal(verse.verseNumber)}',
                  style: TextStyle(
                    color: accent.withValues(alpha: 0.5),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () {
                    TafseerBottomSheet.show(
                      context,
                      surahId: verse.surahId,
                      ayahId: verse.verseNumber,
                      surahName: displaySurahName,
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          size: 12,
                          color: accent.withValues(alpha: 0.6),
                        ),
                        SizedBox(width: 4),
                        Text(
                          context.l10n.dashboardTafseer,
                          style: TextStyle(
                            color: accent.withValues(alpha: 0.6),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
