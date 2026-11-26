import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/l10n.dart';
import '../../../utils/arabic_text_utils.dart';
import '../library_localizations.dart';
import '../models/book_models.dart';
import '../providers/book_provider.dart';
import '../providers/reader_settings_provider.dart';
import '../widgets/chapter_card.dart';
import '../widgets/reader_settings_sheet.dart';
import '../widgets/annotation_sheets.dart';
import '../widgets/seerah_ui.dart';
import 'chapter_screen.dart';
import 'introduction_screen.dart';

/// An editorial contents page with one reading action and a searchable index.
class BookHomeScreen extends ConsumerStatefulWidget {
  const BookHomeScreen({super.key});
  @override
  ConsumerState<BookHomeScreen> createState() => _BookHomeScreenState();
}

class _BookHomeScreenState extends ConsumerState<BookHomeScreen> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  bool _searching = false;
  bool _showAll = false;
  Timer? _searchTimer;
  int _searchRevision = 0;
  String _query = '';
  Set<String> _bodyHits = {};
  bool _searchError = false;

  void _scheduleSearch(String text) {
    _searchTimer?.cancel();
    final revision = ++_searchRevision;
    _searchTimer = Timer(
      const Duration(milliseconds: 220),
      () => _runSearch(text, revision),
    );
  }

  Future<void> _runSearch(String text, int revision) async {
    final query = ArabicTextUtils.normalizeForSearch(text.trim());
    if (!mounted || revision != _searchRevision) return;
    setState(() {
      _query = query;
      _bodyHits = {};
      _searchError = false;
    });
    if (query.isEmpty) return;
    try {
      final hits = await ref.read(seerahRepositoryProvider).search(query);
      if (mounted && revision == _searchRevision) {
        setState(() => _bodyHits = hits);
      }
    } catch (_) {
      // Metadata search remains usable; make the optional index failure visible.
      if (mounted && revision == _searchRevision) {
        setState(() => _searchError = true);
      }
    }
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    _searchRevision++;
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      if (!_searching) {
        _search.clear();
        _searchTimer?.cancel();
        _searchRevision++;
        _query = '';
        _bodyHits = {};
        _searchError = false;
      }
    });
    if (_searching) {
      _searchFocus.requestFocus();
    } else {
      _searchFocus.unfocus();
    }
  }

  void _open(ChapterModel chapter, {String? topicId}) {
    if (!chapter.hasContent) return;
    final book = ref.read(bookProvider).asData?.value;
    if (book == null) return;
    _searchFocus.unfocus();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChapterScreen(
          book: book,
          initialChapterId: chapter.id,
          initialTopicId: topicId,
        ),
      ),
    );
  }

  Future<void> _showAnnotations(BookModel book) async {
    final annotation = await showSeerahAnnotationsSheet(
      context,
      book: book,
      palette: ref.read(readerSettingsProvider).palette,
    );
    if (!mounted || annotation == null) return;
    final chapter = book.chapters
        .where((c) => c.topics.any((t) => t.id == annotation.topicId))
        .firstOrNull;
    if (chapter == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.seerahAnnotationPassageUnavailable),
        ),
      );
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChapterScreen(
          book: book,
          initialChapterId: chapter.id,
          initialTopicId: annotation.topicId,
          initialAnnotation: annotation,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<BookModel>>(bookProvider, (_, next) {
      if (next is AsyncData<BookModel> && _query.isNotEmpty) {
        _scheduleSearch(_search.text);
      }
    });
    final p = ref.watch(readerSettingsProvider).palette;
    final book = ref.watch(bookProvider);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: seerahSystemUi(p),
      child: Scaffold(
        backgroundColor: p.bg,
        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 8, 0),
                    child: Row(
                      children: [
                        SeerahIconButton(
                          icon: Icons.arrow_back_rounded,
                          tooltip: MaterialLocalizations.of(
                            context,
                          ).backButtonTooltip,
                          onPressed: () => Navigator.maybePop(context),
                          palette: p,
                        ),
                        const Spacer(),
                        SeerahIconButton(
                          key: const Key('seerah-search-toggle'),
                          icon: _searching
                              ? Icons.close_rounded
                              : Icons.search_rounded,
                          tooltip: _searching
                              ? context.l10n.commonClose
                              : context.l10n.commonSearch,
                          onPressed: _toggleSearch,
                          palette: p,
                        ),
                        ReaderSettingsButton(palette: p),
                      ],
                    ),
                  ),
                  if (_searching)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(28, 8, 28, 8),
                      child: TextField(
                        key: const Key('seerah-search'),
                        controller: _search,
                        focusNode: _searchFocus,
                        onChanged: _scheduleSearch,
                        style: SeerahType.label(
                          context,
                          p,
                          size: 16,
                          color: p.text,
                        ),
                        cursorColor: p.accent,
                        decoration: InputDecoration(
                          hintText: context.l10n.seerahSearchHint,
                          hintStyle: SeerahType.label(context, p, size: 14),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: p.divider),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: p.accent),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    child: book.when(
                      skipLoadingOnReload: true,
                      loading: () => Center(
                        child: CircularProgressIndicator(
                          color: p.accent,
                          strokeWidth: 2,
                        ),
                      ),
                      error: (_, _) => _error(p),
                      data: (book) => _contents(book, p),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _error(ReaderPalette p) => Padding(
    padding: const EdgeInsets.all(28),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          context.l10n.libraryBookLoadError,
          style: SeerahType.title(context, p),
        ),
        const SizedBox(height: 24),
        TextButton.icon(
          onPressed: () => ref.invalidate(bookProvider),
          icon: const Icon(Icons.refresh_rounded),
          label: Text(context.l10n.commonRetry),
          style: TextButton.styleFrom(
            foregroundColor: p.accent,
            minimumSize: const Size(48, 48),
          ),
        ),
      ],
    ),
  );

  Widget _contents(BookModel book, ReaderPalette p) {
    final progress = ref.watch(readingProgressProvider);
    final available = book.chapters
        .where((chapter) => chapter.hasContent)
        .toList();
    final readableIds = available
        .expand((chapter) => chapter.topics)
        .where((topic) => topic.available)
        .map((topic) => topic.id)
        .toSet();
    final completed = readableIds
        .intersection(progress.completedTopicIds)
        .length;
    final query = _query;
    final searching = query.isNotEmpty;
    final chapters = (_showAll || searching ? book.chapters : available).where((
      chapter,
    ) {
      return !searching ||
          _matches(chapter.title, query) ||
          chapter.topics.any(
            (topic) =>
                _matches(topic.title, query) || _bodyHits.contains(topic.id),
          );
    }).toList();
    ChapterModel? resume;
    for (final chapter in available) {
      if (chapter.id == progress.lastChapterId) resume = chapter;
    }
    resume ??= available.firstOrNull;
    final resumeChapter = resume;
    TopicModel? resumeTopic;
    if (resumeChapter != null) {
      for (final topic in resumeChapter.topics) {
        if (topic.available && topic.id == progress.lastTopicId) {
          resumeTopic = topic;
        }
      }
      resumeTopic ??= resumeChapter.topics.firstWhere(
        (topic) => topic.available,
      );
    }
    final hasSavedPlace =
        progress.hasProgress && resumeChapter?.id == progress.lastChapterId;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        if (!_searching)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 26, 28, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.islamicHubSeerahTitle,
                    style: SeerahType.display(context, p, size: 60),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    book.subtitle,
                    textDirection: TextDirection.ltr,
                    style: SeerahType.body(p, size: 23, height: 1.3),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.author,
                    textDirection: TextDirection.ltr,
                    style: SeerahType.label(context, p),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${context.l10n.seerahAvailableChapters(available.length, book.chapters.length)} · ${context.l10n.libraryLabel(book.language)}',
                    style: SeerahType.label(context, p, size: 12),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 14,
                    children: [
                      TextButton.icon(
                        key: const Key('seerah-introduction'),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SeerahIntroductionScreen(),
                          ),
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: p.accent,
                          minimumSize: const Size(48, 48),
                        ),
                        icon: const Icon(Icons.menu_book_outlined, size: 18),
                        label: Text(context.l10n.seerahIntroduction),
                      ),
                      TextButton.icon(
                        key: const Key('seerah-home-annotations'),
                        onPressed: () => _showAnnotations(book),
                        style: TextButton.styleFrom(
                          foregroundColor: p.accent,
                          minimumSize: const Size(48, 48),
                        ),
                        icon: const Icon(Icons.notes_rounded, size: 18),
                        label: Text(context.l10n.seerahHighlightsNotes),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (hasSavedPlace && resumeTopic != null) ...[
                    Text(
                      context.l10n.seerahYourPlace,
                      style: SeerahType.label(
                        context,
                        p,
                        size: 12,
                        color: p.accent,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      resumeTopic.title,
                      textDirection: TextDirection.ltr,
                      style: SeerahType.body(p, size: 20, height: 1.4),
                    ),
                    const SizedBox(height: 18),
                  ],
                  FilledButton(
                    key: const Key('seerah-primary-action'),
                    onPressed: resumeChapter == null
                        ? null
                        : () => _open(resumeChapter, topicId: resumeTopic?.id),
                    style: seerahPrimaryStyle(p),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            hasSavedPlace
                                ? context.l10n.libraryContinueReading
                                : context.l10n.seerahBeginReading,
                            style: SeerahType.label(
                              context,
                              p,
                              size: 15,
                              color: p.bg,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Directionality.of(context) == TextDirection.rtl
                              ? Icons.west_rounded
                              : Icons.east_rounded,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                  if (resumeChapter == null) ...[
                    const SizedBox(height: 14),
                    Text(
                      context.l10n.libraryNoContentAvailable,
                      style: SeerahType.label(context, p),
                    ),
                  ] else if (completed > 0) ...[
                    const SizedBox(height: 12),
                    Text(
                      context.l10n.seerahReadingProgress(
                        completed,
                        readableIds.length,
                      ),
                      style: SeerahType.label(context, p, size: 12),
                    ),
                  ],
                ],
              ),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(28, 6, 28, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  searching
                      ? context.l10n.commonSearch
                      : context.l10n.libraryContents,
                  style: SeerahType.title(context, p, size: 25),
                ),
                const SizedBox(height: 12),
                if (_searchError)
                  TextButton.icon(
                    onPressed: () =>
                        _runSearch(_search.text, ++_searchRevision),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.l10n.commonRetry),
                  ),
                if (!searching && available.length < book.chapters.length)
                  Wrap(
                    spacing: 24,
                    children: [
                      _filter(context.l10n.seerahAvailable, false, p),
                      _filter(context.l10n.seerahAllChapters, true, p),
                    ],
                  ),
                Divider(height: 1, color: p.divider),
              ],
            ),
          ),
        ),
        if (chapters.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Text(
                searching
                    ? context.l10n.seerahNoResults
                    : context.l10n.libraryNoContentAvailable,
                style: SeerahType.label(context, p, size: 15),
              ),
            ),
          ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            28,
            0,
            28,
            MediaQuery.paddingOf(context).bottom + 32,
          ),
          sliver: SliverList.builder(
            itemCount: chapters.length,
            itemBuilder: (context, index) {
              final chapter = chapters[index];
              final topicHits = searching && !_matches(chapter.title, query)
                  ? chapter.topics
                        .where(
                          (topic) =>
                              _matches(topic.title, query) ||
                              _bodyHits.contains(topic.id),
                        )
                        .take(40)
                        .toList()
                  : <TopicModel>[];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ChapterCard(
                    chapter: chapter,
                    index: index,
                    palette: p,
                    isCurrent: progress.lastChapterId == chapter.id,
                    completed:
                        chapter.hasContent &&
                        chapter.topics.every(
                          (topic) =>
                              progress.completedTopicIds.contains(topic.id),
                        ),
                    onTap: () => _open(chapter),
                  ),
                  for (final topic in topicHits)
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: topic.available
                            ? () => _open(chapter, topicId: topic.id)
                            : null,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            38,
                            16,
                            12,
                            16,
                          ),
                          child: Text(
                            topic.title,
                            textDirection: TextDirection.ltr,
                            style: SeerahType.body(p, size: 16, height: 1.5),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  bool _matches(String value, String query) =>
      ArabicTextUtils.normalizeForSearch(value).contains(query);

  Widget _filter(String title, bool showAll, ReaderPalette p) {
    final selected = _showAll == showAll;
    return Semantics(
      selected: selected,
      child: TextButton(
        onPressed: () => setState(() => _showAll = showAll),
        style: TextButton.styleFrom(
          foregroundColor: p.text,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: const RoundedRectangleBorder(),
        ),
        child: Container(
          padding: const EdgeInsets.only(bottom: 5),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? p.accent : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            title,
            style: SeerahType.label(
              context,
              p,
              size: 13,
              color: selected ? p.text : p.textMuted,
              weight: selected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
