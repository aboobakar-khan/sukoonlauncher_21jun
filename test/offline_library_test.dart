import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sukoon_launcher/features/hadith_dua/models/hadith_dua_models.dart';
import 'package:sukoon_launcher/features/hadith_dua/services/hadith_dua_service.dart';
import 'package:sukoon_launcher/features/hadith_dua/screens/minimalist_hadith_screen.dart';
import 'package:sukoon_launcher/features/hadith_dua/providers/hadith_dua_provider.dart';
import 'package:sukoon_launcher/services/offline_content_manager.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reader load more advances to the next server page', (
    tester,
  ) async {
    late Directory directory;
    await tester.runAsync(() async {
      directory = await Directory.systemTemp.createTemp('hadith-reader-');
      Hive.init(directory.path);
      await Hive.openBox('settings');
      await Hive.openBox<String>('read_hadiths');
      await Hive.openBox<String>('hadith_settings');
      await Hive.openLazyBox<String>('hadith_offline_v2');
      final metadata = await Hive.openBox<String>('offline_content_v2');
      await metadata.put(
        'download_status',
        '{"hadithComplete":true,"duaComplete":true}',
      );
    });
    addTearDown(() async {
      await Hive.close();
      await directory.delete(recursive: true);
    });

    final requests = <int>[];
    final service = HadithDuaService(
      client: MockClient((request) async {
        final page = int.parse(request.url.queryParameters['page']!);
        requests.add(page);
        return http.Response(
          jsonEncode({
            'hadiths': {
              'current_page': page,
              'last_page': 2,
              'data': [
                {'hadithNumber': page, 'hadithEnglish': 'Reader page $page'},
              ],
            },
          }),
          200,
        );
      }),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hadithDuaServiceProvider.overrideWithValue(service),
          hadithNavDepthProvider.overrideWith((ref) => 2),
        ],
        child: const MaterialApp(home: MinimalistHadithScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reader page 1'), findsOneWidget);
    await tester.tap(find.text('Load more'));
    await tester.pumpAndSettle();
    expect(find.text('Reader page 1'), findsOneWidget);
    expect(find.text('Reader page 2'), findsOneWidget);
    expect(find.text('Load more'), findsNothing);
    expect(requests, [1, 2]);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test(
    'reader keeps earlier pages and retries an interrupted continuation',
    () async {
      final requests = <int>[];
      var interrupt = true;
      final service = HadithDuaService(
        client: MockClient((request) async {
          final page = int.parse(request.url.queryParameters['page']!);
          requests.add(page);
          expect(request.url.queryParameters['chapter'], '4');
          if (page == 2 && interrupt) return http.Response('', 503);
          return http.Response(
            jsonEncode({
              'hadiths': {
                'current_page': page,
                'last_page': 2,
                'data': [
                  {'hadithNumber': page, 'hadithEnglish': 'Page $page'},
                ],
              },
            }),
            200,
          );
        }),
      );
      final book = HadithCollection.collections.first;
      final first = await service.fetchHadithListing(book, chapterId: 4);
      expect(first.hasMore, isTrue);
      final partial = await service.fetchHadithListing(
        book,
        chapterId: 4,
        maxPages: 2,
      );
      expect(partial.items.map((h) => h.hadithNumber), [1]);
      expect(partial.pagesLoaded, 1);
      expect(partial.hasMore, isTrue);
      interrupt = false;
      final full = await service.fetchHadithListing(
        book,
        chapterId: 4,
        maxPages: 2,
      );
      expect(full.items.map((h) => h.hadithNumber), [1, 2]);
      expect(full.hasMore, isFalse);
      expect(requests, [1, 2, 2, 2]);
      expect((await service.fetchHadiths(book, chapterId: 4)).length, 1);
    },
  );

  test('an interrupted book download cannot be marked complete', () async {
    var interrupt = true;
    final service = HadithDuaService(
      client: MockClient((request) async {
        final page = int.parse(request.url.queryParameters['page']!);
        if (page == 2 && interrupt) return http.Response('', 503);
        return http.Response(
          jsonEncode({
            'hadiths': {
              'current_page': page,
              'last_page': 2,
              'data': [
                {'hadithNumber': page, 'hadithEnglish': 'Page $page'},
              ],
            },
          }),
          200,
        );
      }),
    );
    final book = HadithCollection.collections.first;
    await expectLater(
      service.downloadHadithsForOffline(book),
      throwsStateError,
    );
    interrupt = false;
    expect(
      (await service.downloadHadithsForOffline(
        book,
      )).map((h) => h.hadithNumber),
      [1, 2],
    );
  });

  test('cold reads find older Hadith keys by collection and chapter', () async {
    final directory = await Directory.systemTemp.createTemp('offline-library-');
    Hive.init(directory.path);
    addTearDown(() async {
      await Hive.close();
      await directory.delete(recursive: true);
    });

    final metadata = await Hive.openBox<String>('offline_content_v2');
    await metadata.put(
      'download_status',
      '{"hadithComplete":true,"duaComplete":true}',
    );
    await metadata.put('downloaded_collections', '{"abudawud":true}');
    final rows = await Hive.openLazyBox<String>('hadith_offline_v2');
    String record(int number, int chapter) => jsonEncode({
      'hadithnumber': number,
      'collection': 'Abu Dawud',
      'text': 'Cached record $number',
      'reference': {'book': chapter, 'hadith': number},
    });
    await rows.putAll({
      'abu-dawud_10': record(10, 2),
      'abu-dawud_11': 'invalid json',
      'abu-dawud_12': record(12, 3),
      'abu-dawood_2': record(2, 2),
      'sunan-abu-dawud_2': record(2, 2),
      'muslim_3': record(3, 2),
    });
    await Hive.close();

    final manager = OfflineContentManager();
    addTearDown(manager.dispose);
    final entry = await manager.getCachedHadith('abudawud', 10);
    expect(entry?.text, 'Cached record 10');
    expect(manager.isCollectionDownloaded('abudawud'), isTrue);
    for (final collection in ['abudawud', 'Sunan Abu Dawud', 'abu-dawood']) {
      final chapter = await manager.getCachedHadithsByChapter(
        collectionId: collection,
        chapterNumber: 2,
      );
      expect(chapter.map((h) => h.hadithNumber), [2, 10]);
    }
    expect(await manager.getCachedHadith('unknown', 2), isNull);
    expect(
      (await manager.getCachedHadithsByChapter(
        collectionId: 'abudawud',
        chapterNumber: 3,
      )).single.hadithNumber,
      12,
    );

    await manager.clearHadithCache();
    expect(manager.isCollectionDownloaded('abudawud'), isFalse);
    expect(await manager.getCachedHadiths(collectionId: 'abudawud'), isEmpty);
  });
}
