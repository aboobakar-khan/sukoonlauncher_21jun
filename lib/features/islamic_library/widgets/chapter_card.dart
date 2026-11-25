import 'package:flutter/material.dart';
import '../../../l10n/l10n.dart';
import '../models/book_models.dart';
import '../providers/reader_settings_provider.dart';
import 'seerah_ui.dart';

/// A chapter is a line in the contents, rather than a separate card.
class ChapterCard extends StatelessWidget {
  final ChapterModel chapter;
  final ReaderPalette palette;
  final VoidCallback onTap;
  final int index;
  final bool isCurrent;
  final bool completed;

  const ChapterCard({
    super.key,
    required this.chapter,
    required this.palette,
    required this.onTap,
    required this.index,
    this.isCurrent = false,
    this.completed = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final available = chapter.hasContent;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: available ? onTap : null,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 21),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: p.divider)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 38,
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(
                    '${chapter.number}'.padLeft(2, '0'),
                    style:
                        SeerahType.label(
                          context,
                          p,
                          color: isCurrent ? p.accent : p.textMuted,
                        ).copyWith(
                          fontFeatures: [const FontFeature.tabularFigures()],
                        ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      chapter.title,
                      textDirection: TextDirection.ltr,
                      style: SeerahType.body(
                        p,
                        size: 18,
                        height: 1.4,
                      ).copyWith(color: available ? p.text : p.textMuted),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      available
                          ? '${context.l10n.libraryUnitCount(chapter.topics.length)} · ${context.l10n.libraryReadMinutes(chapter.estimatedReadingMinutes)}'
                          : context.l10n.libraryComingSoon,
                      style: SeerahType.label(context, p, size: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Icon(
                  !available
                      ? Icons.remove_rounded
                      : completed
                      ? Icons.check_rounded
                      : Icons.chevron_right_rounded,
                  size: 19,
                  color: completed || isCurrent ? p.accent : p.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
