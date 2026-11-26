import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/book_models.dart';
import '../models/reader_annotation.dart';
import '../providers/annotations_provider.dart';
import '../providers/reader_settings_provider.dart';
import 'annotation_sheets.dart';
import 'seerah_ui.dart';

Color seerahHighlightColor(AnnotationHighlightColor color, bool dark) {
  final base = switch (color) {
    AnnotationHighlightColor.yellow => const Color(0xFFF0D45C),
    AnnotationHighlightColor.green => const Color(0xFF84C69A),
    AnnotationHighlightColor.blue => const Color(0xFF86B9E7),
    AnnotationHighlightColor.pink => const Color(0xFFEAA0B5),
    AnnotationHighlightColor.orange => const Color(0xFFECAF71),
  };
  return base.withValues(alpha: dark ? .30 : .45);
}

/// One lazily mounted native selectable paragraph. All decoration is TextSpan
/// styling: no inserted characters, widget spans, HTML or source-text changes.
class AnnotatedSeerahParagraph extends ConsumerStatefulWidget {
  final ParagraphModel paragraph;
  final String topicId, language, sourceHash;
  final ReaderPalette palette;
  final TextStyle style;
  final double fontSize;
  final ValueChanged<ReaderAnnotationSelection?> onSelectionChanged;
  final ReaderAnnotation? destination;

  const AnnotatedSeerahParagraph({
    super.key,
    required this.paragraph,
    required this.topicId,
    required this.language,
    required this.sourceHash,
    required this.palette,
    required this.style,
    required this.fontSize,
    required this.onSelectionChanged,
    this.destination,
  });

  @override
  ConsumerState<AnnotatedSeerahParagraph> createState() =>
      _AnnotatedSeerahParagraphState();
}

class _AnnotatedSeerahParagraphState
    extends ConsumerState<AnnotatedSeerahParagraph>
    with AutomaticKeepAliveClientMixin {
  final _selection = SelectionListenerNotifier();
  final _taps = <String, TapGestureRecognizer>{};
  bool _hasSelection = false;

  @override
  bool get wantKeepAlive => _hasSelection;

  @override
  void initState() {
    super.initState();
    _selection.addListener(_selectionChanged);
  }

  void _selectionChanged() {
    if (!_selection.registered) return;
    final range = _selection.selection.range;
    final selected = range != null && range.startOffset != range.endOffset;
    if (selected != _hasSelection) {
      _hasSelection = selected;
      // Retain only an actively selected block while handles move across the
      // viewport; ordinary unselected prose remains fully lazy.
      updateKeepAlive();
    }
    if (range == null || range.startOffset == range.endOffset) {
      widget.onSelectionChanged(null);
      return;
    }
    final start = range.startOffset < range.endOffset
        ? range.startOffset
        : range.endOffset;
    final end = range.startOffset > range.endOffset
        ? range.startOffset
        : range.endOffset;
    if (start < 0 || end > widget.paragraph.text.length) return;
    widget.onSelectionChanged(
      ReaderAnnotationSelection.fromParagraph(
        language: widget.language,
        topicId: widget.topicId,
        paragraphId: widget.paragraph.id,
        text: widget.paragraph.text,
        start: start,
        end: end,
        sourceHash: widget.sourceHash,
      ),
    );
  }

  @override
  void dispose() {
    widget.onSelectionChanged(null);
    _selection.removeListener(_selectionChanged);
    _selection.dispose();
    for (final tap in _taps.values) {
      tap.dispose();
    }
    super.dispose();
  }

  Future<void> _openNotes(List<ReaderAnnotation> notes) async {
    ReaderAnnotation? note;
    if (notes.length == 1) {
      note = notes.single;
    } else {
      note = await showModalBottomSheet<ReaderAnnotation>(
        context: context,
        backgroundColor: widget.palette.bg,
        useSafeArea: true,
        builder: (context) => ListView.builder(
          shrinkWrap: true,
          itemCount: notes.length,
          itemBuilder: (context, index) => ListTile(
            title: Text(
              notes[index].note,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: SeerahType.body(widget.palette, size: 17),
            ),
            onTap: () => Navigator.pop(context, notes[index]),
          ),
        ),
      );
    }
    if (mounted && note != null) {
      await showSeerahNoteSheet(
        context,
        annotation: note,
        palette: widget.palette,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final paragraph = widget.paragraph;
    final annotations = ref
        .watch(readerAnnotationsProvider)
        .forParagraph(widget.language, widget.topicId, paragraph.id);
    final ranges = <({ReaderAnnotation annotation, TextRange range})>[
      for (final annotation in annotations)
        if (annotation.resolveRange(paragraph.text) case final range?)
          (annotation: annotation, range: range),
    ];
    final boundaries = <int>{0, paragraph.text.length};
    final runs = <({int end, TextStyle style})>[];
    var offset = 0;
    // Prepared semantic spans are authoritative only when they flatten to the
    // same exact source string; never let styling drift annotation offsets.
    if (paragraph.spans.map((s) => s.text).join() == paragraph.text) {
      for (final span in paragraph.spans) {
        offset += span.text.length;
        boundaries.add(offset);
        runs.add((
          end: offset,
          style: TextStyle(
            fontWeight: span.bold ? FontWeight.w600 : null,
            fontStyle: span.italic ? FontStyle.italic : null,
            fontSize: span.superscript ? widget.fontSize * .8 : null,
          ),
        ));
      }
    }
    for (final entry in ranges) {
      boundaries.addAll([entry.range.start, entry.range.end]);
    }
    final destination = widget.destination?.resolveRange(paragraph.text);
    if (destination != null) {
      boundaries.addAll([destination.start, destination.end]);
    }
    final sorted = boundaries.toList()..sort();
    final usedTaps = <String>{};
    final spans = <TextSpan>[];
    for (var i = 0; i + 1 < sorted.length; i++) {
      final start = sorted[i], end = sorted[i + 1];
      if (start == end) continue;
      final active =
          ranges
              .where((r) => r.range.start < end && r.range.end > start)
              .map((r) => r.annotation)
              .toList()
            ..sort((a, b) => a.updatedAt.compareTo(b.updatedAt));
      final notes = active.where((a) => a.hasNote).toList();
      final highlight = active.where((a) => a.hasHighlight).lastOrNull;
      var style =
          runs.where((r) => start < r.end).firstOrNull?.style ??
          const TextStyle();
      if (highlight != null) {
        style = style.copyWith(
          backgroundColor: seerahHighlightColor(
            highlight.highlightColor!,
            widget.palette.isDark,
          ),
        );
      } else if (destination != null &&
          destination.start < end &&
          destination.end > start) {
        style = style.copyWith(
          backgroundColor: widget.palette.accent.withValues(alpha: .15),
        );
      }
      TapGestureRecognizer? recognizer;
      if (notes.isNotEmpty) {
        final identity = notes.map((n) => n.id).join(':');
        usedTaps.add(identity);
        recognizer = _taps.putIfAbsent(identity, TapGestureRecognizer.new)
          ..onTap = () => _openNotes(notes);
        final green = widget.palette.isDark
            ? const Color(0xFFA7CDB2)
            : const Color(0xFF315742);
        style = style.copyWith(
          color: green,
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.dotted,
          decorationColor: green,
          decorationThickness: 1.15,
        );
      }
      spans.add(
        TextSpan(
          text: paragraph.text.substring(start, end),
          style: style,
          recognizer: recognizer,
          mouseCursor: notes.isNotEmpty ? SystemMouseCursors.click : null,
        ),
      );
    }
    for (final key in _taps.keys.toList()) {
      if (!usedTaps.contains(key)) _taps.remove(key)!.dispose();
    }
    return SelectionListener(
      selectionNotifier: _selection,
      child: Builder(
        builder: (context) => RichText(
          key: ValueKey('seerah-paragraph-${paragraph.id}'),
          text: TextSpan(style: widget.style, children: spans),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.start,
          textScaler: MediaQuery.textScalerOf(context),
          selectionRegistrar: SelectionContainer.maybeOf(context),
          selectionColor: widget.palette.accent.withValues(alpha: .25),
        ),
      ),
    );
  }
}
