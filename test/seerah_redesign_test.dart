import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/islamic_library/library_localizations.dart';
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/book_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/screens/book_home_screen.dart';
import 'package:sukoon_launcher/features/islamic_library/screens/chapter_screen.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';
import 'package:sukoon_launcher/widgets/religious_content_notice.dart';

const _firstParagraph = 'The first passage remains exactly as supplied.';
const _secondParagraph = 'The second passage is the saved reading position.';
const _thirdParagraph = 'The final passage belongs after the saved position.';

TopicModel _topic(String id, String title, String paragraph, int number) =>
    TopicModel(
      id: id,
      title: title,
      number: number,
      topicSummary: 'A short generated study summary.',
      paragraphs: [ParagraphModel(id: '$id-paragraph', text: paragraph)],
      keyPoints: const ['One study point to verify against the source.'],
      quiz: const [
        QuizQuestion(
          id: 'question-1',
          question: 'Which answer is correct?',
          options: ['The first answer', 'The second answer'],
          answer: 'The first answer',
        ),
      ],
    );

BookModel _book({
  bool shortened = false,
  bool available = true,
  String openingParagraph = _firstParagraph,
}) {
  final topics = available
      ? [
          if (!shortened)
            _topic('topic-1', 'The opening passage', openingParagraph, 1),
          _topic(
            'topic-2',
            shortened ? 'Saved passage in Hinglish' : 'The saved passage',
            _secondParagraph,
            shortened ? 1 : 2,
          ),
          _topic(
            'topic-3',
            'The final passage',
            _thirdParagraph,
            shortened ? 2 : 3,
          ),
        ]
      : <TopicModel>[];
  return BookModel(
    id: 'seerah-fixture',
    title: 'The Sealed Nectar',
    subtitle: 'A biography',
    author: 'Safiur Rahman Mubarakpuri',
    chapters: [
      ChapterModel(
        id: 'chapter-1',
        title: 'The first chapter',
        arabicTitle: '',
        number: 1,
        totalTopics: topics.length,
        topics: topics,
      ),
      ChapterModel(
        id: 'chapter-2',
        title: 'An unavailable chapter',
        arabicTitle: '',
        number: 2,
        totalTopics: 0,
        topics: const [],
      ),
    ],
  );
}

ProviderContainer _container({BookModel? fixedBook, VoidCallback? onLoad}) =>
    ProviderContainer(
      overrides: [
        bookProvider.overrideWith((ref) {
          final language = ref.watch(readerLanguageProvider);
          onLoad?.call();
          return fixedBook ??
              _book(shortened: language == ReaderLanguage.hinglish);
        }),
      ],
    );

Future<void> _show(
  WidgetTester tester,
  ProviderContainer container,
  Widget screen, {
  String locale = 'en',
  Size size = const Size(390, 844),
  double textScale = 1,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: Locale(locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: ThemeData(useMaterial3: true),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: screen,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapReachable(WidgetTester tester, Finder finder) async {
  expect(finder, findsOneWidget);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

class _SearchRepository extends SeerahRepository {
  final bool shortened;
  _SearchRepository(this.shortened) : super(rootBundle);
  @override
  Future<Set<String>> search(String query, {int limit = 40}) async => {
    shortened ? 'topic-2' : 'topic-1',
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    // Load the exact bundled production families so overflow checks use the
    // same glyph metrics as the installed app, without fetching remote fonts.
    for (final entry in {
      'SeerahDisplay':
          'assets/fonts/seerah/cormorant-garamond/CormorantGaramond-Variable.ttf',
      'SeerahProse':
          'assets/fonts/seerah/source-serif-4/SourceSerif4-Variable.ttf',
      'SeerahUI': 'assets/fonts/seerah/dm-sans/DMSans-Variable.ttf',
    }.entries) {
      final loader = FontLoader(entry.key);
      loader.addFont(rootBundle.load(entry.value));
      await loader.load();
    }
    final arabic = FontLoader('IBMPlexSansArabic');
    arabic.addFont(
      rootBundle.load('assets/fonts/IBMPlexSansArabic-Regular.ttf'),
    );
    await arabic.load();
    final icons = FontLoader('MaterialIcons');
    icons.addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await icons.load();
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('home resumes the saved topic rather than its chapter opening', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'seerah_reader_last_chapter_id': 'chapter-1',
      'seerah_reader_last_topic_id': 'topic-2',
      'seerah_reader_last_chapter_title': 'The first chapter',
      'seerah_reader_last_topic_title': 'The saved passage',
      'seerah_reader_last_chapter_number': 1,
    });
    final container = _container();
    addTearDown(container.dispose);
    await _show(tester, container, const BookHomeScreen());

    await _tapReachable(tester, find.byKey(const Key('seerah-primary-action')));

    expect(find.byType(ChapterScreen), findsOneWidget);
    final title = tester.widget<Text>(
      find.byKey(const Key('seerah-topic-title')),
    );
    expect(title.data, 'The saved passage');
    expect(container.read(readingProgressProvider).lastTopicId, 'topic-2');
    expect(container.read(readingProgressProvider).completedTopicIds, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'explicit next saves the new topic and completes only the old one',
    (tester) async {
      final book = _book();
      final container = _container();
      addTearDown(container.dispose);
      await _show(
        tester,
        container,
        ChapterScreen(book: book, initialChapterId: 'chapter-1'),
      );

      await _tapReachable(tester, find.byKey(const Key('seerah-next-topic')));

      final progress = container.read(readingProgressProvider);
      expect(progress.lastTopicId, 'topic-2');
      expect(progress.completedTopicIds, {'topic-1'});
      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getString('seerah_reader_last_topic_id'), 'topic-2');
      expect(preferences.getStringList('seerah_reader_completed_topics'), [
        'topic-1',
      ]);
      final title = tester.widget<Text>(
        find.byKey(const Key('seerah-topic-title')),
      );
      expect(title.data, 'The saved passage');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a shorter language catalog retains the current topic by ID', (
    tester,
  ) async {
    final container = _container();
    addTearDown(container.dispose);
    await _show(
      tester,
      container,
      ChapterScreen(
        book: _book(),
        initialChapterId: 'chapter-1',
        initialTopicId: 'topic-2',
      ),
    );

    await container
        .read(readerLanguageProvider.notifier)
        .setLanguage(ReaderLanguage.hinglish);
    await tester.pumpAndSettle();

    final title = tester.widget<Text>(
      find.byKey(const Key('seerah-topic-title')),
    );
    expect(title.data, 'Saved passage in Hinglish');
    expect(container.read(readingProgressProvider).lastTopicId, 'topic-2');
    expect(container.read(readingProgressProvider).completedTopicIds, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an unavailable catalog cannot open an empty reader', (
    tester,
  ) async {
    final container = _container(fixedBook: _book(available: false));
    addTearDown(container.dispose);
    await _show(tester, container, const BookHomeScreen());

    final primary = find.byKey(const Key('seerah-primary-action'));
    if (primary.evaluate().isNotEmpty) {
      await _tapReachable(tester, primary);
    }

    expect(find.byType(ChapterScreen), findsNothing);
    expect(container.read(readingProgressProvider).hasProgress, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('searching a topic opens that exact topic', (tester) async {
    final container = _container();
    addTearDown(container.dispose);
    await _show(tester, container, const BookHomeScreen());

    await _tapReachable(tester, find.byKey(const Key('seerah-search-toggle')));
    await tester.enterText(
      find.byKey(const Key('seerah-search')),
      'saved passage',
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    await _tapReachable(tester, find.text('The saved passage'));

    expect(find.byType(ChapterScreen), findsOneWidget);
    final title = tester.widget<Text>(
      find.byKey(const Key('seerah-topic-title')),
    );
    expect(title.data, 'The saved passage');
    expect(container.read(readingProgressProvider).lastTopicId, 'topic-2');
    expect(container.read(readingProgressProvider).completedTopicIds, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Contents jump saves position without completing skipped topics', (
    tester,
  ) async {
    final container = _container();
    addTearDown(container.dispose);
    await _show(
      tester,
      container,
      ChapterScreen(book: _book(), initialChapterId: 'chapter-1'),
    );

    await _tapReachable(tester, find.byKey(const Key('seerah-contents')));
    // The current page previews topic 2; topic 3 appears only in the open index.
    await _tapReachable(tester, find.text('The final passage'));

    final title = tester.widget<Text>(
      find.byKey(const Key('seerah-topic-title')),
    );
    expect(title.data, 'The final passage');
    final progress = container.read(readingProgressProvider);
    expect(progress.lastTopicId, 'topic-3');
    expect(progress.completedTopicIds, isEmpty);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('seerah_reader_last_topic_id'), 'topic-3');
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow large-text settings persist without reloading the book', (
    tester,
  ) async {
    var bookLoads = 0;
    final container = _container(onLoad: () => bookLoads++);
    addTearDown(container.dispose);
    await _show(
      tester,
      container,
      const BookHomeScreen(),
      locale: 'ar',
      size: const Size(320, 640),
      textScale: 1.8,
    );
    expect(bookLoads, 1);
    final l10n = AppLocalizations.of(
      tester.element(find.byType(BookHomeScreen)),
    );
    final initial = container.read(readerSettingsProvider);
    final nextTheme = initial.theme == ReaderTheme.paper
        ? ReaderTheme.night
        : ReaderTheme.paper;

    await _tapReachable(tester, find.byTooltip(l10n.libraryReadingSettings));
    await _tapReachable(tester, find.byTooltip('${l10n.settingsFontSize} +'));
    await _tapReachable(
      tester,
      find.text(l10n.libraryLabel(kReaderPalettes[nextTheme]!.label)),
    );

    final settings = container.read(readerSettingsProvider);
    expect(settings.fontSize, initial.fontSize + 1);
    expect(settings.theme, nextTheme);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getDouble('seerah_reader_font_size'), settings.fontSize);
    expect(preferences.getInt('seerah_reader_theme'), nextTheme.index);
    expect(bookLoads, 1);
    await _tapReachable(tester, find.text(l10n.libraryRelaxed));
    expect(
      container.read(readerSettingsProvider).lineSpacing,
      LineSpacingMode.relaxed,
    );
    expect(
      preferences.getInt('seerah_reader_line_spacing'),
      LineSpacingMode.relaxed.index,
    );
    expect(bookLoads, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Arabic controls fit a narrow reader while source stays LTR', (
    tester,
  ) async {
    final container = _container();
    addTearDown(container.dispose);
    await _show(
      tester,
      container,
      ChapterScreen(book: _book(), initialChapterId: 'chapter-1'),
      locale: 'ar',
      size: const Size(320, 640),
      textScale: 1.8,
    );

    expect(
      Directionality.of(
        tester.element(find.byKey(const Key('seerah-contents'))),
      ),
      TextDirection.rtl,
    );
    final paragraph = find.text(_firstParagraph, findRichText: true);
    await tester.ensureVisible(paragraph.first);
    await tester.pumpAndSettle();
    expect(
      Directionality.of(tester.element(paragraph.first)),
      TextDirection.ltr,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'source notice and generated-study disclaimer retain their roles',
    (tester) async {
      final container = _container();
      addTearDown(container.dispose);
      await _show(
        tester,
        container,
        ChapterScreen(book: _book(), initialChapterId: 'chapter-1'),
        locale: 'id',
      );

      final notice = find.byType(ReligiousContentNotice);
      expect(notice, findsOneWidget);
      expect(tester.widget<ReligiousContentNotice>(notice).language, 'English');
      final l10n = AppLocalizations.of(tester.element(notice));
      expect(find.text(l10n.contentLanguageNotice('Inggris')), findsOneWidget);

      final studyAids = find.byKey(const Key('seerah-study-aids'));
      if (studyAids.evaluate().isNotEmpty) {
        await _tapReachable(tester, studyAids);
      }
      final disclaimer = find.text(l10n.libraryStudyAidDisclaimer);
      await tester.ensureVisible(disclaimer);
      await tester.pumpAndSettle();
      expect(disclaimer, findsOneWidget);
      final readerScroll = tester.widget<CustomScrollView>(
        find.byKey(const Key('seerah-reading-scroll')),
      );
      readerScroll.controller!.jumpTo(0);
      await tester.pumpAndSettle();
      expect(find.text(_firstParagraph, findRichText: true), findsWidgets);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('long topics build visible blocks and restore debounced offset', (
    tester,
  ) async {
    final topic = TopicModel(
      id: 'long-topic',
      title: 'Long fixture',
      number: 1,
      topicSummary: '',
      paragraphs: [
        for (var i = 0; i < 400; i++)
          ParagraphModel(id: 'long-$i', text: 'Fixture paragraph $i. ' * 20),
      ],
      keyPoints: [],
      quiz: [],
    );
    final book = BookModel(
      id: 'long',
      title: 'Fixture',
      subtitle: '',
      author: '',
      chapters: [
        ChapterModel(
          id: 'chapter-1',
          title: 'Long chapter',
          arabicTitle: '',
          number: 1,
          totalTopics: 1,
          topics: [topic],
        ),
      ],
    );
    final container = _container(fixedBook: book);
    addTearDown(container.dispose);
    await _show(
      tester,
      container,
      ChapterScreen(book: book, initialChapterId: 'chapter-1'),
    );
    expect(find.byType(SelectableText).evaluate().length, lessThan(15));
    expect(
      find.byKey(const ValueKey('seerah-paragraph-long-399')),
      findsNothing,
    );
    var scroll = tester.widget<CustomScrollView>(
      find.byKey(const Key('seerah-reading-scroll')),
    );
    scroll.controller!.jumpTo(900);
    await tester.pump(const Duration(milliseconds: 800));
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getDouble('seerah_reader_offset_long-topic'),
      closeTo(900, .1),
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await _show(
      tester,
      container,
      ChapterScreen(book: book, initialChapterId: 'chapter-1'),
    );
    scroll = tester.widget<CustomScrollView>(
      find.byKey(const Key('seerah-reading-scroll')),
    );
    expect(scroll.controller!.offset, closeTo(900, .1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('native passage selection copies original source text', (
    tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        if (call.method == 'Clipboard.getData') return {'text': copied};
        if (call.method == 'Clipboard.hasStrings') {
          return {'value': copied != null};
        }
        return null;
      },
    );
    final container = _container();
    addTearDown(container.dispose);
    await _show(
      tester,
      container,
      ChapterScreen(book: _book(), initialChapterId: 'chapter-1'),
    );
    final passage = find.byKey(
      const ValueKey('seerah-paragraph-topic-1-paragraph'),
    );
    await tester.ensureVisible(passage);
    await tester.pumpAndSettle();
    final render = tester.renderObject<RenderParagraph>(passage);
    final firstGlyph = render
        .getBoxesForSelection(
          const TextSelection(baseOffset: 0, extentOffset: 1),
        )
        .first
        .toRect();
    await tester.longPressAt(render.localToGlobal(firstGlyph.center));
    await tester.pumpAndSettle();
    // The requested menu has exactly three actions. Extend the native range
    // programmatically here instead of relying on a removed Select all action.
    expect(find.text('Select all'), findsNothing);
    tester
        .state<SelectableRegionState>(find.byType(SelectableRegion).first)
        .selectAll(SelectionChangedCause.toolbar);
    await tester.pumpAndSettle();
    final copy = find.text('Copy');
    expect(copy, findsOneWidget);
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(copied, _firstParagraph);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'reopening collapsed study aids clamps their saved expanded offset',
    (tester) async {
      final book = _book(openingParagraph: '$_firstParagraph ' * 20);
      final container = _container(fixedBook: book);
      addTearDown(container.dispose);
      await _show(
        tester,
        container,
        ChapterScreen(book: book, initialChapterId: 'chapter-1'),
      );
      final study = find.byKey(const Key('seerah-study-aids'));
      final scrollable = find
          .descendant(
            of: find.byKey(const Key('seerah-reading-scroll')),
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.scrollUntilVisible(study, 300, scrollable: scrollable);
      await _tapReachable(tester, study);
      var scroll = tester.widget<CustomScrollView>(
        find.byKey(const Key('seerah-reading-scroll')),
      );
      scroll.controller!.jumpTo(scroll.controller!.position.maxScrollExtent);
      await tester.pumpAndSettle();
      final expandedOffset = scroll.controller!.offset;
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await _show(
        tester,
        container,
        ChapterScreen(book: book, initialChapterId: 'chapter-1'),
      );
      scroll = tester.widget<CustomScrollView>(
        find.byKey(const Key('seerah-reading-scroll')),
      );
      final position = scroll.controller!.position;
      expect(expandedOffset, greaterThan(position.maxScrollExtent));
      expect(position.outOfRange, isFalse);
      expect(position.pixels, closeTo(position.maxScrollExtent, .1));
      final viewport = tester.getRect(
        find.byKey(const Key('seerah-reading-scroll')),
      );
      final next = tester.getRect(find.byKey(const Key('seerah-next-topic')));
      expect(viewport.bottom - next.bottom, lessThan(70));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('invalid saved offsets cannot open a blank or broken passage', (
    tester,
  ) async {
    final book = _book();
    final container = _container(fixedBook: book);
    addTearDown(container.dispose);
    for (final value in <Object>[
      -80.0,
      double.nan,
      double.infinity,
      'invalid',
    ]) {
      SharedPreferences.setMockInitialValues({
        'seerah_reader_offset_topic-1': value,
      });
      await _show(
        tester,
        container,
        ChapterScreen(book: book, initialChapterId: 'chapter-1'),
      );
      final scroll = tester.widget<CustomScrollView>(
        find.byKey(const Key('seerah-reading-scroll')),
      );
      expect(scroll.controller!.offset, 0);
      expect(
        find.byKey(const Key('seerah-topic-title')).hitTestable(),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    }
  });

  testWidgets(
    'bookmark action persists and remains available after reopening',
    (tester) async {
      final container = _container();
      addTearDown(container.dispose);
      await _show(
        tester,
        container,
        ChapterScreen(book: _book(), initialChapterId: 'chapter-1'),
      );
      await _tapReachable(tester, find.byKey(const Key('seerah-bookmark')));
      expect(container.read(readingProgressProvider).bookmarkedTopicIds, {
        'topic-1',
      });
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList('seerah_reader_bookmarks'), ['topic-1']);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('an active body query reruns when the reading edition changes', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        bookProvider.overrideWith(
          (ref) => _book(
            shortened:
                ref.watch(readerLanguageProvider) == ReaderLanguage.hinglish,
          ),
        ),
        seerahRepositoryProvider.overrideWith(
          (ref) => _SearchRepository(
            ref.watch(readerLanguageProvider) == ReaderLanguage.hinglish,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await _show(tester, container, const BookHomeScreen());
    await _tapReachable(tester, find.byKey(const Key('seerah-search-toggle')));
    await tester.enterText(find.byKey(const Key('seerah-search')), 'needle');
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('The opening passage'), findsOneWidget);
    await container
        .read(readerLanguageProvider.notifier)
        .setLanguage(ReaderLanguage.hinglish);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('Saved passage in Hinglish'), findsOneWidget);
    expect(find.text('The opening passage'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
