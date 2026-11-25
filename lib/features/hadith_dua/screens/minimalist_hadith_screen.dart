import '../../../theme/app_palette.dart';
import 'package:sukoon_launcher/widgets/religious_content_notice.dart';
import '../../../l10n/l10n.dart';
import '../../islamic_library/library_localizations.dart';
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../providers/hadith_dua_provider.dart';
import '../services/hadith_dua_service.dart';
import '../models/hadith_dua_models.dart';
import '../../../providers/islamic_theme_provider.dart';
import '../../../utils/hive_box_manager.dart';
import '../../../services/offline_content_manager.dart';

// ═══════════════════════════════════════════════════════════════════════
//  READ TRACKING
// ═══════════════════════════════════════════════════════════════════════

final readHadithsProvider =
    StateNotifierProvider<ReadHadithsNotifier, Set<String>>((ref) {
      return ReadHadithsNotifier();
    });

class ReadHadithsNotifier extends StateNotifier<Set<String>> {
  static const String _boxName = 'read_hadiths';
  Box<String>? _box;

  ReadHadithsNotifier() : super({}) {
    _init();
  }

  Future<void> _init() async {
    _box = await HiveBoxManager.get<String>(_boxName);
    final saved = _box?.get('read_list');
    if (saved != null) {
      state = saved.split(',').where((s) => s.isNotEmpty).toSet();
    }
  }

  String _getKey(Hadith hadith) =>
      '${hadith.collection}_${hadith.hadithNumber}';
  bool isRead(Hadith hadith) => state.contains(_getKey(hadith));

  void toggleRead(Hadith hadith) {
    final key = _getKey(hadith);
    if (state.contains(key)) {
      state = Set.from(state)..remove(key);
    } else {
      state = Set.from(state)..add(key);
    }
    _save();
  }

  void markAsRead(Hadith hadith) {
    final key = _getKey(hadith);
    if (!state.contains(key)) {
      state = Set.from(state)..add(key);
      _save();
    }
  }

  Future<void> _save() async {
    await _box?.put('read_list', state.join(','));
  }

  int get readCount => state.length;
}

// ═══════════════════════════════════════════════════════════════════════
//  NAVIGATION STATE — Progressive Disclosure
//  Depth 0 = Book Library    →  user picks a collection
//  Depth 1 = Chapter List    →  user picks a chapter / kitab
//  Depth 2 = Hadith List     →  user reads hadiths
// ═══════════════════════════════════════════════════════════════════════

final hadithNavDepthProvider = StateProvider<int>((ref) => 0);
final selectedChapterProvider = StateProvider<HadithChapter?>((ref) => null);
final hadithPageProvider = StateProvider<int>((ref) => 1);
const int _pageSize = 20;

// ── Providers ──

/// Full HadithChapter objects for the selected book
final bookChaptersProvider = FutureProvider<List<HadithChapter>>((ref) async {
  final service = ref.read(hadithDuaServiceProvider);
  final collectionId = ref.watch(selectedCollectionProvider);
  final collection = HadithCollection.fromId(collectionId);
  final offlineManager = ref.read(offlineContentProvider.notifier);

  final cached = await offlineManager.getCachedChapters(collection.bookSlug);
  if (cached.isNotEmpty) return cached;
  final chapters = await service.getChapters(collection);
  if (chapters.isNotEmpty) {
    try {
      await offlineManager.saveChapters(collection.bookSlug, chapters);
    } catch (e) {
      debugPrint('Failed to cache chapters for ${collection.bookSlug}: $e');
    }
  }
  return chapters;
});

final _remotePageProvider = StateProvider.autoDispose<int>((ref) {
  ref.watch(selectedCollectionProvider);
  ref.watch(selectedChapterProvider);
  ref.watch(hadithLanguageProvider);
  return 1;
});

/// Read the downloaded book or fetch online pages as the reader asks for more.
final chapterHadithsProvider = FutureProvider.autoDispose<HadithListing>((
  ref,
) async {
  final service = ref.read(hadithDuaServiceProvider);
  final offlineManager = ref.read(offlineContentProvider.notifier);
  final collectionId = ref.watch(selectedCollectionProvider);
  final chapter = ref.watch(selectedChapterProvider);
  final language = ref.watch(hadithLanguageProvider);
  final pages = ref.watch(_remotePageProvider);
  await offlineManager.ready;

  Future<List<Hadith>> cachedChapter() => offlineManager.getCachedHadiths(
    collectionId: collectionId,
    chapterNumber: chapter?.chapterNumber,
  );

  if (offlineManager.isCollectionDownloaded(collectionId)) {
    final cached = await cachedChapter();
    if (cached.isNotEmpty) return HadithListing(cached);
  }
  final listing = await service.fetchHadithListing(
    HadithCollection.fromId(collectionId),
    chapterId: chapter?.chapterNumber,
    maxPages: pages,
    language: language.code,
  );
  if (listing.pagesLoaded == 0) {
    return HadithListing(await cachedChapter(), pagesLoaded: 0, hasMore: true);
  }
  return listing;
});

// ═══════════════════════════════════════════════════════════════════════
//  MAIN SCREEN — orchestrates the 3 navigation depths
// ═══════════════════════════════════════════════════════════════════════

class MinimalistHadithScreen extends ConsumerWidget {
  const MinimalistHadithScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final depth = ref.watch(hadithNavDepthProvider);
    final tc = IslamicThemeColors.fromPalette(context.sukoonColors);

    return PopScope(
      // canPop = true only when already at depth 0 (let the route pop back to Islamic Hub)
      canPop: depth == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return; // depth == 0, route already popped
        // Step back one depth
        if (depth == 2) {
          ref.read(hadithNavDepthProvider.notifier).state = 1;
        } else if (depth == 1) {
          ref.read(hadithNavDepthProvider.notifier).state = 0;
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.08, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: KeyedSubtree(
            key: ValueKey(depth),
            child: switch (depth) {
              0 => _BookLibrary(tc: tc),
              1 => _ChapterList(tc: tc),
              2 => _HadithListView(tc: tc),
              _ => _BookLibrary(tc: tc),
            },
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
//  DEPTH 0 — BOOK LIBRARY  (the home view — collection cards)
// ═══════════════════════════════════════════════════════════════════════

class _BookLibrary extends ConsumerWidget {
  final IslamicThemeColors tc;
  const _BookLibrary({required this.tc});

  static const _bookDescs = {
    'bukhari': 'The most authentic collection',
    'muslim': 'Second most authentic collection',
    'abudawud': 'Focused on jurisprudence',
    'tirmidhi': 'Jurisprudence & commentary',
    'nasai': 'Strict authentication criteria',
    'ibnmajah': 'Comprehensive legal traditions',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final readCount = ref.watch(
      readHadithsProvider.select((items) => items.length),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 40),
      children: [
        // ── Daily Hadith (hero) ──
        _DailyHadithCard(tc: tc),

        const SizedBox(height: 22),

        // ── Section header ──
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
          child: Row(
            children: [
              Text(
                context.l10n.islamicHubHadithSubtitle,
                style: TextStyle(
                  color: tc.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
              const Spacer(),
              if (readCount > 0)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: tc.green.withValues(alpha: 0.7),
                      size: 13,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      context.l10n.libraryReadCount(readCount),
                      style: TextStyle(
                        color: tc.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),

        // ── Book list ──
        ...HadithCollection.collections.map(
          (c) => _BookCard(
            collection: c,
            description: _bookDescs[c.id] ?? '',
            tc: tc,
            onTap: () {
              ref.read(selectedCollectionProvider.notifier).state = c.id;
              ref.read(selectedChapterProvider.notifier).state = null;
              ref.read(hadithPageProvider.notifier).state = 1;
              ref.read(hadithNavDepthProvider.notifier).state = 1;
            },
          ),
        ),
      ],
    );
  }
}

// ── Daily Hadith highlight card ──

class _DailyHadithCard extends ConsumerWidget {
  final IslamicThemeColors tc;
  const _DailyHadithCard({required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyAsync = ref.watch(dailyHadithProvider);

    return dailyAsync.when(
      data: (hadith) {
        if (hadith == null) return const SizedBox.shrink();
        return _Pressable(
          onTap: () {
            ref.read(readHadithsProvider.notifier).markAsRead(hadith);
            ref.read(offlineContentProvider.notifier).cacheSingleHadith(hadith);
            showHadithGlassModal(context, hadith, [hadith]);
          },
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: tc.surface.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: tc.border.withValues(alpha: 0.6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: tc.accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        context.l10n.prayerAnalyticsTodayUpper,
                        style: TextStyle(
                          color: tc.accent,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      context.l10n.libraryLabel(hadith.collection),
                      style: TextStyle(
                        color: tc.textTertiary,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ReligiousContentNotice.source(
                  color: tc.textSecondary,
                  child: Text(
                    libraryHadithText(context, hadith.text, hadith.arabicText),
                    style: TextStyle(
                      color: tc.text,
                      fontSize: 14.5,
                      height: 1.6,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (hadith.extractedNarrator != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    '— ${hadith.extractedNarrator}',
                    style: TextStyle(
                      color: tc.textSecondary,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
      loading: () => Container(
        height: 120,
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              color: tc.accent.withValues(alpha: 0.5),
            ),
          ),
        ),
      ),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

// ── Book Card ──

class _BookCard extends ConsumerWidget {
  final HadithCollection collection;
  final String description;
  final IslamicThemeColors tc;
  final VoidCallback onTap;

  const _BookCard({
    required this.collection,
    required this.description,
    required this.tc,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDownloaded = ref.watch(
      offlineContentProvider.select(
        (s) => s.downloadedCollections[collection.id] ?? false,
      ),
    );
    return _Pressable(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: tc.border.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            // Monogram tile
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: tc.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                collection.name.isNotEmpty
                    ? collection.name.substring(0, 1).toUpperCase()
                    : '?',
                style: TextStyle(
                  color: tc.accent,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          context.l10n.libraryLabel(collection.name),
                          style: TextStyle(
                            color: tc.text,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isDownloaded) ...[
                        const SizedBox(width: 6),
                        Icon(
                          Icons.offline_pin_rounded,
                          color: tc.green.withValues(alpha: 0.8),
                          size: 14,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    context.l10n.libraryLabel(description),
                    style: TextStyle(
                      color: tc.textSecondary,
                      fontSize: 12,
                      height: 1.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      if (collection.defaultGrade == HadithGrade.sahih) ...[
                        Text(
                          context.l10n.librarySahih,
                          style: TextStyle(
                            color: tc.green.withValues(alpha: 0.85),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '  ·  ',
                          style: TextStyle(
                            color: tc.textTertiary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                      Text(
                        context.l10n.libraryHadithCount(
                          collection.totalHadiths,
                        ),
                        style: TextStyle(color: tc.textTertiary, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.chevron_right_rounded, color: tc.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
//  DEPTH 1 — CHAPTER LIST  (kitabs within a collection)
// ═══════════════════════════════════════════════════════════════════════

class _ChapterList extends ConsumerWidget {
  final IslamicThemeColors tc;
  const _ChapterList({required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collectionId = ref.watch(selectedCollectionProvider);
    final collection = HadithCollection.fromId(collectionId);
    final chaptersAsync = ref.watch(bookChaptersProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header (single back lives in the page chrome) ──
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.libraryLabel(collection.name),
                      style: TextStyle(
                        color: tc.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.3,
                      ),
                    ),
                    chaptersAsync.when(
                      data: (ch) => Text(
                        context.l10n.libraryChapterCount(ch.length),
                        style: TextStyle(color: tc.textSecondary, fontSize: 12),
                      ),
                      loading: () => Text(
                        context.l10n.commonLoading,
                        style: TextStyle(color: tc.textTertiary, fontSize: 12),
                      ),
                      error: (_, __) => Text(
                        collection.arabicName,
                        style: TextStyle(
                          color: tc.textSecondary,
                          fontSize: 12,
                          fontFamily: 'Amiri',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // "All Hadiths" shortcut
              _Pressable(
                onTap: () {
                  ref.read(selectedChapterProvider.notifier).state = null;
                  ref.read(hadithPageProvider.notifier).state = 1;
                  ref.read(hadithNavDepthProvider.notifier).state = 2;
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: tc.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.list_rounded, color: tc.accent, size: 15),
                      const SizedBox(width: 5),
                      Text(
                        context.l10n.commonAll,
                        style: TextStyle(
                          color: tc.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // ── Chapter list ──
        Expanded(
          child: chaptersAsync.when(
            data: (chapters) {
              if (chapters.isEmpty) {
                return _CenteredMessage(
                  icon: Icons.cloud_off_rounded,
                  message: context.l10n.libraryCouldNotLoadChapters,
                  actionLabel: context.l10n.commonRetry,
                  onAction: () => ref.invalidate(bookChaptersProvider),
                  tc: tc,
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 40),
                itemCount: chapters.length,
                itemBuilder: (context, i) {
                  final ch = chapters[i];
                  return _ChapterCard(
                    chapter: ch,
                    index: i,
                    tc: tc,
                    onTap: () {
                      ref.read(selectedChapterProvider.notifier).state = ch;
                      ref.read(hadithPageProvider.notifier).state = 1;
                      ref.read(hadithNavDepthProvider.notifier).state = 2;
                    },
                  );
                },
              );
            },
            loading: () => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.5,
                      color: tc.green.withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.libraryLoadingChapters,
                    style: TextStyle(color: tc.textSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            error: (_, __) => _CenteredMessage(
              icon: Icons.error_outline,
              message: context.l10n.libraryFailedToLoadChapters,
              actionLabel: context.l10n.commonRetry,
              onAction: () => ref.invalidate(bookChaptersProvider),
              tc: tc,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Chapter Card ──

class _ChapterCard extends StatelessWidget {
  final HadithChapter chapter;
  final int index;
  final IslamicThemeColors tc;
  final VoidCallback onTap;
  const _ChapterCard({
    required this.chapter,
    required this.index,
    required this.tc,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return _Pressable(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: tc.border.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            // Number badge
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: tc.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Center(
                child: Text(
                  '${chapter.chapterNumber}',
                  style: TextStyle(
                    color: tc.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Localizations.localeOf(context).languageCode == 'ar' &&
                            chapter.chapterArabic.isNotEmpty
                        ? chapter.chapterArabic
                        : chapter.chapterEnglish,
                    style: TextStyle(
                      color: tc.text,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (chapter.chapterArabic.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      chapter.chapterArabic,
                      style: TextStyle(
                        color: tc.textSecondary,
                        fontSize: 12,
                        fontFamily: 'Amiri',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.chevron_right_rounded, color: tc.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
//  DEPTH 2 — HADITH LIST (within a chapter or entire book)
// ═══════════════════════════════════════════════════════════════════════

class _HadithListView extends ConsumerWidget {
  final IslamicThemeColors tc;
  const _HadithListView({required this.tc});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapter = ref.watch(selectedChapterProvider);
    final collectionId = ref.watch(selectedCollectionProvider);
    final collection = HadithCollection.fromId(collectionId);
    final hadithsAsync = ref.watch(chapterHadithsProvider);
    final currentPage = ref.watch(hadithPageProvider);
    final requestedPages = ref.watch(_remotePageProvider);
    final grade = ref.watch(selectedGradeFilterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header (single back lives in the page chrome) ──
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chapter != null &&
                              Localizations.localeOf(context).languageCode ==
                                  'ar' &&
                              chapter.chapterArabic.isNotEmpty
                          ? chapter.chapterArabic
                          : chapter != null
                          ? chapter.chapterEnglish
                          : context.l10n.libraryLabel(collection.shortName),
                      style: TextStyle(
                        color: tc.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      () {
                        final base = chapter != null
                            ? '${libraryIsolate(collection.shortName)} · ${context.l10n.libraryHadithChapterNumber(chapter.chapterNumber)}'
                            : context.l10n.libraryAllHadiths;
                        final listing = hadithsAsync.valueOrNull;
                        if (listing == null) return base;
                        final count = listing.items.length;
                        return listing.hasMore
                            ? '$base · ${context.l10n.libraryLoadedCount(count)}'
                            : '$base · ${context.l10n.libraryHadithCount(count)}';
                      }(),
                      style: TextStyle(color: tc.textSecondary, fontSize: 11.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // ── Hadith list ──
        Expanded(
          child: hadithsAsync.when(
            skipLoadingOnReload: requestedPages > 1,
            data: (listing) {
              final hadiths = grade == null
                  ? listing.items
                  : listing.items.where((h) => h.grade == grade).toList();
              final displayCount = (currentPage * _pageSize).clamp(
                0,
                hadiths.length,
              );
              final remaining = hadiths.length - displayCount;
              final hasMore = remaining > 0 || listing.hasMore;
              final failed =
                  listing.pagesLoaded < requestedPages && listing.hasMore;
              void loadMore() {
                if (remaining > 0) {
                  ref.read(hadithPageProvider.notifier).state++;
                } else if (failed) {
                  ref.invalidate(chapterHadithsProvider);
                } else {
                  ref.read(hadithPageProvider.notifier).state++;
                  ref.read(_remotePageProvider.notifier).state++;
                }
              }

              if (hadiths.isEmpty && (failed || !hasMore)) {
                return _CenteredMessage(
                  icon: Icons.auto_stories_rounded,
                  message: failed
                      ? context.l10n.libraryCouldNotLoadHadiths
                      : context.l10n.libraryNoHadithsFound,
                  sub: failed
                      ? context.l10n.libraryCheckYourConnectionAndTryAgain
                      : context.l10n.libraryTryADifferentFilter,
                  actionLabel: context.l10n.commonRetry,
                  onAction: () => ref.invalidate(chapterHadithsProvider),
                  tc: tc,
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                itemCount: displayCount + (hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == displayCount) {
                    if (hadithsAsync.isLoading) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final label = remaining == 0 && failed
                        ? context.l10n.libraryRetryLoadingMore
                        : listing.hasMore
                        ? context.l10n.libraryLoadMore
                        : context.l10n.libraryRemainingCount(remaining);
                    return _LoadMoreButton(
                      label: label,
                      tc: tc,
                      onTap: loadMore,
                    );
                  }
                  return _HadithCard(
                    hadith: hadiths[index],
                    allHadiths: hadiths,
                    tc: tc,
                  );
                },
              );
            },
            loading: () => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.5,
                      color: tc.green.withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.libraryLoadingHadiths,
                    style: TextStyle(color: tc.textSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            error: (_, __) => _CenteredMessage(
              icon: Icons.error_outline,
              message: context.l10n.libraryFailedToLoadHadiths,
              actionLabel: context.l10n.libraryTryAgain,
              onAction: () => ref.invalidate(chapterHadithsProvider),
              tc: tc,
            ),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
//  SHARED UI ATOMS
// ═══════════════════════════════════════════════════════════════════════

/// Tap target with a subtle scale-down press animation + haptic feedback.
/// Replaces bare GestureDetectors so taps feel responsive and tactile.
class _Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _Pressable({required this.child, required this.onTap});

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class _LoadMoreButton extends StatelessWidget {
  final String label;
  final IslamicThemeColors tc;
  final VoidCallback onTap;
  const _LoadMoreButton({
    required this.label,
    required this.tc,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: _Pressable(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: tc.accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: tc.accent.withValues(alpha: 0.22)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.expand_more_rounded, color: tc.accent, size: 18),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  color: tc.accent,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CenteredMessage extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? sub;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IslamicThemeColors tc;
  const _CenteredMessage({
    required this.icon,
    required this.message,
    this.sub,
    this.actionLabel,
    this.onAction,
    required this.tc,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: tc.textTertiary.withValues(alpha: 0.5), size: 46),
          const SizedBox(height: 14),
          Text(
            message,
            style: TextStyle(
              color: tc.text,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (sub != null) ...[
            const SizedBox(height: 5),
            Text(
              sub!,
              textAlign: TextAlign.center,
              style: TextStyle(color: tc.textSecondary, fontSize: 12),
            ),
          ],
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            _Pressable(
              onTap: onAction!,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: tc.accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  actionLabel!,
                  style: TextStyle(
                    color: tc.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
//  HADITH CARD — compact preview
// ═══════════════════════════════════════════════════════════════════════

class _HadithCard extends ConsumerWidget {
  final Hadith hadith;
  final List<Hadith> allHadiths;
  final IslamicThemeColors tc;
  const _HadithCard({
    required this.hadith,
    required this.allHadiths,
    required this.tc,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRead = ref.watch(
      readHadithsProvider.select(
        (s) => s.contains('${hadith.collection}_${hadith.hadithNumber}'),
      ),
    );
    final narrator = hadith.narrator ?? hadith.extractedNarrator;
    return _Pressable(
      onTap: () => _openReader(context, ref),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: tc.surface.withValues(alpha: isRead ? 0.24 : 0.42),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: tc.border.withValues(alpha: 0.45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: number · subtle grade · read tick
            Row(
              children: [
                Text(
                  '#${hadith.hadithNumber}',
                  style: TextStyle(
                    color: tc.accent,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (hadith.grade != HadithGrade.unknown) ...[
                  const SizedBox(width: 9),
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _dotColor(hadith.grade, tc),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    context.l10n.libraryLabel(hadith.grade.displayName),
                    style: TextStyle(
                      color: tc.textTertiary,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                const Spacer(),
                if (isRead)
                  Icon(
                    Icons.check_circle_rounded,
                    color: tc.green.withValues(alpha: 0.6),
                    size: 15,
                  ),
              ],
            ),
            const SizedBox(height: 10),
            ReligiousContentNotice.source(
              color: tc.textSecondary,
              child: Text(
                libraryHadithText(context, hadith.text, hadith.arabicText),
                style: TextStyle(
                  color: isRead
                      ? tc.textSecondary
                      : tc.text.withValues(alpha: 0.92),
                  fontSize: 14,
                  height: 1.6,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (narrator != null && narrator.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                '— $narrator',
                style: TextStyle(
                  color: tc.textTertiary,
                  fontSize: 11.5,
                  fontStyle: FontStyle.italic,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _dotColor(HadithGrade g, IslamicThemeColors tc) => switch (g) {
    HadithGrade.sahih => tc.green,
    HadithGrade.hasan => const Color(0xFF00796B),
    HadithGrade.daif => const Color(0xFFE65100),
    _ => tc.textSecondary,
  };

  void _openReader(BuildContext context, WidgetRef ref) {
    ref.read(readHadithsProvider.notifier).markAsRead(hadith);
    ref.read(offlineContentProvider.notifier).cacheSingleHadith(hadith);
    showHadithGlassModal(context, hadith, allHadiths);
  }
}

// ═══════════════════════════════════════════════════════════════════════
//  GLASS HADITH MODAL — centred, blurred, animated quick-reader
// ═══════════════════════════════════════════════════════════════════════

void showHadithGlassModal(
  BuildContext context,
  Hadith hadith,
  List<Hadith> allHadiths,
) {
  showGeneralDialog(
    context: context,
    useRootNavigator: true,
    barrierDismissible: true,
    barrierLabel: context.l10n.islamicHubHadithTitle,
    barrierColor: Colors.black.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (_, __, ___) =>
        _HadithGlassModal(initial: hadith, allHadiths: allHadiths),
    transitionBuilder: (context, anim, _, child) {
      final curved = CurvedAnimation(
        parent: anim,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class _HadithGlassModal extends ConsumerStatefulWidget {
  final Hadith initial;
  final List<Hadith> allHadiths;
  const _HadithGlassModal({required this.initial, required this.allHadiths});

  @override
  ConsumerState<_HadithGlassModal> createState() => _HadithGlassModalState();
}

class _HadithGlassModalState extends ConsumerState<_HadithGlassModal> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.allHadiths.indexWhere(
      (h) =>
          h.collection == widget.initial.collection &&
          h.hadithNumber == widget.initial.hadithNumber,
    );
    if (_index < 0) _index = 0;
  }

  void _go(int delta) {
    final n = _index + delta;
    if (n < 0 || n >= widget.allHadiths.length) return;
    setState(() => _index = n);
    ref
        .read(readHadithsProvider.notifier)
        .markAsRead(widget.allHadiths[_index]);
  }

  @override
  Widget build(BuildContext context) {
    final tc = IslamicThemeColors.fromPalette(context.sukoonColors);
    final hadith = widget.allHadiths.isEmpty
        ? widget.initial
        : widget.allHadiths[_index];
    final hasPrev = _index > 0;
    final hasNext = _index < widget.allHadiths.length - 1;
    final narrator = hadith.narrator ?? hadith.extractedNarrator;

    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 44),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 400,
              maxHeight: MediaQuery.of(context).size.height * 0.78,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
                child: Container(
                  decoration: BoxDecoration(
                    color: tc.surface.withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: tc.border.withValues(alpha: 0.7)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── Header ──
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
                        child: Row(
                          children: [
                            Text(
                              context.l10n.libraryLabel(hadith.collection),
                              style: TextStyle(
                                color: tc.accent,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '#${hadith.hadithNumber}',
                              style: TextStyle(
                                color: tc.textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (hadith.grade != HadithGrade.unknown) ...[
                              const SizedBox(width: 8),
                              _GradeBadge(grade: hadith.grade, tc: tc),
                            ],
                            const Spacer(),
                            _Pressable(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: tc.text.withValues(alpha: 0.06),
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                  color: tc.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        height: 1,
                        color: tc.border.withValues(alpha: 0.5),
                      ),
                      // ── Content ──
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
                          physics: const BouncingScrollPhysics(),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 220),
                            child: Column(
                              key: ValueKey(_index),
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (narrator != null &&
                                    narrator.isNotEmpty) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 13,
                                      vertical: 9,
                                    ),
                                    decoration: BoxDecoration(
                                      color: tc.accent.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(10),
                                      border: BorderDirectional(
                                        start: BorderSide(
                                          color: tc.accent.withValues(
                                            alpha: 0.5,
                                          ),
                                          width: 3,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      narrator,
                                      style: TextStyle(
                                        color: tc.textSecondary,
                                        fontSize: 12.5,
                                        fontStyle: FontStyle.italic,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                ReligiousContentNotice.source(
                                  color: tc.textSecondary,
                                  child: SelectableText(
                                    libraryHadithText(
                                      context,
                                      hadith.text,
                                      hadith.arabicText,
                                    ),
                                    style: TextStyle(
                                      color: tc.text,
                                      fontSize: 16,
                                      height: 1.85,
                                      letterSpacing: 0.05,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '${libraryIsolate(context.l10n.libraryLabel(hadith.collection))} · #${hadith.hadithNumber}${hadith.book > 0 ? ' · ${context.l10n.libraryHadithBookNumber(hadith.book)}' : ''}',
                                  style: TextStyle(
                                    color: tc.textTertiary,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Divider(
                        height: 1,
                        color: tc.border.withValues(alpha: 0.5),
                      ),
                      // ── Footer actions ──
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: Row(
                          children: [
                            _modalIcon(
                              Icons.chevron_left_rounded,
                              tc,
                              hasPrev ? () => _go(-1) : null,
                            ),
                            const Spacer(),
                            _modalIcon(Icons.copy_rounded, tc, () {
                              Clipboard.setData(
                                ClipboardData(text: hadith.shareableText),
                              );
                            }),
                            const SizedBox(width: 4),
                            _modalIcon(
                              Icons.ios_share_rounded,
                              tc,
                              () => Share.share(hadith.shareableText),
                            ),
                            const Spacer(),
                            _modalIcon(
                              Icons.chevron_right_rounded,
                              tc,
                              hasNext ? () => _go(1) : null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _modalIcon(IconData icon, IslamicThemeColors tc, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Icon(
          icon,
          size: 22,
          color: onTap != null
              ? tc.textSecondary
              : tc.textTertiary.withValues(alpha: 0.4),
        ),
      ),
    );
  }
}

class _GradeBadge extends StatelessWidget {
  final HadithGrade grade;
  final IslamicThemeColors tc;
  const _GradeBadge({required this.grade, required this.tc});

  @override
  Widget build(BuildContext context) {
    final color = switch (grade) {
      HadithGrade.sahih => tc.green,
      HadithGrade.hasan => const Color(0xFF00796B),
      HadithGrade.daif => const Color(0xFFE65100),
      _ => tc.textSecondary,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        context.l10n.libraryLabel(grade.displayName),
        style: TextStyle(
          color: color.withValues(alpha: 0.95),
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
