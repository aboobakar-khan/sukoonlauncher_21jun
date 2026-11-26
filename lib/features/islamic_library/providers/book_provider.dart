import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/book_models.dart';
import 'reader_settings_provider.dart';

/// Module-scoped and lazy: constructing the launcher creates no repository and
/// reads no Seerah assets. Leaving the last reader route releases its caches.
final seerahRepositoryProvider = Provider.autoDispose<SeerahRepository>((ref) {
  final language = ref.watch(readerLanguageProvider);
  final repository = SeerahRepository(rootBundle, language: language);
  ref.onDispose(repository.dispose);
  return repository;
});

final bookProvider = FutureProvider.autoDispose<BookModel>((ref) async {
  final repository = ref.watch(seerahRepositoryProvider);
  final book = await repository.loadManifest();
  if (book.topicAliases.isNotEmpty) {
    await ref
        .read(readingProgressProvider.notifier)
        .migrateAliases(book.topicAliases);
  }
  return book;
});

/// Kept as a public loader for importers/tests. The authoritative edition is
/// English; changing interface locale never alters the original prose.
Future<BookModel> loadBook(AssetBundle bundle, ReaderLanguage language) =>
    SeerahRepository(bundle, language: language).loadManifest();

class SeerahRepository {
  final AssetBundle bundle;
  final int cacheLimit;
  final ReaderLanguage language;
  final _topics = <String, TopicModel>{};
  final _inFlight = <String, Future<TopicModel>>{};
  Future<BookModel>? _manifest;
  Future<Map<String, dynamic>>? _index;
  bool _disposed = false;
  SeerahRepository(
    this.bundle, {
    this.cacheLimit = 3,
    this.language = ReaderLanguage.english,
  }) : assert(cacheLimit > 0);
  int get cachedTopicCount => _topics.length;

  Future<BookModel> loadManifest() => _manifest ??= _readManifest();
  Future<BookModel> _readManifest() async {
    try {
      final json =
          jsonDecode(
                await bundle.loadString(
                  language == ReaderLanguage.hinglish
                      ? 'assets/seerah/manifest_hi.json'
                      : 'assets/seerah/manifest.json',
                  cache: false,
                ),
              )
              as Map<String, dynamic>;
      return BookModel.fromJson(
        (json['book'] as Map<String, dynamic>?) ?? json,
      );
    } catch (_) {
      // An optional asset failure must not poison the visible Retry action.
      _manifest = null;
      rethrow;
    }
  }

  Future<TopicModel> loadTopic(TopicModel metadata) {
    // In-memory fixtures and legacy API callers already contain their prose.
    if (metadata.contentAsset.isEmpty) return Future.value(metadata);
    final key =
        '${metadata.id}:${metadata.contentAsset}:${metadata.contentHash}';
    final cached = _topics.remove(key);
    if (cached != null) {
      _topics[key] = cached;
      return Future.value(cached);
    }
    return _inFlight[key] ??= _readTopic(metadata, key);
  }

  Future<TopicModel> _readTopic(TopicModel metadata, String key) async {
    try {
      final json =
          jsonDecode(
                await bundle.loadString(metadata.contentAsset, cache: false),
              )
              as Map<String, dynamic>;
      final loaded = TopicModel.fromJson(json);
      if (loaded.id != metadata.id ||
          (metadata.contentHash.isNotEmpty &&
              loaded.contentHash != metadata.contentHash)) {
        throw const FormatException(
          'Seerah content does not match its manifest',
        );
      }
      final topic = metadata.withContent(loaded);
      if (!_disposed) {
        _topics[key] = topic;
        while (_topics.length > cacheLimit) {
          _topics.remove(_topics.keys.first);
        }
      }
      return topic;
    } finally {
      _inFlight.remove(key);
    }
  }

  Future<TopicModel> loadStudyAids(TopicModel topic) async {
    if (!topic.studyAvailable || topic.studyAsset.isEmpty) return topic;
    final json =
        jsonDecode(await bundle.loadString(topic.studyAsset, cache: false))
            as Map<String, dynamic>;
    if (json['topicId'] != topic.id ||
        (topic.contentHash.isNotEmpty &&
            json['sourceHash'] != topic.contentHash)) {
      throw const FormatException(
        'Study aids require regeneration for this source',
      );
    }
    final aid = TopicModel.fromJson(json);
    return TopicModel(
      id: topic.id,
      title: topic.title,
      number: topic.number,
      topicSummary: aid.topicSummary,
      paragraphs: topic.paragraphs,
      keyPoints: aid.keyPoints,
      quiz: aid.quiz,
      contentHash: topic.contentHash,
      contentAsset: topic.contentAsset,
      studyAsset: topic.studyAsset,
      sourceTopicId: topic.sourceTopicId,
      wordCount: topic.wordCount,
      readingMinutes: topic.readingMinutes,
      available: topic.available,
      studyAvailable: topic.studyAvailable,
    );
  }

  /// Compact inverted postings: loaded only on the first body-text query.
  /// Each query intersects short posting lists, never loads the book's prose.
  Future<Set<String>> search(String query, {int limit = 40}) async {
    final words = seerahSearchWords(query);
    if (words.isEmpty) return {};
    final index = await (_index ??= _readIndex());
    final ids = (index['topics'] as List<dynamic>).cast<String>();
    final terms = index['terms'] as Map<String, dynamic>;
    Set<int>? hits;
    for (final word in words) {
      final posting = (terms[word] as List<dynamic>? ?? []).cast<int>().toSet();
      hits = hits == null ? posting : hits.intersection(posting);
      if (hits.isEmpty) return {};
    }
    final sorted = hits!.toList()..sort();
    return sorted
        .take(limit)
        .where((i) => i >= 0 && i < ids.length)
        .map((i) => ids[i])
        .toSet();
  }

  Future<Map<String, dynamic>> _readIndex() async {
    try {
      return jsonDecode(
            await bundle.loadString(
              language == ReaderLanguage.hinglish
                  ? 'assets/seerah/hinglish/search_index.json'
                  : 'assets/seerah/search_index.json',
              cache: false,
            ),
          )
          as Map<String, dynamic>;
    } catch (_) {
      _index = null;
      rethrow;
    }
  }

  void dispose() {
    _disposed = true;
    _topics.clear();
    _inFlight.clear();
    _manifest = null;
    _index = null;
  }
}

final chapterProvider = Provider.autoDispose.family<ChapterModel?, String>(
  (ref, id) => ref
      .watch(bookProvider)
      .asData
      ?.value
      .chapters
      .where((c) => c.id == id)
      .firstOrNull,
);
// ══════════════════════════════════════════════════════════════════════
// READING PROGRESS PROVIDER
// ══════════════════════════════════════════════════════════════════════

class ReadingProgress {
  final String? lastChapterId;
  final String? lastTopicId;
  final String? lastChapterTitle;
  final String? lastTopicTitle;
  final int? lastChapterNumber;
  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;

  const ReadingProgress({
    this.lastChapterId,
    this.lastTopicId,
    this.lastChapterTitle,
    this.lastTopicTitle,
    this.lastChapterNumber,
    this.completedTopicIds = const {},
    this.bookmarkedTopicIds = const {},
  });

  bool get hasProgress => lastChapterId != null && lastTopicId != null;

  /// Calculate overall reading progress (% of total topics completed).
  double overallProgress(BookModel book) {
    final ids = book.chapters
        .expand((c) => c.topics)
        .where((t) => t.available)
        .map((t) => t.id)
        .toSet();
    if (ids.isEmpty) return 0;
    return completedTopicIds.intersection(ids).length / ids.length;
  }

  ReadingProgress copyWith({
    String? lastChapterId,
    String? lastTopicId,
    String? lastChapterTitle,
    String? lastTopicTitle,
    int? lastChapterNumber,
    Set<String>? completedTopicIds,
    Set<String>? bookmarkedTopicIds,
  }) {
    return ReadingProgress(
      lastChapterId: lastChapterId ?? this.lastChapterId,
      lastTopicId: lastTopicId ?? this.lastTopicId,
      lastChapterTitle: lastChapterTitle ?? this.lastChapterTitle,
      lastTopicTitle: lastTopicTitle ?? this.lastTopicTitle,
      lastChapterNumber: lastChapterNumber ?? this.lastChapterNumber,
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      bookmarkedTopicIds: bookmarkedTopicIds ?? this.bookmarkedTopicIds,
    );
  }
}

class ReadingProgressNotifier extends StateNotifier<ReadingProgress> {
  static const _prefix = 'seerah_reader_';

  late final Future<void> _ready;
  ReadingProgressNotifier() : super(const ReadingProgress()) {
    _ready = _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final completedRaw =
        prefs.getStringList('${_prefix}completed_topics') ?? [];
    if (!mounted) return;
    state = ReadingProgress(
      lastChapterId: prefs.getString('${_prefix}last_chapter_id'),
      lastTopicId: prefs.getString('${_prefix}last_topic_id'),
      lastChapterTitle: prefs.getString('${_prefix}last_chapter_title'),
      lastTopicTitle: prefs.getString('${_prefix}last_topic_title'),
      lastChapterNumber: prefs.getInt('${_prefix}last_chapter_number'),
      completedTopicIds: completedRaw.toSet(),
      bookmarkedTopicIds: (prefs.getStringList('${_prefix}bookmarks') ?? [])
          .toSet(),
    );
  }

  Future<void> savePosition({
    required String chapterId,
    required String topicId,
    required String chapterTitle,
    required String topicTitle,
    required int chapterNumber,
  }) async {
    await _ready;
    if (!mounted) return;
    state = state.copyWith(
      lastChapterId: chapterId,
      lastTopicId: topicId,
      lastChapterTitle: chapterTitle,
      lastTopicTitle: topicTitle,
      lastChapterNumber: chapterNumber,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('${_prefix}last_chapter_id', chapterId);
    await prefs.setString('${_prefix}last_topic_id', topicId);
    await prefs.setString('${_prefix}last_chapter_title', chapterTitle);
    await prefs.setString('${_prefix}last_topic_title', topicTitle);
    await prefs.setInt('${_prefix}last_chapter_number', chapterNumber);
  }

  Future<void> markTopicCompleted(String topicId) async {
    await _ready;
    if (!mounted) return;
    final updated = {...state.completedTopicIds, topicId};
    state = state.copyWith(completedTopicIds: updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('${_prefix}completed_topics', updated.toList());
  }

  Future<void> migrateAliases(Map<String, String> aliases) async {
    await _ready;
    if (!mounted || aliases.isEmpty) return;
    final old = state;
    final bookmarks = old.bookmarkedTopicIds
        .map((id) => aliases[id] ?? id)
        .toSet();
    final last = aliases[old.lastTopicId] ?? old.lastTopicId;
    final completed = old.completedTopicIds
        .map((id) => aliases[id] ?? id)
        .toSet();
    if (last == old.lastTopicId &&
        completed.difference(old.completedTopicIds).isEmpty &&
        bookmarks.difference(old.bookmarkedTopicIds).isEmpty) {
      return;
    }
    // Never delete unknown legacy IDs: future editions may restore them.
    state = old.copyWith(
      lastTopicId: last,
      completedTopicIds: completed,
      bookmarkedTopicIds: bookmarks,
    );
    final prefs = await SharedPreferences.getInstance();
    if (last != null) await prefs.setString('${_prefix}last_topic_id', last);
    await prefs.setStringList('${_prefix}completed_topics', completed.toList());
    await prefs.setStringList('${_prefix}bookmarks', bookmarks.toList());
  }

  Future<void> toggleBookmark(String topicId) async {
    await _ready;
    if (!mounted) return;
    final bookmarks = {...state.bookmarkedTopicIds};
    if (!bookmarks.remove(topicId)) bookmarks.add(topicId);
    state = state.copyWith(bookmarkedTopicIds: bookmarks);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('${_prefix}bookmarks', bookmarks.toList());
  }

  bool isTopicCompleted(String topicId) =>
      state.completedTopicIds.contains(topicId);
}

final readingProgressProvider =
    StateNotifierProvider.autoDispose<ReadingProgressNotifier, ReadingProgress>(
      (ref) => ReadingProgressNotifier(),
    );

/// Mirrors development index normalization without a runtime Unicode package.
/// English source uses Latin accents; decomposed marks are also discarded.
Set<String> seerahSearchWords(String text) {
  const folds = {
    'àáâãäåāăą': 'a',
    'èéêëēĕėęě': 'e',
    'ìíîïīĭįı': 'i',
    'òóôõöøōŏő': 'o',
    'ùúûüūŭůűų': 'u',
    'çćĉċč': 'c',
    'ñńņň': 'n',
    'ýÿŷ': 'y',
    'śŝşš': 's',
    'źżž': 'z',
  };
  var value = text.toLowerCase();
  for (final entry in folds.entries) {
    value = value.replaceAll(RegExp('[${entry.key}]'), entry.value);
  }
  value = value.replaceAll(RegExp(r"['‘’`\u0300-\u036f]"), '');
  return RegExp(
    r'[\p{L}\p{N}]+',
    unicode: true,
  ).allMatches(value).map((m) => m.group(0)!).toSet();
}
