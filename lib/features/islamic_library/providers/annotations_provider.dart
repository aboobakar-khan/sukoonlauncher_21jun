import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/reader_annotation.dart';

abstract class ReaderAnnotationStorage {
  Future<String?> read();
  Future<void> write(String payload);
}

class SharedPreferencesAnnotationStorage implements ReaderAnnotationStorage {
  static const storageKey = 'seerah_reader_annotations_v1';

  @override
  Future<String?> read() async =>
      (await SharedPreferences.getInstance()).getString(storageKey);

  @override
  Future<void> write(String payload) async {
    final saved = await (await SharedPreferences.getInstance()).setString(
      storageKey,
      payload,
    );
    if (!saved) throw StateError('The reading annotation could not be saved');
  }
}

class ReaderAnnotationsState {
  final List<ReaderAnnotation> annotations;
  final bool isLoading;
  final Object? loadError, writeError;

  const ReaderAnnotationsState({
    this.annotations = const [],
    this.isLoading = true,
    this.loadError,
    this.writeError,
  });

  List<ReaderAnnotation> forTopic(String language, String topicId) {
    final code = normalizeAnnotationLanguage(language);
    return annotations
        .where((a) => a.language == code && a.topicId == topicId)
        .toList(growable: false);
  }

  List<ReaderAnnotation> forParagraph(
    String language,
    String topicId,
    String paragraphId,
  ) => forTopic(
    language,
    topicId,
  ).where((a) => a.paragraphId == paragraphId).toList(growable: false);
}

/// Created only when a reader subscribes; nothing is loaded at launcher startup.
final readerAnnotationsProvider =
    StateNotifierProvider.autoDispose<
      ReaderAnnotationsNotifier,
      ReaderAnnotationsState
    >((ref) {
      final notifier = ReaderAnnotationsNotifier();
      ref.onCancel(() {
        // Finishing an already accepted edit is part of leaving the reader. Keep
        // this instance alive until its queued persistence operations finish, so
        // a quick reopen cannot read old data and overwrite an in-flight save.
        final link = ref.keepAlive();
        Future<void> finishPending() async {
          Future<void> pending;
          do {
            pending = notifier.ready;
            await pending;
          } while (!identical(pending, notifier.ready));
          link.close();
        }

        unawaited(finishPending());
      });
      return notifier;
    });

class ReaderAnnotationsNotifier extends StateNotifier<ReaderAnnotationsState> {
  final ReaderAnnotationStorage _storage;
  final String Function() _newId;
  final DateTime Function() _now;
  List<ReaderAnnotation> _records = const [];
  late Future<void> _tail;
  bool _loaded = false;

  ReaderAnnotationsNotifier({
    ReaderAnnotationStorage? storage,
    String Function()? newId,
    DateTime Function()? now,
  }) : _storage = storage ?? SharedPreferencesAnnotationStorage(),
       _newId = newId ?? const Uuid().v4,
       _now = now ?? DateTime.now,
       super(const ReaderAnnotationsState()) {
    _tail = _load().then<void>((_) {});
  }

  /// Also waits for edits queued before this getter was read.
  Future<void> get ready => _tail;

  void _publish({bool loading = false, Object? loadError, Object? writeError}) {
    if (!mounted) return;
    state = ReaderAnnotationsState(
      annotations: List.unmodifiable(_records),
      isLoading: loading,
      loadError: loadError,
      writeError: writeError,
    );
  }

  Future<bool> _load() async {
    _publish(loading: true);
    try {
      final payload = await _storage.read();
      final records = <ReaderAnnotation>[];
      if (payload != null) {
        final decoded = jsonDecode(payload);
        if (decoded is! Map<String, dynamic> ||
            decoded['version'] != 1 ||
            decoded['annotations'] is! List) {
          throw const FormatException('Unsupported saved reading annotations');
        }
        final ids = <String>{};
        for (final row in decoded['annotations'] as List) {
          final annotation = ReaderAnnotation.fromJson(
            row as Map<String, dynamic>,
          );
          if (!ids.add(annotation.id)) {
            throw const FormatException(
              'Duplicate reading annotation identity',
            );
          }
          records.add(annotation);
        }
      }
      _records = List.unmodifiable(records);
      _loaded = true;
      _publish();
      return true;
    } catch (error) {
      // Preserve unreadable saved data. A failed load must never be overwritten
      // by a new annotation pretending the collection was empty.
      _loaded = false;
      _publish(loadError: error);
      return false;
    }
  }

  Future<bool> _enqueue(Future<bool> Function() operation) {
    final completer = Completer<bool>();
    _tail = _tail.then((_) async {
      try {
        completer.complete(await operation());
      } catch (error) {
        _publish(writeError: error);
        completer.complete(false);
      }
    });
    return completer.future;
  }

  Future<bool> retryLoad() => _enqueue(_load);

  Future<bool> _change(
    List<ReaderAnnotation> Function(List<ReaderAnnotation>) update,
  ) => _enqueue(() async {
    if (!_loaded) return false;
    final updated = update(List.of(_records));
    try {
      await _storage.write(
        jsonEncode({
          'version': 1,
          'annotations': updated.map((a) => a.toJson()).toList(growable: false),
        }),
      );
      _records = List.unmodifiable(updated);
      _publish();
      return true;
    } catch (error) {
      _publish(writeError: error);
      return false;
    }
  });

  Future<bool> upsertSelection({
    required ReaderAnnotationSelection selection,
    AnnotationHighlightColor? color,
    String? note,
  }) => upsertSelections([selection], color: color, note: note);

  /// One persistence transaction for a selection spanning several paragraphs.
  /// Null fields preserve the existing highlight/note on an identical range.
  Future<bool> upsertSelections(
    List<ReaderAnnotationSelection> selections, {
    AnnotationHighlightColor? color,
    String? note,
  }) {
    // Snapshot caller-owned collections before the queued operation runs.
    final selected = List<ReaderAnnotationSelection>.of(selections);
    return _change((records) {
      final now = _now().toUtc();
      for (final selection in selected) {
        final index = records.indexWhere(
          (a) =>
              a.language == selection.language &&
              a.topicId == selection.topicId &&
              a.paragraphId == selection.paragraphId &&
              a.start == selection.start &&
              a.end == selection.end &&
              a.quote == selection.quote,
        );
        final old = index < 0 ? null : records[index];
        final updated = ReaderAnnotation(
          id: old?.id ?? _newId(),
          language: selection.language,
          topicId: selection.topicId,
          paragraphId: selection.paragraphId,
          start: selection.start,
          end: selection.end,
          quote: selection.quote,
          sourceHash: selection.sourceHash ?? old?.sourceHash,
          highlightColor: color ?? old?.highlightColor,
          note: note?.trim() ?? old?.note ?? '',
          createdAt: old?.createdAt ?? now,
          updatedAt: now,
        );
        if (index >= 0) records.removeAt(index);
        if (!updated.isEmpty) records.add(updated);
      }
      return records;
    });
  }

  Future<bool> setHighlight(String id, AnnotationHighlightColor? color) =>
      _updateById(
        id,
        (record) => record.copyWith(
          highlightColor: color,
          clearHighlight: color == null,
          updatedAt: _now().toUtc(),
        ),
      );

  Future<bool> setNote(String id, String note) => _updateById(
    id,
    (record) => record.copyWith(note: note.trim(), updatedAt: _now().toUtc()),
  );

  Future<bool> remove(String id) =>
      _change((records) => records..removeWhere((a) => a.id == id));

  Future<bool> _updateById(
    String id,
    ReaderAnnotation Function(ReaderAnnotation) update,
  ) => _change((records) {
    final index = records.indexWhere((a) => a.id == id);
    if (index < 0) throw StateError('This reading annotation no longer exists');
    final updated = update(records[index]);
    records.removeAt(index);
    if (!updated.isEmpty) records.add(updated);
    return records;
  });
}
