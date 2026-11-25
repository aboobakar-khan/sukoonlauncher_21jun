import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../widgets/religious_content_notice.dart';
import '../models/book_models.dart';
import '../providers/reader_settings_provider.dart';
import 'seerah_ui.dart';

/// One continuous, selectable section. There are no gestures that navigate
/// away from the text: the next section is an explicit action at its end.
class SeerahTopicPage extends StatefulWidget {
  final TopicModel topic;
  final ReaderPalette palette;
  final double fontSize;
  final double lineHeight;
  final String chapterTitle;
  final int chapterNumber;
  final String sourceLanguage;
  final String? nextTitle;
  final VoidCallback? onNext;
  final VoidCallback onFinish;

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
  });

  @override
  State<SeerahTopicPage> createState() => _SeerahTopicPageState();
}

class _SeerahTopicPageState extends State<SeerahTopicPage> {
  bool _studyOpen = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final topic = widget.topic;
    final hasStudyAids =
        topic.topicSummary.isNotEmpty ||
        topic.keyPoints.isNotEmpty ||
        topic.quiz.isNotEmpty;

    return SingleChildScrollView(
      key: const Key('seerah-reading-scroll'),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(28, 36, 28, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.l10n.libraryChapterNumber(widget.chapterNumber),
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
                  style: SeerahType.body(p, size: 13, height: 1.5)
                      .copyWith(color: p.textMuted),
                ),
                const SizedBox(height: 22),
                Directionality(
                  key: const Key('seerah-source-content'),
                  textDirection: TextDirection.ltr,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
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
                      const SizedBox(height: 24),
                      ReligiousContentNotice.source(
                        language: widget.sourceLanguage,
                        color: p.textMuted,
                      ),
                      for (final paragraph in topic.paragraphs)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: SelectableText(
                            paragraph.text,
                            key: ValueKey('seerah-paragraph-${paragraph.id}'),
                            textAlign: TextAlign.start,
                            style: SeerahType.body(
                              p,
                              size: widget.fontSize,
                              height: widget.lineHeight,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                if (hasStudyAids) ...[
                  Divider(height: 1, color: p.divider),
                  Semantics(
                    expanded: _studyOpen,
                    child: InkWell(
                      key: const Key('seerah-study-aids'),
                      onTap: () => setState(() => _studyOpen = !_studyOpen),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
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
                  if (_studyOpen) _studyAids(context),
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
                  style: FilledButton.styleFrom(
                    foregroundColor: p.bg,
                    backgroundColor: p.accent,
                    minimumSize: const Size.fromHeight(56),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    textStyle: SeerahType.label(context, p, size: 15),
                  ),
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
                      const Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _studyAids(BuildContext context) {
    final p = widget.palette;
    final topic = widget.topic;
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
            const SizedBox(height: 28),
            Text(
              context.l10n.librarySUMMARY,
              style: SeerahType.label(
                context,
                p,
                size: 12,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Directionality(
              textDirection: TextDirection.ltr,
              child: SelectableText(
                topic.topicSummary,
                style: SeerahType.body(
                  p,
                  size: widget.fontSize,
                  height: widget.lineHeight,
                ),
              ),
            ),
          ],
          if (topic.keyPoints.isNotEmpty) ...[
            const SizedBox(height: 28),
            Text(
              context.l10n.libraryKEYLEARNINGS,
              style: SeerahType.label(
                context,
                p,
                size: 12,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                children: [
                  for (final entry in topic.keyPoints.asMap().entries)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              '${entry.key + 1}'.padLeft(2, '0'),
                              style: SeerahType.label(
                                context,
                                p,
                                color: p.textMuted,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: SelectableText(
                              entry.value,
                              style: SeerahType.body(
                                p,
                                size: widget.fontSize,
                                height: widget.lineHeight,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (topic.quiz.isNotEmpty) ...[
            const SizedBox(height: 28),
            Text(
              context.l10n.libraryCOMPREHENSION,
              style: SeerahType.label(
                context,
                p,
                size: 12,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            KindleQuizWidget(
              key: ValueKey('seerah-quiz-${topic.id}'),
              questions: topic.quiz,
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

  const KindleQuizWidget({
    super.key,
    required this.questions,
    required this.palette,
    required this.fontSize,
    required this.lineHeight,
  });

  @override
  State<KindleQuizWidget> createState() => _KindleQuizWidgetState();
}

class _KindleQuizWidgetState extends State<KindleQuizWidget> {
  int _index = 0;
  int _correct = 0;
  String? _selected;
  bool _finished = false;

  @override
  void didUpdateWidget(covariant KindleQuizWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.questions, widget.questions)) _resetState();
  }

  void _resetState() {
    _index = 0;
    _correct = 0;
    _selected = null;
    _finished = false;
  }

  void _pick(String answer) {
    if (_selected != null) return;
    setState(() {
      _selected = answer;
      if (answer == widget.questions[_index].answer) _correct++;
    });
  }

  void _nextQuestion() {
    if (_selected == null) return;
    setState(() {
      if (_index + 1 < widget.questions.length) {
        _index++;
        _selected = null;
      } else {
        _finished = true;
      }
    });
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
