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
  test(
    'Seerah manifests preserve separate catalogs without prose or aids',
    () async {
      for (final lang in ReaderLanguage.values) {
        final path = lang == ReaderLanguage.english
            ? 'assets/seerah/manifest.json'
            : 'assets/seerah/manifest_hi.json';
        final source =
            jsonDecode(await rootBundle.loadString(path))
                as Map<String, dynamic>;
        final book = await loadBook(rootBundle, lang);
        expect(book.chapters.length, 48);
        expect(book.language, lang.label);
        final manifestChapters = source['chapters'] as List<dynamic>;
        for (var i = 0; i < book.chapters.length; i++) {
          final chapter = book.chapters[i];
          expect(chapter.title, manifestChapters[i]['title']);
          expect(
            chapter.topics.map((t) => t.id),
            (manifestChapters[i]['topics'] as List).map((t) => t['id']),
          );
          for (final topic in chapter.topics) {
            expect(topic.paragraphs, isEmpty);
            expect(topic.quiz, isEmpty);
            expect(topic.topicSummary, isEmpty);
            expect(topic.contentAsset, isNotEmpty);
          }
        }
      }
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
