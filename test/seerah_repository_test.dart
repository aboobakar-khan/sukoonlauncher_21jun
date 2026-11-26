import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/book_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';

class _Bundle extends CachingAssetBundle {
  final calls = <String>[];
  final failures = <String, int>{};
  final data = <String, Object>{
    'assets/seerah/manifest.json': {
      'id': 'test',
      'title': 'Fixture book',
      'chapters': [
        {
          'id': 'ch-1',
          'number': 1,
          'topics': [
            for (var i = 1; i <= 4; i++)
              {
                'id': 't$i',
                'contentAsset': 't$i.json',
                'contentHash': 'h$i',
                'studyAsset': 'a$i.json',
              },
          ],
        },
      ],
    },
    'assets/seerah/search_index.json': {
      'topics': ['t1', 't2'],
      'terms': {
        'historic': [0, 1],
        'context': [1],
      },
    },
    for (var i = 1; i <= 4; i++)
      't$i.json': {
        'id': 't$i',
        'contentHash': 'h$i',
        'paragraphs': [
          {'id': 'p$i', 'text': 'Fixture prose $i'},
        ],
      },
    'a1.json': {
      'topicId': 't1',
      'sourceHash': 'h1',
      'summary': 'Study summary',
      'keyLearnings': ['A supported lesson'],
      'questions': [],
    },
  };
  @override
  Future<ByteData> load(String key) async {
    calls.add(key);
    final remaining = failures[key] ?? 0;
    if (remaining > 0) {
      failures[key] = remaining - 1;
      throw StateError('Transient fixture failure');
    }
    if (!data.containsKey(key)) throw StateError('Fixture asset missing');
    return ByteData.sublistView(
      Uint8List.fromList(utf8.encode(jsonEncode(data[key]))),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'repository construction and unused provider container load no content',
    () async {
      final bundle = _Bundle();
      final repository = SeerahRepository(bundle);
      final container = ProviderContainer(
        overrides: [seerahRepositoryProvider.overrideWith((ref) => repository)],
      );
      expect(bundle.calls, isEmpty);
      container.dispose();
      repository.dispose();
    },
  );
  test(
    'manifest-only opening, lazy selected prose, bounded LRU, disposal',
    () async {
      final bundle = _Bundle();
      final repository = SeerahRepository(bundle, cacheLimit: 2);
      final book = await repository.loadManifest();
      final topics = book.chapters.single.topics;
      expect(bundle.calls, ['assets/seerah/manifest.json']);
      expect(topics.every((t) => t.paragraphs.isEmpty), isTrue);
      await repository.loadTopic(topics[0]);
      await repository.loadTopic(topics[0]);
      expect(bundle.calls.where((p) => p == 't1.json').length, 1);
      await repository.loadTopic(topics[1]);
      await repository.loadTopic(topics[2]);
      expect(repository.cachedTopicCount, 2);
      await repository.loadTopic(topics[0]);
      expect(bundle.calls.where((p) => p == 't1.json').length, 2);
      expect(bundle.calls.contains('a1.json'), isFalse);
      repository.dispose();
      expect(repository.cachedTopicCount, 0);
    },
  );
  test(
    'study assets load only on request and reject stale source hashes',
    () async {
      final bundle = _Bundle();
      final repository = SeerahRepository(bundle);
      final book = await repository.loadManifest();
      final topic = await repository.loadTopic(
        book.chapters.single.topics.first,
      );
      expect(bundle.calls.contains('a1.json'), isFalse);
      final aid = await repository.loadStudyAids(topic);
      expect(aid.topicSummary, 'Study summary');
      bundle.data['a1.json'] = {
        'topicId': 't1',
        'sourceHash': 'old',
        'summary': 'Stale',
      };
      await expectLater(repository.loadStudyAids(topic), throwsFormatException);
    },
  );
  test(
    'body search intersects postings, limits hits and never opens prose',
    () async {
      final bundle = _Bundle();
      final repository = SeerahRepository(bundle);
      expect(await repository.search('historic context'), {'t2'});
      expect(await repository.search('historic', limit: 1), {'t1'});
      expect(await repository.search('missing'), isEmpty);
      expect(bundle.calls, ['assets/seerah/search_index.json']);
    },
  );
  test('search normalization handles accents, apostrophes and compounds', () {
    expect(seerahSearchWords("Al-Islam Qur’an Qur'an QUR’ÂN"), {
      'al',
      'islam',
      'quran',
    });
    expect(seerahSearchWords('Madi\u0304nah'), {'madinah'});
  });
  test('topic ID/hash mismatch fails closed', () async {
    final bundle = _Bundle();
    final repository = SeerahRepository(bundle);
    const metadata = TopicModel(
      id: 'wrong',
      title: '',
      number: 0,
      topicSummary: '',
      paragraphs: [],
      keyPoints: [],
      quiz: [],
      contentAsset: 't1.json',
    );
    await expectLater(repository.loadTopic(metadata), throwsFormatException);
  });
  test('failed manifest and search loads can be retried in place', () async {
    final bundle = _Bundle()
      ..failures['assets/seerah/manifest.json'] = 1
      ..failures['assets/seerah/search_index.json'] = 1;
    final repository = SeerahRepository(bundle);
    await expectLater(repository.loadManifest(), throwsStateError);
    expect((await repository.loadManifest()).chapters, hasLength(1));
    await expectLater(repository.search('historic'), throwsStateError);
    expect(await repository.search('historic'), {'t1', 't2'});
    expect(
      bundle.calls.where((k) => k.endsWith('manifest.json')),
      hasLength(2),
    );
    expect(
      bundle.calls.where((k) => k.endsWith('search_index.json')),
      hasLength(2),
    );
  });
  test(
    'concurrent topic loads deduplicate without trusting another topic ID',
    () async {
      final bundle = _Bundle();
      final repository = SeerahRepository(bundle);
      final metadata =
          (await repository.loadManifest()).chapters.single.topics.first;
      final loaded = await Future.wait([
        repository.loadTopic(metadata),
        repository.loadTopic(metadata),
      ]);
      expect(identical(loaded[0], loaded[1]), isTrue);
      expect(bundle.calls.where((k) => k == 't1.json'), hasLength(1));
      await expectLater(
        repository.loadTopic(
          const TopicModel(
            id: 'different-topic',
            title: '',
            number: 0,
            topicSummary: '',
            paragraphs: [],
            keyPoints: [],
            quiz: [],
            contentAsset: 't1.json',
            contentHash: 'h1',
          ),
        ),
        throwsFormatException,
      );
    },
  );
  test(
    'unavailable study metadata does not load a missing optional asset',
    () async {
      final bundle = _Bundle();
      final repository = SeerahRepository(bundle);
      final metadata = TopicModel.fromJson({
        'id': 't1',
        'studyAsset': 'missing.json',
        'studyAvailable': false,
      });
      expect(metadata.hasStudyAids, isFalse);
      expect(await repository.loadStudyAids(metadata), same(metadata));
      expect(bundle.calls, isEmpty);
    },
  );
  test('progress denominator counts only readable source topics', () {
    final book = BookModel.fromJson({
      'chapters': [
        {
          'topics': [
            {'id': 't1', 'available': false},
            {'id': 't2', 'available': true},
          ],
        },
      ],
    });
    expect(
      const ReadingProgress(completedTopicIds: {'t2'}).overallProgress(book),
      1,
    );
  });
  test(
    'an explicit language choice wins over an in-flight preference load',
    () async {
      SharedPreferences.setMockInitialValues({'seerah_reader_language': 1});
      final notifier = ReaderLanguageNotifier();
      await notifier.setLanguage(ReaderLanguage.english);
      expect(notifier.state, ReaderLanguage.english);
      expect(
        (await SharedPreferences.getInstance()).getInt(
          'seerah_reader_language',
        ),
        0,
      );
      notifier.dispose();
    },
  );
  test(
    'existing progress survives load races, bookmarks and alias migration',
    () async {
      SharedPreferences.setMockInitialValues({
        'seerah_reader_last_chapter_id': 'ch-1',
        'seerah_reader_last_topic_id': 'old',
        'seerah_reader_completed_topics': ['old', 'unknown-legacy'],
        'seerah_reader_bookmarks': ['old'],
      });
      final notifier = ReadingProgressNotifier();
      await notifier.migrateAliases({'old': 'new'});
      expect(notifier.state.lastTopicId, 'new');
      expect(notifier.state.completedTopicIds, {'new', 'unknown-legacy'});
      expect(notifier.state.bookmarkedTopicIds, {'new'});
      await notifier.toggleBookmark('another');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList('seerah_reader_bookmarks')!.toSet(), {
        'new',
        'another',
      });
      notifier.dispose();
    },
  );
}
