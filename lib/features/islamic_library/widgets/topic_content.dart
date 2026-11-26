import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart'
    show RenderParagraph, RenderAbstractViewport;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../l10n/l10n.dart';
import '../../../widgets/religious_content_notice.dart';
import '../models/book_models.dart';
import '../models/reader_annotation.dart';
import '../providers/annotations_provider.dart';
import 'annotated_paragraph.dart';
import 'annotation_sheets.dart';
import 'annotation_toolbar.dart';
import '../providers/book_provider.dart';
import '../providers/reader_settings_provider.dart';
import 'seerah_ui.dart';

/// Only visible semantic blocks are laid out. A topic is loaded once, with no
/// runtime HTML conversion, and generated material is loaded only on expansion.
class SeerahTopicPage extends ConsumerStatefulWidget {
  final TopicModel topic;
  final ReaderPalette palette;
  final double fontSize, lineHeight;
  final String chapterTitle, sourceLanguage;
  final int chapterNumber;
  final String? nextTitle;
  final VoidCallback? onNext;
  final VoidCallback onFinish;
  final ReaderAnnotation? initialAnnotation;
  const SeerahTopicPage({
    super.key,
    required this.topic,
    required this.palette,
    required this.fontSize,
    required this.lineHeight,
    required this.chapterTitle,
    required this.chapterNumber,
    required this.sourceLanguage,
    required this.onFinish,
    this.nextTitle,
    this.onNext,
    this.initialAnnotation,
  });
  @override
  ConsumerState<SeerahTopicPage> createState() => _SeerahTopicPageState();
}

class _SeerahTopicPageState extends ConsumerState<SeerahTopicPage>
    with WidgetsBindingObserver {
  final _selectionArea = GlobalKey<SelectionAreaState>();
  final _destinationParagraph = GlobalKey();
  final _selections = <String, ReaderAnnotationSelection>{};
  String _selectedText = '';
  bool _destinationQueued = false;
  bool _findingDestination = false;
  bool _studyOpen = false;
  Future<TopicModel>? _study;
  late Future<TopicModel> _topic;
  ScrollController? _scroll;
  SharedPreferences? _prefs;
  Timer? _saveTimer;
  bool _offsetClampQueued = false;
  double _latestOffset = 0;
  String get _offsetKey => 'seerah_reader_offset_${widget.topic.id}';
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _topic = _load();
  }

  Future<TopicModel> _load() async {
    final topicFuture = ref
        .read(seerahRepositoryProvider)
        .loadTopic(widget.topic);
    final prefs = await SharedPreferences.getInstance();
    final topic = await topicFuture;
    if (mounted) {
      _prefs = prefs;
      final savedOffset = prefs.get(_offsetKey);
      _latestOffset = savedOffset is num && savedOffset.isFinite
          ? savedOffset.toDouble().clamp(0, double.infinity)
          : 0;
      _scroll = ScrollController(
        initialScrollOffset: widget.initialAnnotation == null
            ? _latestOffset
            : 0,
      )..addListener(_onScroll);
    }
    return topic;
  }

  Widget _selectionToolbar(
    BuildContext context,
    SelectableRegionState region,
    TopicModel topic,
  ) {
    List<ReaderAnnotationSelection> selections() => [
      for (final paragraph in topic.paragraphs)
        if (_selections[paragraph.id] case final selection?) selection,
    ];
    return SeerahAnnotationToolbar(
      anchors: region.contextMenuAnchors,
      palette: widget.palette,
      onCopy: () async {
        await Clipboard.setData(ClipboardData(text: _selectedText));
        region.clearSelection();
      },
      onHighlight: (color) async {
        final selected = selections();
        if (selected.isEmpty) {
          _saveError();
          return;
        }
        final saved = await ref
            .read(readerAnnotationsProvider.notifier)
            .upsertSelections(selected, color: color);
        if (!mounted) return;
        if (saved) {
          region.clearSelection();
        } else {
          _saveError();
        }
      },
      onAddNote: () async {
        final selected = selections();
        if (selected.isEmpty) {
          _saveError();
          return;
        }
        final quote = _selectedText;
        region.hideToolbar();
        final existing = ref
            .read(readerAnnotationsProvider)
            .annotations
            .where(
              (a) =>
                  a.language == selected.first.language &&
                  a.topicId == topic.id &&
                  a.paragraphId == selected.first.paragraphId &&
                  a.start == selected.first.start &&
                  a.end == selected.first.end,
            )
            .firstOrNull;
        await showSeerahNoteEditor(
          context,
          quote: quote,
          initialNote: existing?.note ?? '',
          palette: widget.palette,
          onSave: (note) => ref
              .read(readerAnnotationsProvider.notifier)
              .upsertSelections(selected, note: note),
        );
        if (mounted) region.clearSelection();
      },
    );
  }

  void _saveError() => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(context.l10n.seerahAnnotationSaveError)),
  );

  void _queueDestination(TopicModel topic) {
    final annotation = widget.initialAnnotation;
    if (annotation == null || _destinationQueued) return;
    _destinationQueued = true;
    final paragraph = topic.paragraphs
        .where((p) => p.id == annotation.paragraphId)
        .firstOrNull;
    final range = paragraph == null
        ? null
        : annotation.resolveRange(paragraph.text);
    _findingDestination = range != null;
    // Walk only as far as the requested paragraph using the existing native
    // sliver. This is an explicit navigation action, never startup or prefetch.
    // Reuse the same pixel geometry as normal reading and offset restoration.
    void reveal(Duration _) {
      if (!mounted || !(_scroll?.hasClients ?? false)) return;
      final render = _destinationParagraph.currentContext?.findRenderObject();
      if (range != null && render is RenderParagraph) {
        final boxes = render.getBoxesForSelection(
          TextSelection(baseOffset: range.start, extentOffset: range.end),
        );
        if (boxes.isNotEmpty) {
          final position = _scroll!.position;
          final target = RenderAbstractViewport.of(
            render,
          ).getOffsetToReveal(render, .15, rect: boxes.first.toRect()).offset;
          _scroll!.jumpTo(
            target.clamp(position.minScrollExtent, position.maxScrollExtent),
          );
          setState(() => _findingDestination = false);
          return;
        }
      }
      final position = _scroll!.position;
      final next = (position.pixels + position.viewportDimension * .85).clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      );
      if (range == null || next <= position.pixels) {
        setState(() => _findingDestination = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.seerahAnnotationPassageUnavailable),
          ),
        );
        return;
      }
      _scroll!.jumpTo(next);
      WidgetsBinding.instance.addPostFrameCallback(reveal);
      WidgetsBinding.instance.ensureVisualUpdate();
    }

    WidgetsBinding.instance.addPostFrameCallback(reveal);
  }

  void _onScroll() {
    if (!(_scroll?.hasClients ?? false)) return;
    _latestOffset = _scroll!.offset.clamp(0, double.infinity);
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 750), _saveOffset);
  }

  void _saveOffset() {
    _saveTimer?.cancel();
    final prefs = _prefs;
    if (prefs != null && prefs.get(_offsetKey) != _latestOffset) {
      unawaited(prefs.setDouble(_offsetKey, _latestOffset));
    }
  }

  bool _onScrollMetricsChanged(ScrollMetricsNotification notification) {
    if (notification.depth != 0 ||
        (!notification.metrics.outOfRange &&
            notification.metrics.pixels.isFinite) ||
        _offsetClampQueued) {
      return false;
    }
    // A saved pixel position may belong to expanded study aids, larger text,
    // or another viewport. Wait for the current slivers to finish layout, then
    // correct only invalid positions; ordinary deep-topic restoration is exact.
    _offsetClampQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _offsetClampQueued = false;
      final controller = _scroll;
      if (!mounted || controller == null || !controller.hasClients) return;
      final position = controller.position;
      if (!position.hasContentDimensions) return;
      final corrected = position.pixels.isFinite
          ? position.pixels.clamp(
              position.minScrollExtent,
              position.maxScrollExtent,
            )
          : position.minScrollExtent;
      if (corrected != position.pixels) controller.jumpTo(corrected);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
    return false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _saveOffset();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _saveOffset();
    _scroll?.removeListener(_onScroll);
    _scroll?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<TopicModel>(
    future: _topic,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Center(
          child: TextButton(
            onPressed: () => setState(() {
              _topic = _load();
            }),
            child: Text(context.l10n.commonRetry),
          ),
        );
      }
      if (!snapshot.hasData) {
        return Center(
          child: CircularProgressIndicator(
            color: widget.palette.accent,
            strokeWidth: 2,
          ),
        );
      }
      final passage = _passage(context, snapshot.requireData);
      return Stack(
        children: [
          Opacity(opacity: _findingDestination ? 0 : 1, child: passage),
          if (_findingDestination)
            Positioned.fill(
              child: ColoredBox(
                color: widget.palette.bg,
                child: Center(
                  child: CircularProgressIndicator(
                    color: widget.palette.accent,
                    strokeWidth: 2,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );

  Widget _passage(BuildContext context, TopicModel topic) {
    final p = widget.palette;
    _queueDestination(topic);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: NotificationListener<ScrollMetricsNotification>(
          onNotification: _onScrollMetricsChanged,
          child: SelectionArea(
            key: _selectionArea,
            onSelectionChanged: (content) {
              _selectedText = content?.plainText ?? '';
              if (_selectedText.isEmpty) _selections.clear();
            },
            contextMenuBuilder: (context, region) =>
                _selectionToolbar(context, region, topic),
            child: CustomScrollView(
              key: const Key('seerah-reading-scroll'),
              controller: _scroll,
              // Kept for the project's Flutter 3.38 SDK.
              // ignore: deprecated_member_use
              cacheExtent: 200,
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(28, 36, 28, 0),
                  sliver: SliverToBoxAdapter(
                    child: SelectionContainer.disabled(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            context.l10n.libraryChapterNumber(
                              widget.chapterNumber,
                            ),
                            style: SeerahType.label(
                              context,
                              p,
                              size: 12,
                              color: p.accent,
                              weight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.chapterTitle,
                            textDirection: TextDirection.ltr,
                            style: SeerahType.body(
                              p,
                              size: 13,
                              height: 1.5,
                            ).copyWith(color: p.textMuted),
                          ),
                          const SizedBox(height: 22),
                          Directionality(
                            key: const Key('seerah-source-content'),
                            textDirection: TextDirection.ltr,
                            child: Text(
                              topic.title,
                              key: const Key('seerah-topic-title'),
                              style:
                                  SeerahType.body(
                                    p,
                                    size: widget.fontSize + 14,
                                    height: 1.18,
                                  ).copyWith(
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -0.6,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          ReligiousContentNotice.source(
                            language: widget.sourceLanguage,
                            color: p.textMuted,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  sliver: SliverList.builder(
                    itemCount: topic.paragraphs.length,
                    itemBuilder: (context, index) =>
                        _paragraph(topic.paragraphs[index], topic),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(28, 12, 28, 40),
                  sliver: SliverToBoxAdapter(
                    child: SelectionContainer.disabled(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (topic.hasStudyAids) ...[
                            Divider(height: 1, color: p.divider),
                            Semantics(
                              expanded: _studyOpen,
                              child: InkWell(
                                key: const Key('seerah-study-aids'),
                                onTap: () => setState(() {
                                  _studyOpen = !_studyOpen;
                                  _study = _studyOpen
                                      ? ref
                                            .read(seerahRepositoryProvider)
                                            .loadStudyAids(topic)
                                      : null;
                                }),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 20,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          context.l10n.seerahStudyAids,
                                          style: SeerahType.label(
                                            context,
                                            p,
                                            size: 15,
                                            weight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(
                                        _studyOpen
                                            ? Icons.remove_rounded
                                            : Icons.add_rounded,
                                        size: 20,
                                        color: p.textMuted,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (_studyOpen)
                              FutureBuilder<TopicModel>(
                                future: _study,
                                builder: (context, snapshot) {
                                  if (snapshot.hasError) {
                                    return Text(
                                      context.l10n.libraryBookLoadError,
                                      style: SeerahType.label(context, p),
                                    );
                                  }
                                  if (!snapshot.hasData) {
                                    return const Padding(
                                      padding: EdgeInsets.all(20),
                                      child: Center(
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    );
                                  }
                                  return _studyAids(
                                    context,
                                    snapshot.requireData,
                                  );
                                },
                              ),
                            Divider(height: 1, color: p.divider),
                          ],
                          const SizedBox(height: 32),
                          if (widget.nextTitle != null) ...[
                            Text(
                              widget.nextTitle!,
                              textDirection: TextDirection.ltr,
                              style: SeerahType.body(p, size: 20, height: 1.35),
                            ),
                            const SizedBox(height: 16),
                          ],
                          FilledButton(
                            key: Key(
                              widget.onNext != null
                                  ? 'seerah-next-topic'
                                  : 'seerah-finish-reading',
                            ),
                            onPressed: widget.onNext ?? widget.onFinish,
                            style: seerahPrimaryStyle(p),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.onNext != null
                                        ? context.l10n.seerahNextSection
                                        : context.l10n.seerahFinishReading,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Icon(
                                  Directionality.of(context) ==
                                          TextDirection.rtl
                                      ? Icons.arrow_back_rounded
                                      : Icons.arrow_forward_rounded,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _paragraph(ParagraphModel paragraph, TopicModel topic) {
    final p = widget.palette;
    final heading = paragraph.type == 'heading';
    final quote = paragraph.type == 'quote' || paragraph.type == 'quran';
    var style = SeerahType.body(
      p,
      size: widget.fontSize,
      height: widget.lineHeight,
    );
    if (heading) {
      style = style.copyWith(
        fontSize: widget.fontSize + (paragraph.level <= 2 ? 5 : 2),
        fontWeight: FontWeight.w600,
        height: 1.4,
      );
    }
    if (quote) style = style.copyWith(fontStyle: FontStyle.italic);
    if (paragraph.type == 'reference') {
      style = style.copyWith(fontSize: widget.fontSize - 2, color: p.textMuted);
    }
    Widget child = AnnotatedSeerahParagraph(
      key: paragraph.id == widget.initialAnnotation?.paragraphId
          ? _destinationParagraph
          : ValueKey('annotation-block-${paragraph.id}'),
      paragraph: paragraph,
      topicId: topic.id,
      language: widget.sourceLanguage,
      sourceHash: topic.contentHash,
      palette: p,
      style: style,
      fontSize: widget.fontSize,
      destination: widget.initialAnnotation,
      onSelectionChanged: (selection) {
        if (selection == null) {
          _selections.remove(paragraph.id);
        } else {
          _selections[paragraph.id] = selection;
        }
      },
    );
    final list = paragraph.list;
    if (list != null) {
      final ordinal = (list['index'] as int? ?? 1).clamp(1, 10000);
      final alphabetic = list['marker'] == 'a' || list['marker'] == 'A';
      final marker = list['continuation'] == true
          ? ''
          : list['kind'] != 'ordered'
          ? '•'
          : alphabetic && ordinal <= 26
          ? '${String.fromCharCode((list['marker'] == 'A' ? 64 : 96) + ordinal)}.'
          : '$ordinal.';
      child = Padding(
        padding: EdgeInsets.only(
          left: (list['depth'] as int? ?? 0).clamp(0, 4) * 16.0,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width:
                  MediaQuery.textScalerOf(context).scale(widget.fontSize) *
                  (marker.length > 3 ? 2.8 : 1.9),
              child: Text(
                marker,
                style: style,
                textDirection: TextDirection.ltr,
              ),
            ),
            Expanded(child: child),
          ],
        ),
      );
    }
    if (quote) {
      child = Container(
        padding: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: p.divider, width: 2)),
        ),
        child: child,
      );
    }
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: EdgeInsets.only(
          top: heading ? 12 : 0,
          bottom: heading ? 16 : 20,
        ),
        child: child,
      ),
    );
  }

  Widget _studyAids(BuildContext context, TopicModel topic) {
    final p = widget.palette;
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Text(
        text,
        style: SeerahType.label(context, p, size: 12, weight: FontWeight.w600),
      ),
    );
    Widget prose(String text) => Directionality(
      textDirection: TextDirection.ltr,
      child: SelectableText(
        text,
        style: SeerahType.body(
          p,
          size: widget.fontSize,
          height: widget.lineHeight,
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.libraryStudyAidDisclaimer,
            style: SeerahType.label(
              context,
              p,
              size: 13,
              color: p.textMuted,
            ).copyWith(height: 1.6),
          ),
          if (topic.topicSummary.isNotEmpty) ...[
            label(context.l10n.librarySUMMARY),
            prose(topic.topicSummary),
          ],
          if (topic.keyPoints.isNotEmpty) ...[
            label(context.l10n.libraryKEYLEARNINGS),
            for (final point in topic.keyPoints)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: prose(point),
              ),
          ],
          if (topic.quiz.isNotEmpty) ...[
            label(context.l10n.libraryCOMPREHENSION),
            KindleQuizWidget(
              key: ValueKey('seerah-quiz-${topic.id}'),
              questions: topic.quiz,
              persistenceKey: '${topic.id}:${topic.contentHash}',
              palette: p,
              fontSize: widget.fontSize,
              lineHeight: widget.lineHeight,
            ),
          ],
        ],
      ),
    );
  }
}

/// A deliberate, untimed quiz. Feedback remains visible until the reader
/// chooses to continue, so accessibility settings never race a timer.
class KindleQuizWidget extends StatefulWidget {
  final List<QuizQuestion> questions;
  final ReaderPalette palette;
  final double fontSize;
  final double lineHeight;
  final String persistenceKey;

  const KindleQuizWidget({
    super.key,
    required this.questions,
    required this.palette,
    required this.fontSize,
    required this.lineHeight,
    this.persistenceKey = '',
  });

  @override
  State<KindleQuizWidget> createState() => _KindleQuizWidgetState();
}

class _KindleQuizWidgetState extends State<KindleQuizWidget> {
  int _index = 0;
  int _correct = 0;
  String? _selected;
  bool _finished = false;
  final _answers = <String, String>{};
  SharedPreferences? _prefs;
  bool _interacted = false;
  int _restoreRevision = 0;
  String get _key => 'seerah_reader_quiz_${widget.persistenceKey}';

  @override
  void initState() {
    super.initState();
    if (widget.persistenceKey.isNotEmpty) _restore();
  }

  Future<void> _restore() async {
    final revision = ++_restoreRevision;
    final key = _key;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || revision != _restoreRevision || _interacted) return;
    _prefs = prefs;
    if (widget.questions.isEmpty) return;
    try {
      final raw = prefs.getString(key);
      if (raw == null) return;
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final saved = (data['answers'] as Map<String, dynamic>)
          .cast<String, String>();
      final answers = <String, String>{};
      for (final question in widget.questions) {
        final answer = saved[question.id];
        if (answer != null && question.options.contains(answer)) {
          answers[question.id] = answer;
        }
      }
      final index = ((data['index'] as int?) ?? 0).clamp(
        0,
        widget.questions.length - 1,
      );
      setState(() {
        _answers
          ..clear()
          ..addAll(answers);
        _index = index;
        _selected = _answers[widget.questions[_index].id];
        _correct = widget.questions
            .where((q) => _answers[q.id] == q.answer)
            .length;
        _finished =
            data['finished'] == true &&
            _answers.length == widget.questions.length;
      });
    } on FormatException {
      /* A corrupt optional quiz never blocks reading. */
    } on TypeError {
      /* Retain the current original text and a fresh quiz. */
    }
  }

  void _persist() {
    if (widget.persistenceKey.isEmpty) return;
    final key = _key;
    final value = jsonEncode({
      'answers': _answers,
      'index': _index,
      'finished': _finished,
    });
    final prefs = _prefs;
    if (prefs != null) {
      unawaited(prefs.setString(key, value));
    } else {
      unawaited(
        SharedPreferences.getInstance().then((p) => p.setString(key, value)),
      );
    }
  }

  @override
  void didUpdateWidget(covariant KindleQuizWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.persistenceKey != widget.persistenceKey ||
        !_sameQuestions(oldWidget.questions, widget.questions)) {
      _restoreRevision++;
      _clearState();
      _interacted = false;
      if (widget.persistenceKey.isNotEmpty) _restore();
    }
  }

  bool _sameQuestions(List<QuizQuestion> before, List<QuizQuestion> after) {
    if (identical(before, after)) return true;
    if (before.length != after.length) return false;
    for (var i = 0; i < before.length; i++) {
      final a = before[i], b = after[i];
      if (a.id != b.id ||
          a.question != b.question ||
          a.answer != b.answer ||
          a.explanation != b.explanation ||
          a.sourceParagraphId != b.sourceParagraphId ||
          !listEquals(a.options, b.options)) {
        return false;
      }
    }
    return true;
  }

  void _clearState() {
    _index = 0;
    _correct = 0;
    _selected = null;
    _finished = false;
    _answers.clear();
  }

  void _resetState() {
    _clearState();
    _interacted = true;
    _persist();
  }

  void _pick(String answer) {
    if (_selected != null) return;
    _interacted = true;
    setState(() {
      _selected = answer;
      _answers[widget.questions[_index].id] = answer;
      _correct = widget.questions
          .where((q) => _answers[q.id] == q.answer)
          .length;
    });
    _persist();
  }

  void _nextQuestion() {
    if (_selected == null) return;
    _interacted = true;
    setState(() {
      if (_index + 1 < widget.questions.length) {
        _index++;
        _selected = _answers[widget.questions[_index].id];
      } else {
        _finished = true;
      }
    });
    _persist();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.questions.isEmpty) return const SizedBox.shrink();
    final p = widget.palette;
    if (_finished) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.libraryCorrectScore(_correct, widget.questions.length),
            style: SeerahType.title(context, p, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            _correct / widget.questions.length >= 0.8
                ? context.l10n.libraryExcellentMastery
                : context.l10n.libraryKeepStudyingYouWillGetThere,
            style: SeerahType.label(context, p, size: 15, color: p.textMuted),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => setState(_resetState),
              style: TextButton.styleFrom(foregroundColor: p.accent),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(context.l10n.libraryRetryQuiz),
            ),
          ),
        ],
      );
    }
    final question = widget.questions[_index];
    final answered = _selected != null;
    final isCorrect = _selected == question.answer;
    final correctColor = p.isDark
        ? const Color(0xFFB1C5AD)
        : const Color(0xFF3E634B);
    final incorrectColor = p.isDark
        ? const Color(0xFFE4A99E)
        : const Color(0xFF9C443B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.libraryQuestionProgress(
            _index + 1,
            widget.questions.length,
          ),
          style: SeerahType.label(context, p, color: p.textMuted),
        ),
        const SizedBox(height: 14),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                question.question,
                style: SeerahType.body(
                  p,
                  size: widget.fontSize,
                  height: 1.5,
                ).copyWith(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 18),
              for (final option in question.options.asMap().entries)
                Semantics(
                  selected: _selected == option.value,
                  child: InkWell(
                    onTap: answered ? null : () => _pick(option.value),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 56),
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: _selected == option.value ? p.surface : null,
                        border: Border(bottom: BorderSide(color: p.divider)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(
                              String.fromCharCode(65 + option.key),
                              style: SeerahType.label(
                                context,
                                p,
                                color: p.textMuted,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              option.value,
                              style: SeerahType.body(
                                p,
                                size: widget.fontSize - 1,
                                height: 1.5,
                              ),
                            ),
                          ),
                          if (answered && option.value == question.answer) ...[
                            const SizedBox(width: 12),
                            Icon(
                              Icons.check_rounded,
                              size: 20,
                              color: correctColor,
                            ),
                          ] else if (_selected == option.value) ...[
                            const SizedBox(width: 12),
                            Icon(
                              Icons.close_rounded,
                              size: 20,
                              color: incorrectColor,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (answered) ...[
          const SizedBox(height: 16),
          Semantics(
            liveRegion: true,
            child: Text(
              isCorrect
                  ? context.l10n.seerahCorrectAnswer
                  : context.l10n.seerahIncorrectAnswer,
              style: SeerahType.label(
                context,
                p,
                size: 14,
                color: isCorrect ? correctColor : incorrectColor,
                weight: FontWeight.w600,
              ),
            ),
          ),
          if (question.explanation.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              question.explanation,
              textDirection: TextDirection.ltr,
              style: SeerahType.body(p, size: widget.fontSize - 1, height: 1.5),
            ),
            if (question.sourceParagraphId.isNotEmpty)
              Text(
                question.sourceParagraphId,
                textDirection: TextDirection.ltr,
                style: SeerahType.label(context, p, size: 11),
              ),
          ],
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              key: const Key('seerah-next-question'),
              onPressed: _nextQuestion,
              style: TextButton.styleFrom(
                foregroundColor: p.accent,
                minimumSize: const Size(48, 48),
              ),
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(
                _index + 1 < widget.questions.length
                    ? context.l10n.seerahNextQuestion
                    : context.l10n.seerahQuizResults,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
