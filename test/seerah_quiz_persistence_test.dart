import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sukoon_launcher/features/islamic_library/models/book_models.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/reader_settings_provider.dart';
import 'package:sukoon_launcher/features/islamic_library/widgets/topic_content.dart';
import 'package:sukoon_launcher/l10n/app_localizations.dart';

const _questions = [
  QuizQuestion(
    id: 'q1',
    question: 'First fixture question?',
    options: ['First fact', 'Second fact', 'Third fact', 'Fourth fact'],
    answer: 'Second fact',
    explanation: 'Fixture evidence explanation.',
    sourceParagraphId: 'fixture-p-1',
  ),
  QuizQuestion(
    id: 'q2',
    question: 'Second fixture question?',
    options: ['Choice one', 'Choice two', 'Choice three', 'Choice four'],
    answer: 'Choice four',
  ),
];

Future<void> _show(
  WidgetTester tester, {
  String version = 'v1',
  List<QuizQuestion> questions = _questions,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(
        body: SingleChildScrollView(
          child: KindleQuizWidget(
            questions: questions,
            persistenceKey: 'fixture:$version',
            palette: kReaderPalettes[ReaderTheme.paper]!,
            fontSize: 16,
            lineHeight: 1.5,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _reopen(WidgetTester tester, {String version = 'v1'}) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  await _show(tester, version: version);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'quiz selections, feedback, position and completion survive reopening',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await _show(tester);
      expect(find.text('Fixture evidence explanation.'), findsNothing);
      await tester.tap(find.text('Second fact'));
      await tester.pumpAndSettle();
      expect(find.text('Fixture evidence explanation.'), findsOneWidget);
      expect(find.text('fixture-p-1'), findsOneWidget);
      await _reopen(tester);
      expect(find.text('Fixture evidence explanation.'), findsOneWidget);
      final next = find.byKey(const Key('seerah-next-question'));
      await tester.ensureVisible(next);
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(find.text('Second fixture question?'), findsOneWidget);
      await _reopen(tester);
      expect(find.text('Second fixture question?'), findsOneWidget);
      await tester.tap(find.text('Choice four'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(next);
      await tester.tap(next);
      await tester.pumpAndSettle();
      final prefs = await SharedPreferences.getInstance();
      final state =
          jsonDecode(prefs.getString('seerah_reader_quiz_fixture:v1')!) as Map;
      expect(state['finished'], isTrue);
      expect((state['answers'] as Map).keys.toSet(), {'q1', 'q2'});
      await _reopen(tester);
      expect(find.text('First fixture question?'), findsNothing);
      expect(find.text('Second fixture question?'), findsNothing);
      await _reopen(tester, version: 'v2');
      expect(find.text('First fixture question?'), findsOneWidget);
      expect(find.text('Fixture evidence explanation.'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('rebuilding equivalent question models preserves an answer', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _show(tester);
    await tester.tap(find.text('Second fact'));
    await tester.pumpAndSettle();
    await _show(
      tester,
      questions: [
        for (final question in _questions)
          QuizQuestion(
            id: question.id,
            question: question.question,
            options: [...question.options],
            answer: question.answer,
            explanation: question.explanation,
            sourceParagraphId: question.sourceParagraphId,
          ),
      ],
    );
    expect(find.text('Fixture evidence explanation.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('changing content versions restores their own quiz state', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _show(tester);
    await tester.tap(find.text('Second fact'));
    await tester.pumpAndSettle();
    await _show(tester, version: 'v2');
    expect(find.text('Fixture evidence explanation.'), findsNothing);
    await _show(tester, version: 'v1');
    expect(find.text('Fixture evidence explanation.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'empty questions and corrupt optional saved state stay readable',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'seerah_reader_quiz_fixture:v1': jsonEncode({
          'answers': {},
          'index': 0,
        }),
        'seerah_reader_quiz_fixture:v2': 42,
      });
      await _show(tester, questions: []);
      expect(find.byType(KindleQuizWidget), findsOneWidget);
      expect(tester.takeException(), isNull);
      await _show(tester, version: 'v2');
      expect(find.text('First fixture question?'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
