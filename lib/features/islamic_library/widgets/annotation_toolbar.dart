import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../models/reader_annotation.dart';
import '../providers/reader_settings_provider.dart';
import 'annotated_paragraph.dart';
import 'seerah_ui.dart';

/// The system positions this compact menu above Flutter's native selection.
/// Only highlighting, copying and adding a personal note are offered.
class SeerahAnnotationToolbar extends StatefulWidget {
  final TextSelectionToolbarAnchors anchors;
  final ReaderPalette palette;
  final ValueChanged<AnnotationHighlightColor> onHighlight;
  final VoidCallback onCopy, onAddNote;

  const SeerahAnnotationToolbar({
    super.key,
    required this.anchors,
    required this.palette,
    required this.onHighlight,
    required this.onCopy,
    required this.onAddNote,
  });

  @override
  State<SeerahAnnotationToolbar> createState() =>
      _SeerahAnnotationToolbarState();
}

class _SeerahAnnotationToolbarState extends State<SeerahAnnotationToolbar> {
  bool _colors = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    String label(AnnotationHighlightColor color) => switch (color) {
      AnnotationHighlightColor.yellow => context.l10n.seerahYellow,
      AnnotationHighlightColor.green => context.l10n.seerahGreen,
      AnnotationHighlightColor.blue => context.l10n.seerahBlue,
      AnnotationHighlightColor.pink => context.l10n.seerahPink,
      AnnotationHighlightColor.orange => context.l10n.seerahOrange,
    };
    return TextSelectionToolbar(
      anchorAbove: widget.anchors.primaryAnchor,
      anchorBelow:
          widget.anchors.secondaryAnchor ?? widget.anchors.primaryAnchor,
      toolbarBuilder: (_, child) => Material(
        color: p.surface,
        elevation: 3,
        shadowColor: Colors.black.withValues(alpha: .15),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: p.divider),
          borderRadius: BorderRadius.circular(8),
        ),
        child: child,
      ),
      children: [
        if (_colors) ...[
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => setState(() => _colors = false),
            color: p.text,
            icon: const Icon(Icons.arrow_back_rounded, size: 19),
          ),
          for (final color in AnnotationHighlightColor.values)
            Semantics(
              button: true,
              label: label(color),
              child: Tooltip(
                message: label(color),
                child: InkWell(
                  key: ValueKey('seerah-highlight-${color.name}'),
                  onTap: () => widget.onHighlight(color),
                  borderRadius: BorderRadius.circular(22),
                  child: SizedBox(
                    width: 44,
                    height: 48,
                    child: Center(
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: seerahHighlightColor(color, false),
                          border: Border.all(
                            color: p.textMuted.withValues(alpha: .5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ] else ...[
          TextButton.icon(
            key: const Key('seerah-selection-highlight'),
            onPressed: () => setState(() => _colors = true),
            style: TextButton.styleFrom(
              foregroundColor: p.text,
              minimumSize: const Size(48, 48),
            ),
            icon: const Icon(Icons.format_color_fill_rounded, size: 18),
            label: Text(
              context.l10n.seerahHighlighter,
              style: SeerahType.label(context, p, color: p.text),
            ),
          ),
          TextButton(
            key: const Key('seerah-selection-copy'),
            onPressed: widget.onCopy,
            style: TextButton.styleFrom(
              foregroundColor: p.text,
              minimumSize: const Size(48, 48),
            ),
            child: Text(
              MaterialLocalizations.of(context).copyButtonLabel,
              style: SeerahType.label(context, p, color: p.text),
            ),
          ),
          TextButton(
            key: const Key('seerah-selection-note'),
            onPressed: widget.onAddNote,
            style: TextButton.styleFrom(
              foregroundColor: p.text,
              minimumSize: const Size(48, 48),
            ),
            child: Text(
              context.l10n.seerahAddNote,
              style: SeerahType.label(context, p, color: p.text),
            ),
          ),
        ],
      ],
    );
  }
}
