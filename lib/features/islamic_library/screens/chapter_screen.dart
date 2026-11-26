import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../models/book_models.dart';
import '../models/reader_annotation.dart';
import '../providers/book_provider.dart';
import '../providers/reader_settings_provider.dart';
import '../widgets/reader_settings_sheet.dart';
import '../widgets/annotation_sheets.dart';
import '../widgets/seerah_ui.dart';
import '../widgets/topic_content.dart';

/// A reading surface with ordinary scrolling and explicit section navigation.
/// The toolbar stays available; scrolling never turns a page or hides a control.
class ChapterScreen extends ConsumerStatefulWidget {
  final BookModel book;
  final String initialChapterId;
  final String? initialTopicId;
  final ReaderAnnotation? initialAnnotation;

  const ChapterScreen({
    super.key,
    required this.book,
    required this.initialChapterId,
    this.initialTopicId,
    this.initialAnnotation,
  });

  @override
  ConsumerState<ChapterScreen> createState() => _ChapterScreenState();
}

class _ReadingSection {
  final ChapterModel chapter;
  final TopicModel topic;

  const _ReadingSection(this.chapter, this.topic);
}

typedef _ContentsLocation = ({String chapterId, String topicId});

class _ChapterScreenState extends ConsumerState<ChapterScreen> {
  late BookModel _book;
  late List<_ReadingSection> _sections;
  late String _sourceLanguage;
  int _index = 0;
  bool _finishing = false;
  ReaderAnnotation? _annotationDestination;
  int _annotationJump = 0;

  List<_ReadingSection> _sectionsOf(BookModel book) => [
    for (final chapter in book.chapters)
      for (final topic in chapter.topics.where((topic) => topic.available))
        _ReadingSection(chapter, topic),
  ];

  int _positionIn(
    List<_ReadingSection> sections,
    String chapterId,
    String? topicId,
  ) {
    if (topicId != null) {
      final exact = sections.indexWhere((item) => item.topic.id == topicId);
      if (exact >= 0) return exact;
    }
    final chapter = sections.indexWhere((item) => item.chapter.id == chapterId);
    return chapter >= 0 ? chapter : 0;
  }

  @override
  void initState() {
    super.initState();
    _book = widget.book;
    _sections = _sectionsOf(_book);
    _sourceLanguage = _book.language;
    _annotationDestination = widget.initialAnnotation;
    _index = _positionIn(
      _sections,
      widget.initialChapterId,
      widget.initialTopicId,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _savePosition();
    });
  }

  void _savePosition() {
    if (_sections.isEmpty) return;
    final current = _sections[_index];
    unawaited(
      ref
          .read(readingProgressProvider.notifier)
          .savePosition(
            chapterId: current.chapter.id,
            topicId: current.topic.id,
            chapterTitle: current.chapter.title,
            topicTitle: current.topic.title,
            chapterNumber: current.chapter.number,
          ),
    );
  }

  void _replaceEdition(BookModel book) {
    final current = _sections.isEmpty ? null : _sections[_index];
    final sections = _sectionsOf(book);
    final nextIndex = _positionIn(
      sections,
      current?.chapter.id ?? widget.initialChapterId,
      current?.topic.id ?? widget.initialTopicId,
    );
    setState(() {
      _book = book;
      _sections = sections;
      _index = nextIndex;
      _sourceLanguage = _book.language;
      _annotationDestination = null;
    });
    _savePosition();
  }

  void _openSection(int index, {bool completeCurrent = false}) {
    if (index < 0 || index >= _sections.length || index == _index) return;
    if (completeCurrent) {
      unawaited(
        ref
            .read(readingProgressProvider.notifier)
            .markTopicCompleted(_sections[_index].topic.id),
      );
    }
    setState(() {
      _index = index;
      _annotationDestination = null;
    });
    _savePosition();
  }

  Future<void> _finishReading() async {
    if (_sections.isEmpty || _finishing) return;
    _finishing = true;
    await ref
        .read(readingProgressProvider.notifier)
        .markTopicCompleted(_sections[_index].topic.id);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.seerahReadingComplete)));
    Navigator.of(context).pop();
  }

  Future<void> _showContents() async {
    final selected = await showModalBottomSheet<_ContentsLocation>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ContentsSheet(
        book: _book,
        sections: _sections,
        currentIndex: _index,
        palette: ref.read(readerSettingsProvider).palette,
      ),
    );
    if (mounted && selected != null) {
      // An edition can finish loading while this sheet is open. Resolve its
      // selection against the current catalog rather than reusing an index.
      _openSection(
        _positionIn(_sections, selected.chapterId, selected.topicId),
      );
    }
  }

  Future<void> _showAnnotations() async {
    final annotation = await showSeerahAnnotationsSheet(
      context,
      book: _book,
      palette: ref.read(readerSettingsProvider).palette,
    );
    if (!mounted || annotation == null) return;
    final index = _sections.indexWhere((s) => s.topic.id == annotation.topicId);
    if (index < 0 ||
        normalizeAnnotationLanguage(_sourceLanguage) != annotation.language) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.seerahAnnotationPassageUnavailable),
        ),
      );
      return;
    }
    setState(() {
      _index = index;
      _annotationDestination = annotation;
      _annotationJump++;
    });
    _savePosition();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<BookModel>>(bookProvider, (_, next) {
      // The editions have different catalogs. Preserve identity, never an
      // index that could silently point at a different section.
      if (next is AsyncData<BookModel> && !identical(next.value, _book)) {
        _replaceEdition(next.value);
      }
    });
    final edition = ref.watch(bookProvider);
    final settings = ref.watch(readerSettingsProvider);
    final p = settings.palette;
    final bookmarks = ref.watch(
      readingProgressProvider.select((p) => p.bookmarkedTopicIds),
    );
    final currentIndex = _index;
    final current = _sections.isEmpty ? null : _sections[currentIndex];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: seerahSystemUi(p),
      child: Scaffold(
        backgroundColor: p.bg,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 8, 4),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact =
                        constraints.maxWidth < 430 ||
                        MediaQuery.textScalerOf(context).scale(13) > 19;
                    return Row(
                      children: [
                        SeerahIconButton(
                          icon: Icons.arrow_back_rounded,
                          tooltip: context.l10n.libraryBackToChapters,
                          onPressed: () => Navigator.of(context).pop(),
                          palette: p,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            context.l10n.islamicHubSeerahTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: SeerahType.label(context, p, size: 15),
                          ),
                        ),
                        if (compact)
                          SeerahIconButton(
                            key: const Key('seerah-contents'),
                            icon: Icons.list_rounded,
                            tooltip: context.l10n.libraryContents,
                            onPressed: current == null ? null : _showContents,
                            palette: p,
                          )
                        else
                          TextButton.icon(
                            key: const Key('seerah-contents'),
                            onPressed: current == null ? null : _showContents,
                            style: TextButton.styleFrom(
                              foregroundColor: p.text,
                              minimumSize: const Size(48, 48),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              textStyle: SeerahType.label(context, p),
                            ),
                            icon: const Icon(Icons.list_rounded, size: 20),
                            label: Text(context.l10n.libraryContents),
                          ),
                        SeerahIconButton(
                          key: const Key('seerah-bookmark'),
                          icon:
                              current != null &&
                                  bookmarks.contains(current.topic.id)
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          tooltip: context.l10n.libraryBookmark,
                          onPressed: current == null
                              ? null
                              : () => ref
                                    .read(readingProgressProvider.notifier)
                                    .toggleBookmark(current.topic.id),
                          palette: p,
                        ),
                        SeerahIconButton(
                          key: const Key('seerah-annotations'),
                          icon: Icons.notes_rounded,
                          tooltip: context.l10n.seerahHighlightsNotes,
                          onPressed: _showAnnotations,
                          palette: p,
                        ),
                        ReaderSettingsButton(palette: p),
                      ],
                    );
                  },
                ),
              ),
              Divider(height: 1, thickness: 1, color: p.divider),
              if (edition.isLoading)
                LinearProgressIndicator(
                  minHeight: 2,
                  color: p.accent,
                  backgroundColor: p.divider,
                  semanticsLabel: context.l10n.commonLoading,
                ),
              if (edition.hasError)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.l10n.libraryBookLoadError,
                          style: SeerahType.label(
                            context,
                            p,
                            color: p.textMuted,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => ref.invalidate(bookProvider),
                        child: Text(context.l10n.commonRetry),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: current == null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Text(
                            context.l10n.libraryNoContentAvailable,
                            style: SeerahType.title(context, p),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : SeerahTopicPage(
                        key: ValueKey(
                          'seerah-topic-${current.topic.id}-$_sourceLanguage-${current.topic.title}-$_annotationJump',
                        ),
                        topic: current.topic,
                        palette: p,
                        fontSize: settings.fontSize,
                        lineHeight: settings.lineHeight,
                        chapterTitle: current.chapter.title,
                        chapterNumber: current.chapter.number,
                        sourceLanguage: _sourceLanguage,
                        initialAnnotation: _annotationDestination,
                        nextTitle: currentIndex + 1 < _sections.length
                            ? _sections[currentIndex + 1].topic.title
                            : null,
                        onNext: currentIndex + 1 < _sections.length
                            ? () => _openSection(
                                currentIndex + 1,
                                completeCurrent: true,
                              )
                            : null,
                        onFinish: _finishReading,
                      ),
              ),
              if (current != null) ...[
                Divider(height: 1, thickness: 1, color: p.divider),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 2, 24, 2),
                  child: Row(
                    children: [
                      SeerahIconButton(
                        key: const Key('seerah-previous-topic'),
                        icon: Icons.arrow_back_rounded,
                        tooltip: context.l10n.seerahPreviousSection,
                        onPressed: currentIndex > 0
                            ? () => _openSection(currentIndex - 1)
                            : null,
                        palette: p,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          context.l10n.seerahSectionProgress(
                            _index + 1,
                            _sections.length,
                          ),
                          textAlign: TextAlign.end,
                          style: SeerahType.label(
                            context,
                            p,
                            color: p.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ContentsSheet extends ConsumerStatefulWidget {
  final BookModel book;
  final List<_ReadingSection> sections;
  final int currentIndex;
  final ReaderPalette palette;

  const _ContentsSheet({
    required this.book,
    required this.sections,
    required this.currentIndex,
    required this.palette,
  });

  @override
  ConsumerState<_ContentsSheet> createState() => _ContentsSheetState();
}

class _ContentsSheetState extends ConsumerState<_ContentsSheet> {
  bool _bookmarksOnly = false;
  final _currentEntry = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final entry = _currentEntry.currentContext;
      if (mounted && entry != null) {
        unawaited(
          Scrollable.ensureVisible(
            entry,
            alignment: 0.3,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 180),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final current = widget.sections[widget.currentIndex];
    final bookmarks = ref.watch(
      readingProgressProvider.select((p) => p.bookmarkedTopicIds),
    );
    final chapters = widget.book.chapters
        .where(
          (c) =>
              c.hasContent &&
              (!_bookmarksOnly ||
                  c.topics.any((t) => bookmarks.contains(t.id))),
        )
        .toList();
    return FractionallySizedBox(
      heightFactor: 0.9,
      child: Material(
        color: p.bg,
        clipBehavior: Clip.antiAlias,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 20, 12, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.libraryContents,
                            style: SeerahType.title(context, p, size: 30),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.book.title,
                            textDirection: TextDirection.ltr,
                            style: SeerahType.body(
                              p,
                              size: 14,
                              height: 1.45,
                            ).copyWith(color: p.textMuted),
                          ),
                        ],
                      ),
                    ),
                    SeerahIconButton(
                      icon: _bookmarksOnly
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      tooltip: context.l10n.libraryBookmark,
                      onPressed: () =>
                          setState(() => _bookmarksOnly = !_bookmarksOnly),
                      palette: p,
                    ),
                    SeerahIconButton(
                      icon: Icons.close_rounded,
                      tooltip: context.l10n.commonClose,
                      onPressed: () => Navigator.of(context).pop(),
                      palette: p,
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: p.divider),
              Expanded(
                child: Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: Colors.transparent),
                  child: chapters.isEmpty
                      ? Center(
                          child: Text(
                            context.l10n.libraryNoBookmarksYet,
                            style: SeerahType.label(context, p),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 24),
                          itemCount: chapters.length,
                          itemBuilder: (context, index) {
                            final chapter = chapters[index];
                            return ExpansionTile(
                              key: ValueKey('seerah-contents-${chapter.id}'),
                              initiallyExpanded:
                                  chapter.id == current.chapter.id,
                              tilePadding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 6,
                              ),
                              childrenPadding: const EdgeInsets.only(bottom: 8),
                              iconColor: p.textMuted,
                              collapsedIconColor: p.textMuted,
                              title: Text(
                                chapter.title,
                                textDirection: TextDirection.ltr,
                                style: SeerahType.body(
                                  p,
                                  size: 18,
                                  height: 1.3,
                                ).copyWith(fontWeight: FontWeight.w500),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  context.l10n.libraryChapterNumber(
                                    chapter.number,
                                  ),
                                  style: SeerahType.label(
                                    context,
                                    p,
                                    size: 12,
                                    color: p.textMuted,
                                  ),
                                ),
                              ),
                              children: [
                                for (final entry
                                    in widget.sections.asMap().entries.where(
                                      (entry) =>
                                          entry.value.chapter.id ==
                                              chapter.id &&
                                          (!_bookmarksOnly ||
                                              bookmarks.contains(
                                                entry.value.topic.id,
                                              )),
                                    ))
                                  _topicEntry(context, entry.key, entry.value),
                              ],
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topicEntry(BuildContext context, int index, _ReadingSection section) {
    final p = widget.palette;
    final active = index == widget.currentIndex;
    return Semantics(
      selected: active,
      child: InkWell(
        onTap: () => Navigator.of(
          context,
        ).pop((chapterId: section.chapter.id, topicId: section.topic.id)),
        child: Container(
          key: active ? _currentEntry : null,
          constraints: const BoxConstraints(minHeight: 56),
          decoration: BoxDecoration(
            color: active ? p.accent.withValues(alpha: 0.08) : null,
            border: BorderDirectional(
              start: BorderSide(
                color: active ? p.accent : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          padding: const EdgeInsetsDirectional.fromSTEB(22, 12, 24, 12),
          child: Row(
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  '${section.topic.number}',
                  style: SeerahType.label(context, p, color: p.textMuted),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  section.topic.title,
                  textDirection: TextDirection.ltr,
                  style: SeerahType.body(p, size: 16, height: 1.4).copyWith(
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              if (active) ...[
                const SizedBox(width: 12),
                Icon(Icons.circle, size: 6, color: p.accent),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
