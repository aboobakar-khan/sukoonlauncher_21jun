import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/models/reader_annotation.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/annotations_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/widgets/annotated_paragraph.dart';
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

const _source = 'An exact source passage for reading.';
const _paragraph = ParagraphModel(id: 'paragraph-1', text: _source);

ReaderAnnotationSelection _selection({
  ParagraphModel paragraph = _paragraph,
  String language = 'English',
  int start = 3,
  int end = 8,
}) => ReaderAnnotationSelection.fromParagraph(
  language: language,
  topicId: 'topic-1',
  paragraphId: paragraph.id,
  text: paragraph.text,
  start: start,
  end: end,
  sourceHash: 'source-hash',
);

ReaderAnnotationsNotifier _notifier([_Storage? storage]) {
  var id = 0;
  var second = 0;
  return ReaderAnnotationsNotifier(
    storage: storage ?? _Storage(),
    newId: () => 'annotation-${++id}',
    now: () => DateTime.utc(2026, 11, 26, 12, 0, second++),
  );
}

Future<void> _show(
  WidgetTester tester,
  ReaderAnnotationsNotifier notifier, {
  List<ParagraphModel> paragraphs = const [_paragraph],
  String language = 'English',
  bool dark = false,
  void Function(String id, ReaderAnnotationSelection? selection)? onSelection,
  ValueChanged<SelectedContent?>? onSelectedContent,
}) async {
  final container = ProviderContainer(
    overrides: [readerAnnotationsProvider.overrideWith((ref) => notifier)],
  );
  addTearDown(container.dispose);
  final palette =
      kReaderPalettes[dark ? ReaderTheme.night : ReaderTheme.paper]!;
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: ThemeData(platform: TargetPlatform.android),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: SelectionArea(
              onSelectionChanged: onSelectedContent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final paragraph in paragraphs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: AnnotatedSeerahParagraph(
                        paragraph: paragraph,
                        topicId: 'topic-1',
                        language: language,
                        sourceHash: 'source-hash',
                        palette: palette,
                        style: TextStyle(
                          fontFamily: 'SeerahProse',
                          fontFamilyFallback: const ['IBMPlexSansArabic'],
                          fontSize: 20,
                          color: palette.text,
                          height: 1.5,
                        ),
                        fontSize: 20,
                        onSelectionChanged: (selection) =>
                            onSelection?.call(paragraph.id, selection),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

RichText _richText(WidgetTester tester, [String paragraphId = 'paragraph-1']) =>
    tester.widget<RichText>(
      find.byKey(ValueKey('seerah-paragraph-$paragraphId')),
    );

typedef _Run = ({
  int start,
  int end,
  String text,
  TextStyle style,
  GestureRecognizer? recognizer,
});

List<_Run> _runs(InlineSpan root) {
  final result = <_Run>[];
  var offset = 0;
  void walk(InlineSpan node, TextStyle inherited) {
    if (node is! TextSpan) return;
    final style = inherited.merge(node.style);
    if (node.text case final text?) {
      result.add((
        start: offset,
        end: offset + text.length,
        text: text,
        style: style,
        recognizer: node.recognizer,
      ));
      offset += text.length;
    }
    for (final child in node.children ?? const <InlineSpan>[]) {
      walk(child, style);
    }
  }

  walk(root, const TextStyle());
  return result;
}

_Run _at(RichText richText, int offset) => _runs(
  richText.text,
).firstWhere((run) => run.start <= offset && offset < run.end);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    for (final font in {
      'SeerahProse':
          'assets/fonts/seerah/source-serif-4/SourceSerif4-Variable.ttf',
      'SeerahUI': 'assets/fonts/seerah/dm-sans/DMSans-Variable.ttf',
      'IBMPlexSansArabic': 'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    }.entries) {
      final loader = FontLoader(font.key)..addFont(rootBundle.load(font.value));
      await loader.load();
    }
  });

  const bases = {
    AnnotationHighlightColor.yellow: Color(0xFFF0D45C),
    AnnotationHighlightColor.green: Color(0xFF84C69A),
    AnnotationHighlightColor.blue: Color(0xFF86B9E7),
    AnnotationHighlightColor.pink: Color(0xFFEAA0B5),
    AnnotationHighlightColor.orange: Color(0xFFECAF71),
  };
  for (final color in AnnotationHighlightColor.values) {
    for (final dark in [false, true]) {
      testWidgets(
        '${color.name} highlight preserves exact selectable text in ${dark ? 'dark' : 'light'} mode',
        (tester) async {
          final notifier = _notifier();
          expect(
            await notifier.upsertSelection(
              selection: _selection(),
              color: color,
            ),
            isTrue,
          );
          await _show(tester, notifier, dark: dark);
          final rich = _richText(tester);
          expect(rich.text.toPlainText(), _source);
          expect(rich.selectionRegistrar, isNotNull);
          expect(
            _at(rich, 3).style.backgroundColor,
            bases[color]!.withValues(alpha: dark ? .30 : .45),
          );
          expect(_at(rich, 0).style.backgroundColor, isNull);
          expect(_at(rich, 8).style.backgroundColor, isNull);
          expect(_runs(rich.text).map((run) => run.text).join(), _source);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets(
    'a note without a highlight is dotted green text and opens the existing note when tapped',
    (tester) async {
      final notifier = _notifier();
      await notifier.upsertSelection(
        selection: _selection(),
        note: 'My personal reflection',
      );
      await _show(tester, notifier);
      final rich = _richText(tester);
      final noted = _at(rich, 3);
      expect(noted.style.backgroundColor, isNull);
      expect(noted.style.color, const Color(0xFF315742));
      expect(noted.style.decoration, TextDecoration.underline);
      expect(noted.style.decorationStyle, TextDecorationStyle.dotted);
      expect(noted.style.decorationColor, const Color(0xFF315742));
      expect(noted.recognizer, isA<TapGestureRecognizer>());
      final paragraph = tester.renderObject<RenderParagraph>(
        find.byKey(const ValueKey('seerah-paragraph-paragraph-1')),
      );
      final rect = paragraph
          .getBoxesForSelection(
            const TextSelection(baseOffset: 3, extentOffset: 8),
          )
          .first
          .toRect();
      await tester.tapAt(paragraph.localToGlobal(rect.center));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('seerah-note-body')), findsOneWidget);
      expect(
        tester.widget<Text>(find.byKey(const Key('seerah-note-body'))).data,
        'My personal reflection',
      );
      expect(find.byKey(const Key('seerah-note-edit')), findsOneWidget);
      expect(notifier.state.annotations.single.hasHighlight, isFalse);
      expect(_richText(tester).text.toPlainText(), _source);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'overlap retains semantic formatting and exact Arabic, combining marks, and emoji source text',
    (tester) async {
      const prefix = 'A ';
      const arabic = 'مُحَمَّد ﷺ ';
      const familyAndAccent = '👨‍👩‍👧‍👦 cafe\u0301';
      const text = '$prefix$arabic$familyAndAccent Z';
      const paragraph = ParagraphModel(
        id: 'paragraph-1',
        text: text,
        spans: [
          InlineTextModel(text: prefix, bold: true),
          InlineTextModel(text: arabic, italic: true),
          InlineTextModel(text: familyAndAccent, superscript: true),
          InlineTextModel(text: ' Z'),
        ],
      );
      final notifier = _notifier();
      await notifier.upsertSelection(
        selection: _selection(
          paragraph: paragraph,
          start: 0,
          end: text.length - 2,
        ),
        color: AnnotationHighlightColor.yellow,
      );
      await notifier.upsertSelection(
        selection: _selection(
          paragraph: paragraph,
          start: prefix.length,
          end: text.length - 2,
        ),
        color: AnnotationHighlightColor.blue,
      );
      await notifier.upsertSelection(
        selection: _selection(
          paragraph: paragraph,
          start: prefix.length + arabic.length,
          end: text.length - 2,
        ),
        note: 'Arabic and family passage',
      );
      await _show(tester, notifier, paragraphs: [paragraph]);
      final rich = _richText(tester);
      expect(rich.text.toPlainText(), text);
      expect(_at(rich, 0).style.fontWeight, FontWeight.w600);
      expect(
        _at(rich, 0).style.backgroundColor,
        bases[AnnotationHighlightColor.yellow]!.withValues(alpha: .45),
      );
      expect(_at(rich, prefix.length).style.fontStyle, FontStyle.italic);
      expect(
        _at(rich, prefix.length).style.backgroundColor,
        bases[AnnotationHighlightColor.blue]!.withValues(alpha: .45),
      );
      final emoji = _at(rich, prefix.length + arabic.length);
      expect(emoji.style.fontSize, 16);
      expect(
        emoji.style.backgroundColor,
        bases[AnnotationHighlightColor.blue]!.withValues(alpha: .45),
      );
      expect(emoji.style.decorationStyle, TextDecorationStyle.dotted);
      expect(_at(rich, text.length - 1).style.backgroundColor, isNull);
      expect(_runs(rich.text).map((run) => run.text).join(), text);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'same topic and paragraph IDs keep English and Hinglish annotations separate',
    (tester) async {
      final notifier = _notifier();
      await notifier.upsertSelection(
        selection: _selection(),
        color: AnnotationHighlightColor.yellow,
      );
      await notifier.upsertSelection(
        selection: _selection(language: 'Hinglish'),
        color: AnnotationHighlightColor.pink,
      );
      await _show(tester, notifier, language: 'hi');
      expect(
        _at(_richText(tester), 3).style.backgroundColor,
        bases[AnnotationHighlightColor.pink]!.withValues(alpha: .45),
      );
      expect(notifier.state.annotations, hasLength(2));
      expect(_richText(tester).text.toPlainText(), _source);
    },
  );

  testWidgets(
    'ambiguous stale quote is neither highlighted nor presented as an active note',
    (tester) async {
      final notifier = _notifier();
      await notifier.upsertSelection(
        selection: _selection(),
        color: AnnotationHighlightColor.green,
        note: 'Old anchor',
      );
      const changed = ParagraphModel(
        id: 'paragraph-1',
        text: 'Now exact appears, then exact repeats.',
      );
      await _show(tester, notifier, paragraphs: const [changed]);
      final rich = _richText(tester);
      expect(rich.text.toPlainText(), changed.text);
      for (final run in _runs(rich.text)) {
        expect(run.style.backgroundColor, isNull);
        expect(run.style.decoration, isNull);
        expect(run.recognizer, isNull);
      }
      expect(notifier.state.annotations.single.note, 'Old anchor');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'native Select All reports actual paragraph ranges that batch-save without altering copied prose',
    (tester) async {
      const second = ParagraphModel(
        id: 'paragraph-2',
        text: 'A second native passage includes cafe\u0301 and ﷺ.',
      );
      final storage = _Storage();
      final notifier = _notifier(storage);
      final selections = <String, ReaderAnnotationSelection>{};
      String? copiedText;
      await _show(
        tester,
        notifier,
        paragraphs: const [_paragraph, second],
        onSelection: (id, selection) {
          if (selection == null) {
            selections.remove(id);
          } else {
            selections[id] = selection;
          }
        },
        onSelectedContent: (content) => copiedText = content?.plainText,
      );
      tester
          .state<SelectableRegionState>(find.byType(SelectableRegion))
          .selectAll(SelectionChangedCause.keyboard);
      await tester.pumpAndSettle();
      expect(selections.keys, containsAll(['paragraph-1', 'paragraph-2']));
      expect(selections['paragraph-1']!.start, 0);
      expect(selections['paragraph-1']!.end, _source.length);
      expect(selections['paragraph-1']!.quote, _source);
      expect(selections['paragraph-2']!.start, 0);
      expect(selections['paragraph-2']!.end, second.text.length);
      expect(selections['paragraph-2']!.quote, second.text);
      expect(copiedText, contains(_source));
      expect(copiedText, contains(second.text));
      expect(
        await notifier.upsertSelections(
          selections.values.toList(),
          color: AnnotationHighlightColor.blue,
        ),
        isTrue,
      );
      await tester.pumpAndSettle();
      expect(storage.writes, 1);
      expect(
        (jsonDecode(storage.payload!) as Map)['annotations'],
        hasLength(2),
      );
      expect(_richText(tester).text.toPlainText(), _source);
      expect(_richText(tester, 'paragraph-2').text.toPlainText(), second.text);
      expect(tester.takeException(), isNull);
    },
  );
}
