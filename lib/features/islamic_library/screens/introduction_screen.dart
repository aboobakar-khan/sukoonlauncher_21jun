import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../models/seerah_introduction.dart';
import '../providers/introduction_provider.dart';
import '../providers/reader_settings_provider.dart';
import '../widgets/seerah_ui.dart';

class SeerahIntroductionScreen extends ConsumerWidget {
  const SeerahIntroductionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final p = settings.palette;
    final introduction = ref.watch(seerahIntroductionProvider);
    return AnnotatedRegion(
      value: seerahSystemUi(p),
      child: Scaffold(
        backgroundColor: p.bg,
        appBar: AppBar(
          backgroundColor: p.bg,
          foregroundColor: p.text,
          title: Text(
            context.l10n.seerahIntroduction,
            style: SeerahType.title(context, p),
          ),
        ),
        body: SafeArea(
          child: introduction.when(
            loading: () => Center(
              child: CircularProgressIndicator(color: p.accent, strokeWidth: 2),
            ),
            error: (_, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.l10n.seerahIntroductionLoadError,
                      style: SeerahType.label(context, p, size: 15),
                      textAlign: TextAlign.center,
                    ),
                    TextButton(
                      onPressed: () =>
                          ref.invalidate(seerahIntroductionProvider),
                      child: Text(context.l10n.commonRetry),
                    ),
                  ],
                ),
              ),
            ),
            data: (data) => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(28, 20, 28, 40),
                  children: [
                    Text(
                      context.l10n.seerahIntroductionSubtitle,
                      style: SeerahType.label(context, p, size: 15),
                    ),
                    if (data.sections.any((section) => !section.available)) ...[
                      const SizedBox(height: 28),
                      Text(
                        context.l10n.seerahIntroductionPending,
                        key: const Key('seerah-introduction-pending'),
                        style: SeerahType.title(context, p, size: 22),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        context.l10n.seerahIntroductionPendingDetail,
                        style: SeerahType.label(context, p, size: 15),
                      ),
                    ],
                    for (final section in data.sections) ...[
                      const SizedBox(height: 30),
                      Text(
                        _title(context, section.id),
                        style: SeerahType.title(context, p, size: 22),
                      ),
                      if (section.available) ...[
                        for (final text in section.paragraphs)
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: SelectableText(
                              text,
                              textDirection: TextDirection.ltr,
                              style: SeerahType.body(
                                p,
                                size: settings.fontSize,
                                height: settings.lineHeight,
                              ),
                            ),
                          ),
                        const SizedBox(height: 14),
                        _attribution(context, section, p),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _title(BuildContext context, String id) => switch (id) {
    'why-study-seerah' => context.l10n.seerahIntroductionWhyStudy,
    'about-book' => context.l10n.seerahIntroductionAboutBook,
    'author-preface' => context.l10n.seerahIntroductionAuthorPreface,
    _ => throw const FormatException('Unknown introduction section'),
  };

  Widget _attribution(
    BuildContext context,
    SeerahIntroductionSection section,
    ReaderPalette palette,
  ) {
    final source = section.source!;
    final permission = section.permission!;
    return SelectableText(
      '${source['title']} — ${source['author']}\n'
      '${source['publisher']}, ${source['edition']}, ${source['locator']}\n'
      '${source['url']}\n'
      '© ${permission['rightsHolder']} · ${permission['license']}\n'
      '${permission['evidenceUrl']}',
      textDirection: TextDirection.ltr,
      style: SeerahType.label(context, palette, size: 12),
    );
  }
}
