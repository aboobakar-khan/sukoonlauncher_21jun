import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/models/reader_annotation.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/annotations_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/widgets/annotation_sheets.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';

class _Storage implements ReaderAnnotationStorage {
  String? data;
  bool fail = false;
  @override
  Future<String?> read() async => data;
  @override
  Future<void> write(String payload) async {
    if (fail) throw StateError('Disk unavailable');
    data = payload;
  }
}

final _palette = kReaderPalettes[ReaderTheme.paper]!;
const _quote = 'A test passage with a family 👨‍👩‍👧 and a remembered detail.';

Future<void> _show(
  WidgetTester tester, {
  required VoidCallback Function(BuildContext context) action,
  ProviderContainer? container,
  double scale = 1,
  Size size = const Size(390, 844),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  Widget app = MaterialApp(
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    theme: ThemeData(useMaterial3: true),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(scale)),
      child: child!,
    ),
    home: Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          key: const Key('open'),
          onPressed: action(context),
          child: const Text('Open'),
        ),
      ),
    ),
  );
  if (container != null) {
    app = UncontrolledProviderScope(container: container, child: app);
  }
  await tester.pumpWidget(app);
  await tester.tap(find.byKey(const Key('open')));
  await tester.pumpAndSettle();
}

Future<(ProviderContainer, ReaderAnnotationsNotifier)> _annotations(
  _Storage storage,
) async {
  final container = ProviderContainer(
    overrides: [
      readerAnnotationsProvider.overrideWith(
        (ref) => ReaderAnnotationsNotifier(storage: storage),
      ),
    ],
  );
  final subscription = container.listen(readerAnnotationsProvider, (_, _) {});
  addTearDown(() {
    subscription.close();
    container.dispose();
  });
  final notifier = container.read(readerAnnotationsProvider.notifier);
  await notifier.ready;
  return (container, notifier);
}

ReaderAnnotationSelection _selection(String language) =>
    ReaderAnnotationSelection.fromParagraph(
      language: language,
      topicId: 'topic-1',
      paragraphId: 'paragraph-1',
      text: _quote,
      start: 0,
      end: _quote.length,
    );

final _book = BookModel(
  id: 'test-book',
  title: 'Test book',
  subtitle: '',
  author: '',
  chapters: [
    ChapterModel(
      id: 'chapter-1',
      title: 'Test chapter',
      arabicTitle: '',
      number: 1,
      totalTopics: 1,
      topics: const [
        TopicModel(
          id: 'topic-1',
          title: 'Test topic',
          number: 1,
          topicSummary: '',
          paragraphs: [],
          keyPoints: [],
          quiz: [],
        ),
      ],
    ),
  ],
);

void main() {
  testWidgets('note editor keeps a failed save and retries the exact draft', (
    tester,
  ) async {
    var attempts = 0;
    String? returned;
    await _show(
      tester,
      action: (context) => () async {
        returned = await showSeerahNoteEditor(
          context,
          quote: _quote,
          palette: _palette,
          onSave: (note) async {
            expect(note, 'My note 😀');
            return ++attempts > 1;
          },
        );
      },
    );
    await tester.enterText(
      find.byKey(const Key('seerah-note-input')),
      'My note 😀',
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('seerah-note-save')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('seerah-note-save-error')), findsOneWidget);
    final field = tester.widget<TextField>(
      find.byKey(const Key('seerah-note-input')),
    );
    expect(field.controller!.text, 'My note 😀');
    expect(returned, isNull);
    await tester.tap(find.byKey(const Key('seerah-note-save')));
    await tester.pumpAndSettle();
    expect(returned, 'My note 😀');
    expect(attempts, 2);
  });

  testWidgets('deleting a personal note leaves its highlight persisted', (
    tester,
  ) async {
    final storage = _Storage();
    final (container, notifier) = await _annotations(storage);
    await notifier.upsertSelection(
      selection: _selection('English'),
      color: AnnotationHighlightColor.blue,
      note: 'An independent personal note.',
    );
    final annotation = container
        .read(readerAnnotationsProvider)
        .annotations
        .single;
    await _show(
      tester,
      container: container,
      action: (context) =>
          () => showSeerahNoteSheet(
            context,
            annotation: annotation,
            palette: _palette,
          ),
    );
    expect(find.text('An independent personal note.'), findsOneWidget);
    await tester.tap(find.byKey(const Key('seerah-note-delete')));
    await tester.pumpAndSettle();
    await notifier.ready;
    final retained = container
        .read(readerAnnotationsProvider)
        .annotations
        .single;
    expect(retained.note, isEmpty);
    expect(retained.highlightColor, AnnotationHighlightColor.blue);
    final saved = jsonDecode(storage.data!) as Map<String, dynamic>;
    expect((saved['annotations'] as List).single['note'], isEmpty);
  });

  testWidgets('collection filters language and returns an original anchor', (
    tester,
  ) async {
    final (container, notifier) = await _annotations(_Storage());
    await notifier.upsertSelection(
      selection: _selection('English'),
      color: AnnotationHighlightColor.green,
      note: 'English note',
    );
    await notifier.upsertSelection(
      selection: _selection('Hinglish'),
      note: 'Separate Hinglish note',
    );
    final english = container
        .read(readerAnnotationsProvider)
        .annotations
        .firstWhere((a) => a.language == 'en');
    ReaderAnnotation? returned;
    await _show(
      tester,
      container: container,
      action: (context) => () async {
        returned = await showSeerahAnnotationsSheet(
          context,
          book: _book,
          palette: _palette,
        );
      },
    );
    expect(find.text('English note'), findsOneWidget);
    expect(find.text('Separate Hinglish note'), findsNothing);
    await tester.tap(find.byKey(ValueKey('seerah-annotation-${english.id}')));
    await tester.pumpAndSettle();
    expect(returned?.id, english.id);
    expect(returned?.quote, _quote);
  });

  testWidgets('note editor fits a narrow dark surface with large text', (
    tester,
  ) async {
    await _show(
      tester,
      size: const Size(320, 700),
      scale: 2,
      action: (context) =>
          () => showSeerahNoteEditor(
            context,
            quote: _quote,
            initialNote: 'A personal note.',
            palette: kReaderPalettes[ReaderTheme.night]!,
          ),
    );
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('seerah-note-input')), findsOneWidget);
    expect(find.byKey(const Key('seerah-note-save')), findsOneWidget);
  });
}
