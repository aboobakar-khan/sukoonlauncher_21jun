import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/islamic_library/models/reader_annotation.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/annotations_provider.dart';

class _Storage implements ReaderAnnotationStorage {
  String? payload;
  Object? readError, writeError;
  Completer<void>? readGate, writeGate;
  int reads = 0, writes = 0;

  @override
  Future<String?> read() async {
    reads++;
    if (readGate != null) await readGate!.future;
    if (readError != null) throw readError!;
    return payload;
  }

  @override
  Future<void> write(String value) async {
    writes++;
    if (writeGate != null) await writeGate!.future;
    if (writeError != null) throw writeError!;
    payload = value;
  }
}

ReaderAnnotationSelection _selection({
  String language = 'English',
  String topicId = 'topic-1',
  String paragraphId = 'paragraph-1',
  String text = 'An exact source passage for reading.',
  int start = 3,
  int end = 8,
}) => ReaderAnnotationSelection.fromParagraph(
  language: language,
  topicId: topicId,
  paragraphId: paragraphId,
  text: text,
  start: start,
  end: end,
  sourceHash: 'fixture-source-hash',
);

ReaderAnnotationsNotifier _notifier(_Storage storage) {
  var id = 0;
  final notifier = ReaderAnnotationsNotifier(
    storage: storage,
    newId: () => 'annotation-${++id}',
    now: () => DateTime.utc(2026, 11, 26, 12, 30, id),
  );
  addTearDown(notifier.dispose);
  return notifier;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('annotation provider stays absent until the reader requests it', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.exists(readerAnnotationsProvider), isFalse);
  });

  test(
    'a selection expands to whole UTF-16 graphemes without changing prose',
    () {
      const text = 'A 👨‍👩‍👧‍👦 cafe\u0301 ﷺ';
      final emojiStart = text.indexOf('👨');
      final emojiEnd = text.indexOf(' cafe');
      final emoji = _selection(
        text: text,
        start: emojiStart + 1,
        end: emojiEnd - 1,
      );
      expect(emoji.start, emojiStart);
      expect(emoji.end, emojiEnd);
      expect(emoji.quote, '👨‍👩‍👧‍👦');
      final accent = text.indexOf('e');
      final selectedAccent = _selection(
        text: text,
        start: accent,
        end: accent + 1,
      );
      expect(selectedAccent.quote, 'e\u0301');
      expect(text, 'A 👨‍👩‍👧‍👦 cafe\u0301 ﷺ');
      expect(() => _selection(text: text, start: -1), throwsArgumentError);
      expect(
        () => _selection(text: text, start: 1, end: 1),
        throwsArgumentError,
      );
    },
  );

  test(
    'highlight and note share an exact range and can be cleared independently',
    () async {
      final storage = _Storage();
      final notifier = _notifier(storage);
      expect(
        await notifier.upsertSelection(
          selection: _selection(),
          color: AnnotationHighlightColor.yellow,
        ),
        isTrue,
      );
      final original = notifier.state.annotations.single;
      expect(original.quote, 'exact');
      expect(original.language, 'en');
      expect(
        await notifier.upsertSelection(
          selection: _selection(),
          note: '  My reflection  ',
        ),
        isTrue,
      );
      var annotation = notifier.state.annotations.single;
      expect(annotation.id, original.id);
      expect(annotation.createdAt, original.createdAt);
      expect(annotation.note, 'My reflection');
      expect(annotation.highlightColor, AnnotationHighlightColor.yellow);
      expect(
        await notifier.setHighlight(
          annotation.id,
          AnnotationHighlightColor.blue,
        ),
        isTrue,
      );
      expect(notifier.state.annotations.single.note, 'My reflection');
      expect(await notifier.setHighlight(annotation.id, null), isTrue);
      annotation = notifier.state.annotations.single;
      expect(annotation.hasHighlight, isFalse);
      expect(annotation.hasNote, isTrue);
      expect(
        await notifier.setHighlight(
          annotation.id,
          AnnotationHighlightColor.green,
        ),
        isTrue,
      );
      expect(await notifier.setNote(annotation.id, ''), isTrue);
      expect(notifier.state.annotations.single.hasHighlight, isTrue);
      expect(notifier.state.annotations.single.hasNote, isFalse);
      expect(await notifier.setHighlight(annotation.id, null), isTrue);
      expect(notifier.state.annotations, isEmpty);
      expect((jsonDecode(storage.payload!) as Map)['annotations'], isEmpty);
    },
  );

  test(
    'edits queued during load and rapid saves serialize without losing records',
    () async {
      final storage = _Storage()
        ..readGate = Completer<void>()
        ..writeGate = Completer<void>();
      final notifier = _notifier(storage);
      final first = notifier.upsertSelection(
        selection: _selection(),
        color: AnnotationHighlightColor.yellow,
      );
      final second = notifier.upsertSelection(
        selection: _selection(paragraphId: 'paragraph-2'),
        note: 'Second',
      );
      final third = notifier.upsertSelection(
        selection: _selection(language: 'Hinglish'),
        color: AnnotationHighlightColor.pink,
      );
      expect(notifier.state.isLoading, isTrue);
      expect(storage.writes, 0);
      storage.readGate!.complete();
      await Future<void>.delayed(Duration.zero);
      expect(storage.writes, 1);
      expect(notifier.state.annotations, isEmpty);
      storage.writeGate!.complete();
      expect(await Future.wait([first, second, third]), [true, true, true]);
      expect(storage.writes, 3);
      expect(notifier.state.annotations, hasLength(3));
      final restored = _notifier(storage);
      await restored.ready;
      expect(restored.state.annotations, hasLength(3));
      expect(restored.state.forTopic('en', 'topic-1'), hasLength(2));
      expect(restored.state.forTopic('Hinglish', 'topic-1'), hasLength(1));
      expect(
        restored.state
            .forParagraph('English', 'topic-1', 'paragraph-2')
            .single
            .note,
        'Second',
      );
    },
  );

  test(
    'batch highlights retain overlapping anchors and commit a single save',
    () async {
      final storage = _Storage();
      final notifier = _notifier(storage);
      final selected = [
        _selection(),
        _selection(paragraphId: 'paragraph-2'),
        _selection(start: 6, end: 12),
      ];
      expect(
        await notifier.upsertSelections(
          selected,
          color: AnnotationHighlightColor.orange,
          note: 'Across paragraphs',
        ),
        isTrue,
      );
      expect(storage.writes, 1);
      expect(notifier.state.annotations, hasLength(3));
      expect(
        notifier.state.forParagraph('en', 'topic-1', 'paragraph-1'),
        hasLength(2),
      );
      for (final record in notifier.state.annotations) {
        expect(
          record.resolveRange('An exact source passage for reading.'),
          isNotNull,
        );
        expect(record.note, 'Across paragraphs');
      }
    },
  );

  test(
    'safe anchors accept exact offsets, uniquely relocate, and reject ambiguous changes',
    () async {
      final notifier = _notifier(_Storage());
      await notifier.upsertSelection(
        selection: _selection(),
        note: 'Source-linked note',
      );
      final record = notifier.state.annotations.single;
      expect(
        record.resolveRange('An exact source passage for reading.'),
        const TextRange(start: 3, end: 8),
      );
      expect(
        record.resolveRange('Added: An exact source passage for reading.'),
        const TextRange(start: 10, end: 15),
      );
      expect(record.resolveRange('Added exact and exact'), isNull);
      expect(record.resolveRange('The original quote was removed'), isNull);
      final emoji = ReaderAnnotation(
        id: 'bad-range',
        language: 'en',
        topicId: 't',
        paragraphId: 'p',
        start: 1,
        end: 2,
        quote: 'e',
        note: 'Cannot split an accent',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );
      expect(emoji.resolveRange(' e\u0301 '), isNull);
    },
  );

  test(
    'a failed save exposes its error and never publishes false success',
    () async {
      final storage = _Storage();
      final notifier = _notifier(storage);
      await notifier.upsertSelection(
        selection: _selection(),
        color: AnnotationHighlightColor.yellow,
      );
      final id = notifier.state.annotations.single.id;
      final payload = storage.payload;
      storage.writeError = StateError('Disk full');
      expect(await notifier.setNote(id, 'This write fails'), isFalse);
      expect(notifier.state.writeError, isNotNull);
      expect(notifier.state.annotations.single.note, isEmpty);
      expect(storage.payload, payload);
      storage.writeError = null;
      expect(await notifier.setNote(id, 'Saved after retry'), isTrue);
      expect(notifier.state.writeError, isNull);
      expect(notifier.state.annotations.single.note, 'Saved after retry');
    },
  );

  test(
    'unreadable data is preserved and blocks saves until a successful retry',
    () async {
      final storage = _Storage()..payload = '{broken';
      final notifier = _notifier(storage);
      await notifier.ready;
      expect(notifier.state.loadError, isNotNull);
      expect(notifier.state.isLoading, isFalse);
      expect(
        await notifier.upsertSelection(
          selection: _selection(),
          note: 'Do not overwrite',
        ),
        isFalse,
      );
      expect(storage.writes, 0);
      expect(storage.payload, '{broken');
      storage.payload = null;
      expect(await notifier.retryLoad(), isTrue);
      expect(notifier.state.loadError, isNull);
      expect(
        await notifier.upsertSelection(
          selection: _selection(),
          note: 'Recovered',
        ),
        isTrue,
      );
    },
  );

  test(
    'unknown highlight colors and invalid anchors reject a whole saved payload safely',
    () async {
      final storage = _Storage();
      final notifier = _notifier(storage);
      await notifier.upsertSelection(
        selection: _selection(),
        color: AnnotationHighlightColor.yellow,
      );
      final decoded = jsonDecode(storage.payload!) as Map<String, dynamic>;
      (decoded['annotations'] as List).single['highlightColor'] = 'unknown';
      storage.payload = jsonEncode(decoded);
      final restored = _notifier(storage);
      await restored.ready;
      expect(restored.state.loadError, isNotNull);
      expect(
        await restored.upsertSelection(
          selection: _selection(),
          note: 'Blocked',
        ),
        isFalse,
      );
    },
  );

  test(
    'default SharedPreferences storage survives a new notifier instance',
    () async {
      SharedPreferences.setMockInitialValues({});
      final first = ReaderAnnotationsNotifier();
      addTearDown(first.dispose);
      expect(
        await first.upsertSelection(
          selection: _selection(),
          note: 'Locally saved',
        ),
        isTrue,
      );
      final second = ReaderAnnotationsNotifier();
      addTearDown(second.dispose);
      await second.ready;
      expect(second.state.annotations.single.note, 'Locally saved');
      expect(
        (await SharedPreferences.getInstance()).getString(
          SharedPreferencesAnnotationStorage.storageKey,
        ),
        isNotEmpty,
      );
    },
  );

  test('an accepted edit still finishes if its notifier is disposed', () async {
    final storage = _Storage()..writeGate = Completer<void>();
    final notifier = ReaderAnnotationsNotifier(storage: storage);
    final saved = notifier.upsertSelection(
      selection: _selection(),
      note: 'Accepted before leaving',
    );
    await Future<void>.delayed(Duration.zero);
    notifier.dispose();
    storage.writeGate!.complete();
    expect(await saved, isTrue);
    final restored = _notifier(storage);
    await restored.ready;
    expect(restored.state.annotations.single.note, 'Accepted before leaving');
  });
}
