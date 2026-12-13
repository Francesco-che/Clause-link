import 'package:flutter_test/flutter_test.dart';

import 'package:clausecraft_app/data/questions_data.dart';
import 'package:clausecraft_app/main.dart';
import 'package:clausecraft_app/models/question_model.dart';

void main() {
  test('Question bank satisfies all pedagogical requirements', () {
    expect(relativeClauseQuestions.length, greaterThanOrEqualTo(12));

    final int combinationCount = relativeClauseQuestions
        .where((q) => q.type == ExerciseType.sentenceCombination)
        .length;
    final int omissionCount = relativeClauseQuestions
        .where((q) => q.type == ExerciseType.pronounOmission)
        .length;

    expect(combinationCount, greaterThanOrEqualTo(5));
    expect(omissionCount, greaterThanOrEqualTo(2));

    for (final Question q in relativeClauseQuestions) {
      expect(q.options.length, inInclusiveRange(3, 4));
      expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
      expect(q.fullCorrectSentence.trim(), isNotEmpty);
      expect(q.explanation.trim(), isNotEmpty);
    }
  });

  testWidgets('Home screen navigates to quiz and shows immediate feedback', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RelativeClauseConnectorApp());

    // Welcome screen displays app title and Start Practice CTA
    expect(find.text('Relative Clause Connector'), findsOneWidget);
    final Finder startButton = find.text('Start Practice');
    expect(startButton, findsOneWidget);
    await tester.ensureVisible(startButton);
    await tester.pumpAndSettle();

    await tester.tap(startButton);
    await tester.pumpAndSettle();

    // Quiz screen starts at Question 1 with Score: 0
    expect(
      find.text('Question 1 of ${relativeClauseQuestions.length}'),
      findsOneWidget,
    );
    expect(find.text('Score: 0'), findsOneWidget);

    // Selecting the correct option increments score and displays full sentence
    final Question firstQuestion = relativeClauseQuestions.first;
    final Finder correctOption =
        find.text(firstQuestion.options[firstQuestion.correctIndex]);
    await tester.ensureVisible(correctOption);
    await tester.pumpAndSettle();
    await tester.tap(correctOption);
    await tester.pumpAndSettle();

    expect(find.text('Score: 1'), findsOneWidget);
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text(firstQuestion.fullCorrectSentence), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);
  });
}
