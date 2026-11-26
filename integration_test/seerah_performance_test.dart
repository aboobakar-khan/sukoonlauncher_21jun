// Isolated, on-device profile test. Never targets the user's installed launcher.
import 'dart:ui' show FrameTiming;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/main.dart' as app;
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/models/reader_annotation.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/book_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/annotations_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/introduction_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/screens/book_home_screen.dart';
import 'package:sukoon_launcher/features/islamic_library/screens/chapter_screen.dart';
import 'package:sukoon_launcher/features/islamic_library/widgets/annotation_toolbar.dart';
import 'package:sukoon_launcher/providers/locale_provider.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'Seerah offline reader profile and visual regression',
    (tester) async {
      final package = await const MethodChannel(
        'com.sukoon.launcher/locale',
      ).invokeMethod<String>('getPackageName');
      expect(
        package,
        'com.sukoon.launcher.l10nqa',
        reason: 'Use ORG_GRADLE_PROJECT_sukoonQa=true. Never clear user data.',
      );
      final testErrorHandler = FlutterError.onError;
      await app.main();
      // app.main installs a production error logger; keep test failures visible.
      FlutterError.onError = testErrorHandler;
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      final navigator = app.navigatorKey.currentState!;
      final container = ProviderScope.containerOf(
        app.navigatorKey.currentContext!,
      );
      final metrics = <String, Object?>{};
      metrics['startupBookProviderExists'] = container.exists(bookProvider);
      metrics['startupRepositoryExists'] = container.exists(
        seerahRepositoryProvider,
      );
      metrics['startupAnnotationsExist'] = container.exists(
        readerAnnotationsProvider,
      );
      metrics['startupIntroductionExists'] = container.exists(
        seerahIntroductionProvider,
      );
      expect(metrics['startupBookProviderExists'], false);
      expect(metrics['startupRepositoryExists'], false);
      expect(metrics['startupAnnotationsExist'], false);
      expect(metrics['startupIntroductionExists'], false);
      final qaPreferences = await SharedPreferences.getInstance();
      // Reset only test offsets, so repeated runs measure the same opening view.
      for (final key in qaPreferences.getKeys().where(
        (key) => key.startsWith('seerah_reader_offset_'),
      )) {
        await qaPreferences.remove(key);
      }
      // Only changes the isolated QA app. Subsequent cold starts show the launcher.
      await Hive.box('settingsBox').put('onboarding_completed', true);
      await container
          .read(localeProvider.notifier)
          .setLocaleMode(AppLocaleMode.english);
      await container
          .read(readerSettingsProvider.notifier)
          .setTheme(ReaderTheme.paper);
      await binding.convertFlutterSurfaceToImage();
      Future<void> until(Finder finder) async {
        final deadline = DateTime.now().add(const Duration(seconds: 15));
        while (finder.evaluate().isEmpty && DateTime.now().isBefore(deadline)) {
          await tester.pump(const Duration(milliseconds: 1));
        }
        expect(finder, findsWidgets);
      }

      Future<void> capture(String name) async {
        await tester.pumpAndSettle(const Duration(milliseconds: 120));
        expect(tester.takeException(), isNull, reason: name);
        await binding.takeScreenshot(name);
      }

      void push(Widget screen) {
        navigator.push(
          PageRouteBuilder<void>(
            pageBuilder: (_, _, _) => screen,
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ),
        );
      }

      var clock = Stopwatch()..start();
      push(const BookHomeScreen());
      await until(find.byKey(const Key('seerah-primary-action')));
      metrics['firstHomeUs'] = clock.elapsedMicroseconds;
      await capture('home');
      final book = await container.read(bookProvider.future);
      final available = book.chapters.where((c) => c.hasContent).toList();
      metrics['availableChapters'] = available.length;
      metrics['topics'] = available.fold<int>(0, (n, c) => n + c.topics.length);
      final sections = [
        for (final c in available)
          for (final t in c.topics) (c, t),
      ];
      Future<int> open(ChapterModel chapter, TopicModel topic) async {
        clock = Stopwatch()..start();
        push(
          ChapterScreen(
            book: book,
            initialChapterId: chapter.id,
            initialTopicId: topic.id,
          ),
        );
        await until(find.byKey(const Key('seerah-reading-scroll')));
        return clock.elapsedMicroseconds;
      }

      metrics['firstTopicUs'] = await open(
        sections.first.$1,
        sections.first.$2,
      );
      await capture('first-topic');
      // Exercise Android's native selection/copy on actual bundled prose.
      final firstTopic = await container
          .read(seerahRepositoryProvider)
          .loadTopic(sections.first.$2);
      final firstParagraph = firstTopic.paragraphs.first;
      final selectable = find.byKey(
        ValueKey('seerah-paragraph-${firstParagraph.id}'),
      );
      await tester.ensureVisible(selectable);
      await Clipboard.setData(const ClipboardData(text: ''));
      // A source paragraph can be taller than the phone. Select its visible
      // first line rather than the widget center, which may be off-screen.
      await tester.longPressAt(
        tester.getTopLeft(selectable) + const Offset(44, 16),
      );
      await tester.pumpAndSettle();
      final copyButton = find.text(
        MaterialLocalizations.of(tester.element(selectable)).copyButtonLabel,
      );
      expect(copyButton, findsOneWidget);
      await tester.tap(copyButton);
      await tester.pumpAndSettle();
      String? copiedText;
      for (var attempt = 0; attempt < 20; attempt++) {
        copiedText = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
        if (copiedText != null && copiedText.isNotEmpty) break;
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      expect(copiedText, isNotNull);
      expect(copiedText!, isNotEmpty);
      expect(firstParagraph.text, contains(copiedText));
      metrics['nativeSelectionAndCopy'] = true;

      // Exercise annotations through the actual Android selection toolbar and
      // reader sheets. The package guard above also protects these writes.
      final annotationSubscription = container.listen(
        readerAnnotationsProvider,
        (_, _) {},
      );
      final annotationNotifier = container.read(
        readerAnnotationsProvider.notifier,
      );
      await annotationNotifier.ready;
      expect(annotationNotifier.state.loadError, isNull);
      final originalAnnotationIds = annotationNotifier.state.annotations
          .map((a) => a.id)
          .toSet();
      final language = normalizeAnnotationLanguage(book.language);
      final testNote =
          'QA native reader annotation ${DateTime.now().microsecondsSinceEpoch}.';
      final editedNote = '$testNote Edited through the reader.';

      Offset visibleRangePoint(TextRange range) {
        final render = tester.renderObject<RenderParagraph>(selectable);
        final visible = tester
            .getRect(find.byKey(const Key('seerah-reading-scroll')))
            .deflate(4);
        for (final box in render.getBoxesForSelection(
          TextSelection(baseOffset: range.start, extentOffset: range.end),
        )) {
          final global = box.toRect().shift(render.localToGlobal(Offset.zero));
          final clipped = global.intersect(visible);
          if (clipped.width > 2 && clipped.height > 2) return clipped.center;
        }
        throw TestFailure(
          'The exact annotation range is not visible in the reader',
        );
      }

      Future<void> expectThreeSelectionActions() async {
        await until(find.byKey(const Key('seerah-selection-highlight')));
        expect(find.byKey(const Key('seerah-selection-copy')), findsOneWidget);
        expect(find.byKey(const Key('seerah-selection-note')), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(SeerahAnnotationToolbar),
            matching: find.byWidgetPredicate((widget) => widget is TextButton),
          ),
          findsNWidgets(3),
          reason:
              'The passage toolbar offers only Highlighter, Copy and Add Note',
        );
      }

      Future<void> enterProfileNote(String text) async {
        final field = find.byKey(const Key('seerah-note-input'));
        await tester.pumpAndSettle();
        final editable = tester.state<EditableTextState>(
          find.descendant(of: field, matching: find.byType(EditableText)),
        );
        // Profile builds use the real IME client. tester.enterText sends the
        // debug-only client -1, which is ignored in profile mode. Exercise the
        // native EditableText user-edit path instead, including onChanged.
        editable.userUpdateTextEditingValue(
          TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length)),
          SelectionChangedCause.keyboard,
        );
        await tester.pumpAndSettle();
        expect(tester.widget<TextField>(field).controller!.text, text);
        await tester.ensureVisible(find.byKey(const Key('seerah-note-save')));
      }

      try {
        // Avoid touching a pre-existing QA annotation, including when a prior
        // interrupted QA run left one on the opening word. Choose an unmarked
        // visible source word using real paragraph geometry.
        final existingRanges = annotationNotifier.state
            .forParagraph(language, sections.first.$2.id, firstParagraph.id)
            .map((a) => a.resolveRange(firstParagraph.text))
            .whereType<TextRange>()
            .toList();
        Offset? wordPoint;
        for (final match in RegExp(
          r'[A-Za-z]{4,}',
        ).allMatches(firstParagraph.text)) {
          if (existingRanges.any(
            (range) => range.start < match.end && range.end > match.start,
          ))
            continue;
          try {
            wordPoint = visibleRangePoint(
              TextRange(start: match.start, end: match.end),
            );
            break;
          } on TestFailure {
            // Later matches may be within the visible portion of a tall block.
          }
        }
        expect(
          wordPoint,
          isNotNull,
          reason: 'A visible unmarked source word is required for isolated QA',
        );
        final nativeWordPoint = wordPoint!;
        await tester.longPressAt(nativeWordPoint);
        await tester.pumpAndSettle();
        await expectThreeSelectionActions();
        await capture('annotation-selection-actions');
        await Clipboard.setData(const ClipboardData(text: ''));
        await tester.tap(find.byKey(const Key('seerah-selection-copy')));
        await tester.pumpAndSettle();
        String? selectedQuote;
        for (var attempt = 0; attempt < 20; attempt++) {
          selectedQuote = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
          if (selectedQuote != null && selectedQuote.isNotEmpty) break;
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
        expect(selectedQuote, isNotNull);
        expect(selectedQuote, isNotEmpty);
        expect(firstParagraph.text, contains(selectedQuote!));

        await tester.longPressAt(nativeWordPoint);
        await tester.pumpAndSettle();
        await expectThreeSelectionActions();
        await tester.tap(find.byKey(const Key('seerah-selection-highlight')));
        await tester.pumpAndSettle();
        for (final color in AnnotationHighlightColor.values) {
          expect(
            find.byKey(ValueKey('seerah-highlight-${color.name}')),
            findsOneWidget,
          );
        }
        await capture('annotation-highlighter-colors');
        await tester.tap(find.byKey(const ValueKey('seerah-highlight-yellow')));
        await tester.pumpAndSettle();
        await annotationNotifier.ready;
        final created = annotationNotifier.state.annotations
            .where((a) => !originalAnnotationIds.contains(a.id))
            .toList();
        expect(created, hasLength(1));
        var annotation = created.single;
        final annotationId = annotation.id;
        expect(annotation.topicId, sections.first.$2.id);
        expect(annotation.paragraphId, firstParagraph.id);
        expect(annotation.language, language);
        expect(annotation.quote, selectedQuote);
        expect(
          firstParagraph.text.substring(annotation.start, annotation.end),
          selectedQuote,
        );
        expect(annotation.highlightColor, AnnotationHighlightColor.yellow);
        metrics['nativeHighlighterExactQuote'] = true;

        await tester.longPressAt(
          visibleRangePoint(annotation.resolveRange(firstParagraph.text)!),
        );
        await tester.pumpAndSettle();
        await expectThreeSelectionActions();
        await tester.tap(find.byKey(const Key('seerah-selection-note')));
        await until(find.byKey(const Key('seerah-note-input')));
        await tester.pumpAndSettle();
        await enterProfileNote(testNote);
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const Key('seerah-note-save')));
        await capture('annotation-note-editor');
        await tester.tap(find.byKey(const Key('seerah-note-save')));
        await tester.pumpAndSettle();
        await annotationNotifier.ready;
        annotation = annotationNotifier.state.annotations.singleWhere(
          (a) => a.id == annotationId,
        );
        expect(annotation.note, testNote);
        expect(annotation.highlightColor, AnnotationHighlightColor.yellow);
        metrics['nativeAddNoteSaved'] = true;
        await capture('annotation-highlight-and-note');

        // Reload actual platform preferences and instantiate a new repository;
        // no force-stop or test-process restart is needed to test serialization.
        await qaPreferences.reload();
        final reloaded = ReaderAnnotationsNotifier();
        try {
          await reloaded.ready;
          expect(reloaded.state.loadError, isNull);
          final restored = reloaded.state.annotations.singleWhere(
            (a) => a.id == annotationId,
          );
          expect(restored.quote, selectedQuote);
          expect(restored.note, testNote);
          expect(restored.highlightColor, AnnotationHighlightColor.yellow);
          metrics['annotationsPersistAfterStorageRecreation'] = true;
        } finally {
          reloaded.dispose();
        }

        await tester.tap(find.byKey(const Key('seerah-annotations')));
        await until(find.byKey(const Key('seerah-annotations-list')));
        final collectionEntry = find.byKey(
          ValueKey('seerah-annotation-$annotationId'),
        );
        final collectionScrollable = find
            .descendant(
              of: find.byKey(const Key('seerah-annotations-list')),
              matching: find.byType(Scrollable),
            )
            .first;
        await tester.scrollUntilVisible(
          collectionEntry,
          200,
          scrollable: collectionScrollable,
        );
        await capture('annotation-collection');
        await tester.tap(collectionEntry);
        await tester.pumpAndSettle();
        await until(selectable);
        final notePoint = visibleRangePoint(
          annotation.resolveRange(firstParagraph.text)!,
        );
        metrics['annotationCollectionJumpShowsExactRange'] = true;
        expect(
          tester.widget<RichText>(selectable).text.toPlainText(),
          firstParagraph.text,
        );
        await capture('annotation-jump');

        // Tap the actual underlined glyphs, not a test-only gesture hook.
        await tester.tapAt(notePoint);
        await until(find.byKey(const Key('seerah-note-body')));
        await tester.pumpAndSettle();
        expect(
          tester.widget<Text>(find.byKey(const Key('seerah-note-body'))).data,
          testNote,
        );
        metrics['nativeNoteLinkOpened'] = true;
        await tester.tap(find.byKey(const Key('seerah-note-edit')));
        await until(find.byKey(const Key('seerah-note-input')));
        await tester.pumpAndSettle();
        await enterProfileNote(editedNote);
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const Key('seerah-note-save')));
        await tester.tap(find.byKey(const Key('seerah-note-save')));
        await tester.pumpAndSettle();
        await annotationNotifier.ready;
        expect(
          tester.widget<Text>(find.byKey(const Key('seerah-note-body'))).data,
          editedNote,
        );
        expect(
          annotationNotifier.state.annotations
              .singleWhere((a) => a.id == annotationId)
              .note,
          editedNote,
        );
        metrics['nativeNoteEdited'] = true;
        await capture('annotation-note-edited');
        await tester.tap(find.byKey(const Key('seerah-note-delete')));
        await tester.pumpAndSettle();
        await annotationNotifier.ready;
        annotation = annotationNotifier.state.annotations.singleWhere(
          (a) => a.id == annotationId,
        );
        expect(annotation.hasNote, false);
        expect(annotation.highlightColor, AnnotationHighlightColor.yellow);
        metrics['nativeNoteDeletedRetainsHighlight'] = true;
        await capture('annotation-note-deleted-highlight-retained');
      } finally {
        // Remove only records created in this QA block; retain all prior QA data.
        final createdIds = annotationNotifier.state.annotations
            .where((a) => !originalAnnotationIds.contains(a.id))
            .map((a) => a.id)
            .toList();
        for (final id in createdIds) {
          expect(await annotationNotifier.remove(id), true);
        }
        annotationSubscription.close();
      }
      navigator.pop();
      await tester.pumpAndSettle();
      metrics['warmTopicUs'] = await open(sections.first.$1, sections.first.$2);
      navigator.pop();
      await tester.pumpAndSettle();
      final middle = sections[sections.length ~/ 2];
      await open(middle.$1, middle.$2);
      await capture('middle-topic');
      navigator.pop();
      await tester.pumpAndSettle();
      await open(sections.last.$1, sections.last.$2);
      await capture('final-topic');
      navigator.pop();
      await tester.pumpAndSettle();
      // First source chapter's second topic is long in both old and new catalogs.
      final long = available.first.topics.last;
      await open(available.first, long);
      // Native FrameTiming callbacks avoid an on-device VM-service loopback
      // dependency. Capture actual build/raster times at this display's budget.
      await Future<void>.delayed(const Duration(seconds: 1));
      final frames = <FrameTiming>[];
      void recordFrames(List<FrameTiming> batch) => frames.addAll(batch);
      binding.addTimingsCallback(recordFrames);
      try {
        for (var i = 0; i < 18; i++) {
          await tester.fling(
            find.byKey(const Key('seerah-reading-scroll')),
            const Offset(0, -500),
            1800,
            warnIfMissed: false,
          );
          await tester.pumpAndSettle();
        }
        await Future<void>.delayed(const Duration(seconds: 1));
      } finally {
        binding.removeTimingsCallback(recordFrames);
      }
      expect(frames, isNotEmpty);
      final refreshRate = View.of(
        app.navigatorKey.currentContext!,
      ).display.refreshRate;
      final frameBudget = 1000 / refreshRate;
      Map<String, Object> summarize(List<double> values) {
        values.sort();
        double percentile(double quantile) =>
            values[((values.length - 1) * quantile).round()];
        return {
          'averageMs': values.reduce((a, b) => a + b) / values.length,
          'p90Ms': percentile(.9),
          'p99Ms': percentile(.99),
          'worstMs': values.last,
          'overBudgetFrames': values.where((v) => v > frameBudget).length,
        };
      }

      binding.reportData = {
        ...?binding.reportData,
        'readerScroll': {
          'method': 'native Flutter FrameTiming callbacks',
          'refreshRateHz': refreshRate,
          'frameBudgetMs': frameBudget,
          'frameCount': frames.length,
          'build': summarize([
            for (final frame in frames)
              frame.buildDuration.inMicroseconds / 1000,
          ]),
          'raster': summarize([
            for (final frame in frames)
              frame.rasterDuration.inMicroseconds / 1000,
          ]),
        },
      };
      await capture('long-topic-scrolled');
      final longScrollable = find
          .descendant(
            of: find.byKey(const Key('seerah-reading-scroll')),
            matching: find.byType(Scrollable),
          )
          .first;
      final savedOffset = tester
          .state<ScrollableState>(longScrollable)
          .position
          .pixels;
      expect(savedOffset, greaterThan(0));
      navigator.pop();
      await tester.pumpAndSettle();
      await open(available.first, long);
      await tester.pumpAndSettle();
      final restoredOffset = tester
          .state<ScrollableState>(longScrollable)
          .position
          .pixels;
      metrics['longTopicSavedOffset'] = savedOffset;
      metrics['longTopicRestoredOffset'] = restoredOffset;
      expect(restoredOffset, closeTo(savedOffset, 2));
      navigator.pop();
      await tester.pumpAndSettle();
      final opens = <int>[];
      for (var i = 0; i < 10; i++) {
        final section = sections[(i * 7) % sections.length];
        opens.add(await open(section.$1, section.$2));
        navigator.pop();
        await tester.pumpAndSettle();
      }
      metrics['repeatedOpenUs'] = opens;
      final repository = container.read(seerahRepositoryProvider);
      clock = Stopwatch()..start();
      final hits = await repository.search('peninsula');
      metrics['firstSearchUs'] = clock.elapsedMicroseconds;
      expect(hits, contains(sections.first.$2.id));
      expect(hits.length, lessThanOrEqualTo(40));
      clock = Stopwatch()..start();
      await repository.search('peninsula');
      metrics['warmSearchUs'] = clock.elapsedMicroseconds;
      metrics['cachedTopics'] = repository.cachedTopicCount;
      binding.reportData = {...?binding.reportData, 'measurements': metrics};
      expect(repository.cachedTopicCount, lessThanOrEqualTo(3));
      await open(available.first, available.first.topics.first);
      final readingScroll = find.byKey(const Key('seerah-reading-scroll'));
      final scrollable = find
          .descendant(of: readingScroll, matching: find.byType(Scrollable))
          .first;
      await tester.scrollUntilVisible(
        find.byKey(const Key('seerah-study-aids')).hitTestable(),
        300,
        scrollable: scrollable,
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const Key('seerah-study-aids')).hitTestable(),
      );
      await tester.pumpAndSettle();
      final question = find.byKey(
        ValueKey('seerah-quiz-${sections.first.$2.id}'),
      );
      await tester.scrollUntilVisible(
        question.hitTestable(),
        300,
        scrollable: scrollable,
      );
      await capture('study-aids');
      metrics['studyAidsOpened'] = question.evaluate().isNotEmpty;
      navigator.pop();
      await tester.pumpAndSettle();
      await container
          .read(readerSettingsProvider.notifier)
          .setTheme(ReaderTheme.night);
      await open(available.first, available.first.topics.first);
      await tester.pumpAndSettle();
      final darkPosition = tester.state<ScrollableState>(scrollable).position;
      metrics['collapsedReopenOffset'] = darkPosition.pixels;
      metrics['collapsedReopenMaxExtent'] = darkPosition.maxScrollExtent;
      metrics['collapsedReopenViewport'] = darkPosition.viewportDimension;
      expect(darkPosition.outOfRange, false);
      await capture('dark-topic');
      navigator.pop();
      await tester.pumpAndSettle();
      await container
          .read(localeProvider.notifier)
          .setLocaleMode(AppLocaleMode.arabic);
      await tester.pumpAndSettle();
      await open(available.first, available.first.topics.first);
      await capture('arabic-ui-english-book');
      final source = find.byKey(const Key('seerah-source-content'));
      if (source.evaluate().isNotEmpty) {
        expect(
          Directionality.of(tester.element(source.first)),
          TextDirection.ltr,
        );
      }
      navigator.pop();
      await tester.pumpAndSettle();
      await container
          .read(localeProvider.notifier)
          .setLocaleMode(AppLocaleMode.english);
      await container
          .read(readerSettingsProvider.notifier)
          .setTheme(ReaderTheme.paper);
      binding.reportData = {...?binding.reportData, 'measurements': metrics};
      // ignore: avoid_print
      print('SEERAH_PROFILE: $metrics');
      navigator.pop();
      await tester.pumpAndSettle();
      metrics['repositoryDisposedAfterExit'] = !container.exists(
        seerahRepositoryProvider,
      );
      metrics['bookProviderDisposedAfterExit'] = !container.exists(
        bookProvider,
      );
      expect(metrics['repositoryDisposedAfterExit'], true);
      expect(metrics['bookProviderDisposedAfterExit'], true);
      metrics['annotationsDisposedAfterExit'] = !container.exists(
        readerAnnotationsProvider,
      );
      expect(metrics['annotationsDisposedAfterExit'], true);
      binding.reportData = {...?binding.reportData, 'measurements': metrics};
    },
    timeout: const Timeout(Duration(minutes: 8)),
  );
}
