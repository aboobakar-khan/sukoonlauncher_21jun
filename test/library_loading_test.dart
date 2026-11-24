import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/hadith_dua/screens/dua_adhkar_category_screen.dart';
import 'package:sukoon_launcher/features/hadith_dua/screens/dua_adhkar_detail_screen.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/book_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/features/quran/services/quran_service.dart';
import 'package:sukoon_launcher/features/quran/services/word_by_word_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Quran catalog matches every bundled surah', () async {
    final watch = Stopwatch()..start();
    final catalog = await QuranService().loadSurahs();
    watch.stop();
    // ignore: avoid_print
    print('Local Quran catalog: ${watch.elapsedMicroseconds} us');
    final rows =
        jsonDecode(await rootBundle.loadString('assets/quran/quran_en.json'))
            as List;
    expect(catalog.length, 114);
    for (var i = 0; i < rows.length; i++) {
      final s = catalog[i];
      expect(
        [s.id, s.name, s.transliteration, s.translation, s.type, s.totalVerses],
        [
          'id',
          'name',
          'transliteration',
          'translation',
          'type',
          'total_verses',
        ].map((k) => rows[i][k]).toList(),
      );
    }
  });
  test('word glosses retain word order and exclude the ayah marker', () async {
    final service = await WordByWordService.load();
    expect(service.englishFor(1, 1), [
      'In (the) name',
      '(of) Allah',
      'the Most Gracious',
      'the Most Merciful',
    ]);
    expect(service.englishFor(74, 31), hasLength(57));
  });
  test('Seerah preserves both chapter catalogs and topic order', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    for (final lang in ReaderLanguage.values) {
      await container.read(readerLanguageProvider.notifier).setLanguage(lang);
      final watch = Stopwatch()..start();
      final book = await container.read(bookProvider.future);
      watch.stop();
      // ignore: avoid_print
      print('Seerah ${lang.name}: ${watch.elapsedMicroseconds} us');
      expect(book.chapters.length, 48);
      var nextTopic = 1;
      for (final chapter in book.chapters) {
        final n = chapter.number;
        final path = 'assets/${lang.assetPrefix}_ch${n == 1 ? '1_v2' : n}.json';
        if (!manifest.listAssets().contains(path)) {
          expect(chapter.topics, isEmpty);
          continue;
        }
        final raw = jsonDecode(await rootBundle.loadString(path));
        final source = n == 1 ? raw['book']['chapters'][0] : raw;
        expect(chapter.title, source['title']);
        expect(
          chapter.topics.map((t) => t.id),
          (source['topics'] as List).map((t) => t['id']),
        );
        for (final topic in chapter.topics) {
          expect(topic.number, nextTopic++);
        }
      }
    }
  });
  test(
    'an invalid optional Seerah chapter leaves other chapters readable',
    () async {
      final book = await loadBook(
        _DamagedChapterBundle(),
        ReaderLanguage.english,
      );
      expect(book.chapters.first.topics, isNotEmpty);
      expect(book.chapters[2].number, 3);
      expect(book.chapters[2].topics, isEmpty);
      expect(book.chapters[5].topics, isNotEmpty);
    },
  );

  test('Dua category index retains each entry in source order', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final entries = await container.read(hisnulMuslimProvider.future);
    final categories = container.read(entriesByCategoryProvider).requireValue;
    expect(categories.values.expand((group) => group).length, entries.length);
    for (final category in categories.entries) {
      expect(
        category.value,
        entries.where((entry) => entry.category == category.key),
      );
    }
  });

  testWidgets(
    'Dua search results remain reachable above a landscape keyboard',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(600, 280);
      tester.view.viewInsets = const FakeViewPadding(bottom: 150);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [hisnulMuslimProvider.overrideWith((ref) => [])],
          child: const MaterialApp(
            home: DuaAdhkarDetailScreen(categoryName: 'Morning Adhkar'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pump();
      await tester.enterText(find.byType(TextField), 'missing');
      await tester.pump();
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -180));
      await tester.pumpAndSettle();
      expect(find.text('No results found').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

class _DamagedChapterBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/ar_raheeq_ch3.json') {
      return ByteData.sublistView(Uint8List.fromList(utf8.encode('{damaged')));
    }
    return rootBundle.load(key);
  }
}
