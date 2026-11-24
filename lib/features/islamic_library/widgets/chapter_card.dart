import '../../../l10n/l10n.dart';
import '../../islamic_library/library_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/book_models.dart';
import '../providers/reader_settings_provider.dart';

/// Full-card chapter tile — premium ebook style, themed by the [ReaderPalette].
/// Every chapter (including locked/coming-soon) is tappable.
/// No read/unread status display.
class ChapterCard extends StatefulWidget {
  final ChapterModel chapter;
  final ReaderPalette palette;
  final VoidCallback onTap;
  final int index; // 0-based position for display number

  const ChapterCard({
    super.key,
    required this.chapter,
    required this.palette,
    required this.onTap,
    required this.index,
  });

  @override
  State<ChapterCard> createState() => _ChapterCardState();
}

class _ChapterCardState extends State<ChapterCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final ch = widget.chapter;
    final p = widget.palette;
    final locked = !ch.hasContent;

    final gold = p.accent;
    final textColor = p.text;
    final mutedText = p.textMuted;
    final cardBg = p.surface;
    final cardBorder = p.divider;

    final int minutes = ch.estimatedReadingMinutes;
    final String chapterNum = (widget.index + 1).toString().padLeft(2, '0');

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap(); // Always fire — locked chapters handled by caller
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: locked ? 0.50 : (_pressed ? 0.85 : 1.0),
          duration: const Duration(milliseconds: 120),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: cardBorder, width: 0.8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Chapter number badge ──────────────────────────────
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: locked
                        ? mutedText.withValues(alpha: 0.08)
                        : gold.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    chapterNum,
                    style: libraryUiStyle(
                      context,
                      GoogleFonts.literata(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: locked
                            ? mutedText.withValues(alpha: 0.5)
                            : gold.withValues(alpha: 0.85),
                        height: 1,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // ── Title + meta ──────────────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ch.title,
                        style: libraryUiStyle(
                          context,
                          GoogleFonts.literata(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                            height: 1.35,
                          ),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      if (ch.hasContent)
                        Text(
                          '${context.l10n.libraryUnitCount(ch.totalTopics)} · ${context.l10n.libraryReadMinutes(minutes)}',
                          style: libraryUiStyle(
                            context,
                            GoogleFonts.nunitoSans(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: mutedText,
                              letterSpacing: 0.1,
                            ),
                          ),
                        )
                      else
                        Row(
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              size: 11,
                              color: mutedText.withValues(alpha: 0.5),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              context.l10n.libraryComingSoon,
                              style: libraryUiStyle(
                                context,
                                GoogleFonts.nunitoSans(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                  color: mutedText.withValues(alpha: 0.6),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),

                // ── Chevron ───────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: locked
                        ? mutedText.withValues(alpha: 0.2)
                        : mutedText.withValues(alpha: 0.45),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
