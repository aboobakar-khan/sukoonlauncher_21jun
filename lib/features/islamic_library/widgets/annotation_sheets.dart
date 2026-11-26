import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../models/book_models.dart';
import '../models/reader_annotation.dart';
import '../providers/annotations_provider.dart';
import '../providers/reader_settings_provider.dart';
import 'seerah_ui.dart';

/// A draft remains in this sheet when its caller cannot persist it.
Future<String?> showSeerahNoteEditor(
  BuildContext context, {
  required String quote,
  required ReaderPalette palette,
  String initialNote = '',
  Future<bool> Function(String note)? onSave,
}) => showModalBottomSheet<String>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: Colors.transparent,
  builder: (_) => _NoteEditor(
    quote: quote,
    palette: palette,
    initialNote: initialNote,
    onSave: onSave,
  ),
);

Future<void> showSeerahNoteSheet(
  BuildContext context, {
  required ReaderAnnotation annotation,
  required ReaderPalette palette,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: Colors.transparent,
  builder: (_) => _NoteSheet(annotation: annotation, palette: palette),
);

/// Returns an exact saved anchor; the reader resolves it against source prose.
Future<ReaderAnnotation?> showSeerahAnnotationsSheet(
  BuildContext context, {
  required BookModel book,
  required ReaderPalette palette,
}) => showModalBottomSheet<ReaderAnnotation>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: Colors.transparent,
  builder: (_) => _AnnotationsSheet(book: book, palette: palette),
);

class _Sheet extends StatelessWidget {
  final String title;
  final ReaderPalette palette;
  final Widget child;
  final Widget? actions;
  final bool canClose;

  const _Sheet({
    required this.title,
    required this.palette,
    required this.child,
    this.actions,
    this.canClose = true,
  });

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: Material(
        color: palette.bg,
        clipBehavior: Clip.antiAlias,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: (MediaQuery.sizeOf(context).height - keyboard) * .9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 16, 8, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: SeerahType.title(context, palette, size: 28),
                        ),
                      ),
                      SeerahIconButton(
                        icon: Icons.close_rounded,
                        tooltip: context.l10n.commonClose,
                        onPressed: canClose
                            ? () => Navigator.of(context).pop()
                            : null,
                        palette: palette,
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: palette.divider),
                Flexible(child: child),
                if (actions != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: actions!,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Quote extends StatelessWidget {
  final String text;
  final ReaderPalette palette;
  const _Quote(this.text, this.palette);

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      border: BorderDirectional(
        start: BorderSide(color: palette.divider, width: 2),
      ),
    ),
    padding: const EdgeInsetsDirectional.only(start: 16),
    child: Text(
      text,
      textDirection: TextDirection.ltr,
      maxLines: 5,
      overflow: TextOverflow.ellipsis,
      style: SeerahType.body(palette, size: 17, height: 1.55),
    ),
  );
}

class _NoteEditor extends StatefulWidget {
  final String quote, initialNote;
  final ReaderPalette palette;
  final Future<bool> Function(String)? onSave;
  const _NoteEditor({
    required this.quote,
    required this.initialNote,
    required this.palette,
    this.onSave,
  });
  @override
  State<_NoteEditor> createState() => _NoteEditorState();
}

class _NoteEditorState extends State<_NoteEditor> {
  late final _controller = TextEditingController(text: widget.initialNote);
  bool _saving = false, _failed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final note = _controller.text.trim();
    if (_saving || note.isEmpty) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    var saved = false;
    try {
      saved = await widget.onSave?.call(note) ?? true;
    } catch (_) {
      saved = false;
    }
    if (!mounted) return;
    if (saved) {
      Navigator.of(context).pop(note);
    } else {
      setState(() {
        _saving = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return PopScope(
      canPop: !_saving,
      child: _Sheet(
        title: widget.initialNote.isEmpty
            ? context.l10n.seerahAddNote
            : context.l10n.seerahAnnotationNote,
        palette: p,
        canClose: !_saving,
        actions: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: FilledButton(
            key: const Key('seerah-note-save'),
            onPressed: _saving || _controller.text.trim().isEmpty
                ? null
                : _save,
            style: seerahPrimaryStyle(p),
            child: _saving
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: p.bg,
                    ),
                  )
                : Text(context.l10n.commonSave),
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Quote(widget.quote, p),
              const SizedBox(height: 24),
              TextField(
                key: const Key('seerah-note-input'),
                controller: _controller,
                autofocus: true,
                enabled: !_saving,
                minLines: 3,
                maxLines: 7,
                textCapitalization: TextCapitalization.sentences,
                style: SeerahType.label(context, p, size: 16, color: p.text),
                cursorColor: p.accent,
                onChanged: (_) => setState(() => _failed = false),
                decoration: InputDecoration(
                  labelText: context.l10n.seerahAnnotationNote,
                  hintText: context.l10n.seerahNoteHint,
                  labelStyle: SeerahType.label(context, p),
                  hintStyle: SeerahType.label(context, p),
                  alignLabelWithHint: true,
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: p.divider),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: p.accent),
                  ),
                ),
              ),
              if (_failed)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      context.l10n.seerahAnnotationSaveError,
                      key: const Key('seerah-note-save-error'),
                      style: SeerahType.label(context, p),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoteSheet extends ConsumerStatefulWidget {
  final ReaderAnnotation annotation;
  final ReaderPalette palette;
  const _NoteSheet({required this.annotation, required this.palette});
  @override
  ConsumerState<_NoteSheet> createState() => _NoteSheetState();
}

class _NoteSheetState extends ConsumerState<_NoteSheet> {
  bool _saving = false, _failed = false;

  Future<void> _deleteNote() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    final saved = await ref
        .read(readerAnnotationsProvider.notifier)
        .setNote(widget.annotation.id, '');
    if (!mounted) return;
    if (saved) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _saving = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final state = ref.watch(readerAnnotationsProvider);
    final annotation =
        state.annotations
            .where((a) => a.id == widget.annotation.id)
            .firstOrNull ??
        widget.annotation;
    return PopScope(
      canPop: !_saving,
      child: _Sheet(
        title: context.l10n.seerahAnnotationNote,
        palette: p,
        canClose: !_saving,
        actions: Wrap(
          alignment: WrapAlignment.end,
          spacing: 12,
          children: [
            TextButton(
              key: const Key('seerah-note-delete'),
              onPressed: _saving ? null : _deleteNote,
              style: TextButton.styleFrom(
                foregroundColor: p.textMuted,
                minimumSize: const Size(48, 48),
              ),
              child: Text(context.l10n.seerahRemoveNote),
            ),
            TextButton.icon(
              key: const Key('seerah-note-edit'),
              onPressed: _saving
                  ? null
                  : () => showSeerahNoteEditor(
                      context,
                      quote: annotation.quote,
                      initialNote: annotation.note,
                      palette: p,
                      onSave: (note) => ref
                          .read(readerAnnotationsProvider.notifier)
                          .setNote(annotation.id, note),
                    ),
              style: TextButton.styleFrom(
                foregroundColor: p.accent,
                minimumSize: const Size(48, 48),
              ),
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: Text(context.l10n.commonEdit),
            ),
          ],
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Quote(annotation.quote, p),
              const SizedBox(height: 24),
              Text(
                annotation.note,
                key: const Key('seerah-note-body'),
                style: SeerahType.label(context, p, size: 16, color: p.text),
              ),
              if (_failed) ...[
                const SizedBox(height: 16),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    context.l10n.seerahAnnotationSaveError,
                    style: SeerahType.label(context, p),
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

class _AnnotationsSheet extends ConsumerStatefulWidget {
  final BookModel book;
  final ReaderPalette palette;
  const _AnnotationsSheet({required this.book, required this.palette});
  @override
  ConsumerState<_AnnotationsSheet> createState() => _AnnotationsSheetState();
}

class _AnnotationsSheetState extends ConsumerState<_AnnotationsSheet> {
  final _busy = <String>{};
  bool _failed = false;
  late final _locations = {
    for (final chapter in widget.book.chapters)
      for (final topic in chapter.topics) topic.id: (chapter, topic),
  };

  Future<void> _remove(ReaderAnnotation annotation) async {
    if (_busy.contains(annotation.id)) return;
    setState(() {
      _busy.add(annotation.id);
      _failed = false;
    });
    final saved = await ref
        .read(readerAnnotationsProvider.notifier)
        .remove(annotation.id);
    if (!mounted) return;
    setState(() {
      _busy.remove(annotation.id);
      _failed = !saved;
    });
  }

  Future<void> _edit(ReaderAnnotation annotation) async {
    if (annotation.hasNote) {
      await showSeerahNoteSheet(
        context,
        annotation: annotation,
        palette: widget.palette,
      );
    } else {
      await showSeerahNoteEditor(
        context,
        quote: annotation.quote,
        palette: widget.palette,
        onSave: (note) => ref
            .read(readerAnnotationsProvider.notifier)
            .setNote(annotation.id, note),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final state = ref.watch(readerAnnotationsProvider);
    final language = normalizeAnnotationLanguage(widget.book.language);
    final annotations =
        state.annotations
            .where((annotation) => annotation.language == language)
            .toList()
          ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    Widget body;
    if (state.isLoading) {
      body = Padding(
        padding: const EdgeInsets.all(48),
        child: Center(
          child: CircularProgressIndicator(color: p.accent, strokeWidth: 2),
        ),
      );
    } else if (state.loadError != null) {
      body = Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.l10n.seerahAnnotationsLoadError,
              style: SeerahType.label(context, p, size: 15),
            ),
            TextButton(
              onPressed: () =>
                  ref.read(readerAnnotationsProvider.notifier).retryLoad(),
              style: TextButton.styleFrom(foregroundColor: p.accent),
              child: Text(context.l10n.commonRetry),
            ),
          ],
        ),
      );
    } else if (annotations.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 48),
        child: Text(
          context.l10n.seerahAnnotationsEmpty,
          key: const Key('seerah-annotations-empty'),
          style: SeerahType.label(context, p, size: 16),
        ),
      );
    } else {
      body = ListView.separated(
        key: const Key('seerah-annotations-list'),
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: annotations.length,
        separatorBuilder: (_, _) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Divider(height: 1, color: p.divider),
        ),
        itemBuilder: (context, index) {
          final annotation = annotations[index];
          final location = _locations[annotation.topicId];
          final busy = _busy.contains(annotation.id);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InkWell(
                key: ValueKey('seerah-annotation-${annotation.id}'),
                onTap: busy || location == null
                    ? null
                    : () => Navigator.of(context).pop(annotation),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          if (annotation.highlightColor != null) ...[
                            ExcludeSemantics(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: _color(annotation.highlightColor!),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Text(
                              location == null
                                  ? context
                                        .l10n
                                        .seerahAnnotationPassageUnavailable
                                  : '${context.l10n.libraryChapterNumber(location.$1.number)} · ${location.$2.title}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: SeerahType.label(context, p, size: 12),
                            ),
                          ),
                          if (location != null)
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 18,
                              color: p.textMuted,
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        annotation.quote,
                        textDirection: TextDirection.ltr,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: SeerahType.body(p, size: 18, height: 1.55),
                      ),
                      if (annotation.hasNote) ...[
                        const SizedBox(height: 12),
                        Text(
                          annotation.note,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: SeerahType.label(context, p, size: 14),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 12, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (annotation.hasHighlight)
                      IconButton(
                        key: ValueKey(
                          'seerah-highlight-remove-${annotation.id}',
                        ),
                        tooltip: context.l10n.seerahRemoveHighlight,
                        color: p.textMuted,
                        constraints: const BoxConstraints(
                          minWidth: 48,
                          minHeight: 48,
                        ),
                        onPressed: busy
                            ? null
                            : () async {
                                setState(() {
                                  _busy.add(annotation.id);
                                  _failed = false;
                                });
                                final saved = await ref
                                    .read(readerAnnotationsProvider.notifier)
                                    .setHighlight(annotation.id, null);
                                if (!context.mounted) return;
                                setState(() {
                                  _busy.remove(annotation.id);
                                  _failed = !saved;
                                });
                              },
                        icon: const Icon(
                          Icons.format_color_reset_rounded,
                          size: 20,
                        ),
                      ),
                    IconButton(
                      key: ValueKey('seerah-annotation-edit-${annotation.id}'),
                      tooltip: annotation.hasNote
                          ? context.l10n.commonEdit
                          : context.l10n.seerahAddNote,
                      color: p.textMuted,
                      constraints: const BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      onPressed: busy ? null : () => _edit(annotation),
                      icon: const Icon(Icons.edit_note_rounded, size: 22),
                    ),
                    IconButton(
                      key: ValueKey(
                        'seerah-annotation-delete-${annotation.id}',
                      ),
                      tooltip: context.l10n.seerahDeleteAnnotation,
                      color: p.textMuted,
                      constraints: const BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      onPressed: busy ? null : () => _remove(annotation),
                      icon: const Icon(Icons.delete_outline_rounded, size: 20),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      );
    }
    return _Sheet(
      title: context.l10n.seerahHighlightsNotes,
      palette: p,
      actions: _failed
          ? Semantics(
              liveRegion: true,
              child: Text(
                context.l10n.seerahAnnotationSaveError,
                style: SeerahType.label(context, p),
              ),
            )
          : null,
      child: body,
    );
  }
}

Color _color(AnnotationHighlightColor color) => switch (color) {
  AnnotationHighlightColor.yellow => const Color(0xFFE4C658),
  AnnotationHighlightColor.green => const Color(0xFF72B985),
  AnnotationHighlightColor.blue => const Color(0xFF6FA9CE),
  AnnotationHighlightColor.pink => const Color(0xFFCF82A2),
  AnnotationHighlightColor.orange => const Color(0xFFD89B58),
};
