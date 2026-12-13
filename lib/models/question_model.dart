/// Categories of relative clause exercises supported by the app.
enum ExerciseType {
  fillBlank,
  sentenceCombination,
  pronounOmission,
}

/// Represents a single relative-clause practice exercise.
class Question {
  const Question({
    required this.id,
    required this.type,
    required this.prompt,
    this.secondSentence,
    required this.options,
    required this.correctIndex,
    required this.fullCorrectSentence,
    required this.explanation,
  });

  final String id;
  final ExerciseType type;
  final String prompt;
  final String? secondSentence;
  final List<String> options;
  final int correctIndex;
  final String fullCorrectSentence;
  final String explanation;
}
