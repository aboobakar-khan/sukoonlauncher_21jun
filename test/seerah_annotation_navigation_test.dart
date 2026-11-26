import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/models/reader_annotation.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/annotations_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/book_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/screens/chapter_screen.dart';
import 'package:sukoon_launcher/features/islamic_library/widgets/annotated_paragraph.dart';
import 'package:sukoon_launcher/features/islamic_library/widgets/annotation_toolbar.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';

class _Storage implements ReaderAnnotationStorage {
  String? payload;
  int writes = 0;
  @override
  Future<String?> read() async => payload;
  @override
  Future<void> write(String value) async {
    payload = value;
    writes++;
  }
}

BookModel _book(List<ParagraphModel> paragraphs) => BookModel(
  id: 'navigation-fixture',
  title: 'Fixture book',
  subtitle: 'Selection and navigation fixture',
  author: 'Test fixture',
  chapters: [
    ChapterModel(
      id: 'chapter-1',
      title: 'Fixture chapter',
      arabicTitle: '',
      number: 1,
      totalTopics: 1,
      topics: [
        TopicModel(
          id: 'topic-1',
          title: 'Fixture topic',
          number: 1,
          topicSummary: '',
          paragraphs: paragraphs,
          keyPoints: const [],
          quiz: const [],
          contentHash: 'fixture-source-hash',
          studyAvailable: false,
        ),
      ],
    ),
  ],
);

const _short = [
  ParagraphModel(
    id: 'paragraph-1',
    text: 'Reading preserves every exact word of this first fixture passage.',
  ),
  ParagraphModel(
    id: 'paragraph-2',
    text: 'A second fixture passage includes café and a family 👨‍👩‍👧.',
  ),
  ParagraphModel(
    id: 'paragraph-3',
    text: 'This final fixture passage ends the selection.',
  ),
];

Future<(ProviderContainer, ReaderAnnotationsNotifier, _Storage)> _showChapter(
  WidgetTester tester,
  List<ParagraphModel> paragraphs, {
  Future<void> Function(ReaderAnnotationsNotifier)? seed,
}) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(430, 1000);
  addTearDown(tester.view.reset);
  final book = _book(paragraphs);
  final storage = _Storage();
  final container = ProviderContainer(
    overrides: [
      bookProvider.overrideWith((ref) async => book),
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
  await seed?.call(notifier);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: ThemeData(platform: TargetPlatform.android, useMaterial3: true),
        home: ChapterScreen(book: book, initialChapterId: 'chapter-1'),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (container, notifier, storage);
}

Finder _rich(String paragraphId) =>
    find.byKey(ValueKey('seerah-paragraph-$paragraphId'));

Offset _at(WidgetTester tester, String paragraphId, int offset) {
  final render = tester.renderObject<RenderParagraph>(_rich(paragraphId));
  final boxes = render.getBoxesForSelection(
    TextSelection(baseOffset: offset, extentOffset: offset + 1),
  );
  return render.localToGlobal(boxes.first.toRect().center);
}

Future<void> _selectWord(WidgetTester tester, String paragraphId) async {
  await tester.ensureVisible(_rich(paragraphId));
  await tester.pumpAndSettle();
  await tester.longPressAt(_at(tester, paragraphId, 2));
  await tester.pumpAndSettle();
  expect(find.byType(SeerahAnnotationToolbar), findsOneWidget);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    for (final font in {
      'SeerahProse':
          'assets/fonts/seerah/source-serif-4/SourceSerif4-Variable.ttf',
      'SeerahUI': 'assets/fonts/seerah/dm-sans/DMSans-Variable.ttf',
      'IBMPlexSansArabic': 'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    }.entries) {
      await (FontLoader(font.key)..addFont(rootBundle.load(font.value))).load();
    }
  });

  testWidgets(
    'native source selection offers only three actions and five colors',
    (tester) async {
      final (container, notifier, storage) = await _showChapter(tester, _short);
      await _selectWord(tester, 'paragraph-1');
      final toolbar = find.byType(SeerahAnnotationToolbar);
      final buttons = find.descendant(
        of: toolbar,
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      );
      expect(buttons, findsNWidgets(3));
      expect(find.text('Highlighter'), findsOneWidget);
      expect(find.text('Copy'), findsOneWidget);
      expect(find.text('Add note'), findsOneWidget);
      expect(find.text('Share'), findsNothing);
      expect(find.text('Select all'), findsNothing);
      await tester.tap(find.byKey(const Key('seerah-selection-highlight')));
      await tester.pumpAndSettle();
      for (final color in AnnotationHighlightColor.values) {
        expect(
          find.byKey(ValueKey('seerah-highlight-${color.name}')),
          findsOneWidget,
        );
      }
      await tester.tap(find.byKey(const Key('seerah-highlight-orange')));
      await tester.pumpAndSettle();
      await notifier.ready;
      final annotation = container
          .read(readerAnnotationsProvider)
          .annotations
          .single;
      expect(annotation.quote, 'Reading');
      expect(annotation.highlightColor, AnnotationHighlightColor.orange);
      expect(storage.writes, 1);
      expect(find.byType(SeerahAnnotationToolbar), findsNothing);

      // Adding a note to the same range preserves its existing highlight.
      await _selectWord(tester, 'paragraph-1');
      await tester.tap(find.byKey(const Key('seerah-selection-note')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('seerah-note-input')),
        'My exact note.',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('seerah-note-save')));
      await tester.pumpAndSettle();
      await notifier.ready;
      final updated = container
          .read(readerAnnotationsProvider)
          .annotations
          .single;
      expect(updated.note, 'My exact note.');
      expect(updated.highlightColor, AnnotationHighlightColor.orange);
      expect(
        tester.widget<RichText>(_rich('paragraph-1')).text.toPlainText(),
        _short.first.text,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'native multi-paragraph selection saves one atomic highlight batch',
    (tester) async {
      final (container, notifier, storage) = await _showChapter(tester, _short);
      final region = tester.state<SelectableRegionState>(
        find.byType(SelectableRegion).first,
      );
      region.selectAll(SelectionChangedCause.toolbar);
      await tester.pumpAndSettle();
      expect(find.byType(SeerahAnnotationToolbar), findsOneWidget);
      await tester.tap(find.byKey(const Key('seerah-selection-highlight')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('seerah-highlight-green')));
      await tester.pumpAndSettle();
      await notifier.ready;
      final records = container.read(readerAnnotationsProvider).annotations;
      expect(records, hasLength(3));
      expect(storage.writes, 1);
      expect(
        records.map((r) => r.quote),
        orderedEquals(_short.map((p) => p.text)),
      );
      expect(
        records.every(
          (r) => r.highlightColor == AnnotationHighlightColor.green,
        ),
        isTrue,
      );
      final persisted = jsonDecode(storage.payload!) as Map<String, dynamic>;
      expect(persisted['annotations'], hasLength(3));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'an actively selected offscreen paragraph is retained only until selection clears',
    (tester) async {
      final paragraphs = [
        for (var i = 0; i < 80; i++)
          ParagraphModel(
            id: 'paragraph-$i',
            text: 'Reading fixture paragraph $i keeps its original words. '
                '${List.filled(3 + i % 4, 'Additional fixture words fill the scrolling surface.').join(' ')}',
          ),
      ];
      final (container, _, storage) = await _showChapter(tester, paragraphs);
      await _selectWord(tester, 'paragraph-0');
      final toolbar = tester.widget<SeerahAnnotationToolbar>(
        find.byType(SeerahAnnotationToolbar),
      );
      final region = tester.state<SelectableRegionState>(
        find.byType(SelectableRegion).first,
      );
      final first = find.byWidgetPredicate(
        (widget) => widget is AnnotatedSeerahParagraph &&
            widget.paragraph.id == 'paragraph-0',
        skipOffstage: false,
      );
      final firstState = tester.state(first);
      final selection = tester.widget<SelectionListener>(
        find.descendant(
          of: first,
          matching: find.byType(SelectionListener, skipOffstage: false),
          skipOffstage: false,
        ),
      ).selectionNotifier;
      final initialRange = selection.selection.range!;
      expect(
        paragraphs.first.text.substring(
          initialRange.startOffset,
          initialRange.endOffset,
        ),
        'Reading',
      );
      region.hideToolbar();
      final scroll = tester.widget<CustomScrollView>(
        find.byKey(const Key('seerah-reading-scroll')),
      ).controller!;
      scroll.jumpTo(5200);
      await tester.pumpAndSettle();
      expect(scroll.offset, greaterThan(4000));
      expect(firstState.mounted, isTrue);
      expect(first, findsOneWidget);
      expect(identical(tester.state(first), firstState), isTrue);

      // Inspect the actual sliver keep-alive bucket. A normal onstage-only
      // finder can omit this retained child even though its selection is live.
      RenderObject item = tester.renderObject(
        find.byKey(
          const ValueKey('seerah-paragraph-paragraph-0'),
          skipOffstage: false,
        ),
      );
      while (item.parent != null &&
          item.parent is! RenderSliverMultiBoxAdaptor) {
        item = item.parent!;
      }
      expect(item.parent, isA<RenderSliverMultiBoxAdaptor>());
      expect(
        (item.parentData! as SliverMultiBoxAdaptorParentData).keptAlive,
        isTrue,
      );
      expect(selection.registered, isTrue);
      final retainedRange = selection.selection.range!;
      expect(retainedRange.startOffset, initialRange.startOffset);
      expect(retainedRange.endOffset, initialRange.endOffset);
      expect(
        find.byType(AnnotatedSeerahParagraph, skipOffstage: false)
            .evaluate()
            .length,
        lessThan(25),
      );

      // Copy reads the region's live selected content and calls its native
      // clearSelection. Clearing must release the previously retained block.
      toolbar.onCopy();
      await tester.pumpAndSettle();
      expect((await Clipboard.getData(Clipboard.kTextPlain))?.text, 'Reading');
      region.clearSelection();
      await tester.pumpAndSettle();
      expect(firstState.mounted, isFalse);
      expect(first, findsNothing);
      expect(selection.registered, isFalse);
      expect(
        find.byType(AnnotatedSeerahParagraph, skipOffstage: false)
            .evaluate()
            .length,
        lessThan(25),
      );
      expect(container.read(readerAnnotationsProvider).annotations, isEmpty);
      expect(storage.writes, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'collection opens the exact line deep inside a tall lazy paragraph',
    (tester) async {
      const target = 'UNIQUE ANNOTATED DESTINATION LINE';
      final paragraphs = [
        for (var i = 0; i < 80; i++)
          ParagraphModel(
            id: 'paragraph-$i',
            text: i == 45
                ? '${List.generate(140, (line) => 'Tall fixture line $line remains source text.').join('\n')}\n$target\nA final line.'
                : List.filled(
                    1 + i % 7,
                    'Mixed height fixture paragraph $i.',
                  ).join(' '),
          ),
      ];
      final paragraph = paragraphs[45];
      final start = paragraph.text.indexOf(target);
      final (container, _, _) = await _showChapter(
        tester,
        paragraphs,
        seed: (notifier) async {
          await notifier.upsertSelection(
            selection: ReaderAnnotationSelection.fromParagraph(
              language: 'English',
              topicId: 'topic-1',
              paragraphId: paragraph.id,
              text: paragraph.text,
              start: start,
              end: start + target.length,
            ),
            note: 'A saved destination note without highlight.',
          );
        },
      );
      expect(
        find.byType(AnnotatedSeerahParagraph).evaluate().length,
        lessThan(25),
      );
      await tester.tap(find.byKey(const Key('seerah-annotations')));
      await tester.pumpAndSettle();
      final annotation = container
          .read(readerAnnotationsProvider)
          .annotations
          .single;
      await tester.tap(
        find.byKey(ValueKey('seerah-annotation-${annotation.id}')),
      );
      await tester.pumpAndSettle();
      for (var frame = 0; frame < 4; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(_rich('paragraph-45'), findsOneWidget);
      expect(
        find.byType(AnnotatedSeerahParagraph).evaluate().length,
        lessThan(25),
      );
      final point = _at(tester, 'paragraph-45', start + 2);
      final viewport = tester.getRect(
        find.byKey(const Key('seerah-reading-scroll')),
      );
      expect(
        viewport.contains(point),
        isTrue,
        reason:
            'The selected line must be visible, not merely its tall paragraph.',
      );
      expect(
        tester.widget<RichText>(_rich('paragraph-45')).text.toPlainText(),
        paragraph.text,
      );

      // The saved note remains a clickable link even without a highlight.
      await tester.tapAt(point);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('seerah-note-body')), findsOneWidget);
      expect(
        find.text('A saved destination note without highlight.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
