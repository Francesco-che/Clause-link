import '../models/question_model.dart';

/// Hardcoded offline bank of 14 relative-clause exercises.
/// Covers: who, which, that, whose, where;
/// >= 5 sentence combination tasks; >= 2 pronoun omission tasks.
const List<Question> relativeClauseQuestions = [
  Question(
    id: 'q1',
    type: ExerciseType.fillBlank,
    prompt: 'The software engineer ___ designed this interface won an award.',
    options: ['who', 'which', 'where', 'whose'],
    correctIndex: 0,
    fullCorrectSentence:
        'The software engineer who designed this interface won an award.',
    explanation:
        'Use "who" to refer to a person ("the software engineer") acting as the subject of the relative clause.',
  ),
  Question(
    id: 'q2',
    type: ExerciseType.sentenceCombination,
    prompt: 'I met a woman.',
    secondSentence: 'Her brother is a commercial pilot.',
    options: [
      'I met a woman who her brother is a commercial pilot.',
      'I met a woman whose brother is a commercial pilot.',
      'I met a woman which brother is a commercial pilot.',
      'I met a woman where brother is a commercial pilot.',
    ],
    correctIndex: 1,
    fullCorrectSentence: 'I met a woman whose brother is a commercial pilot.',
    explanation:
        'Use "whose" to show possession or a family relationship, replacing possessive words like "her".',
  ),
  Question(
    id: 'q3',
    type: ExerciseType.pronounOmission,
    prompt: 'The book ___ I bought yesterday is amazing.',
    options: [
      'Ø (no pronoun needed) / that',
      'who',
      'whose',
      'where',
    ],
    correctIndex: 0,
    fullCorrectSentence: 'The book I bought yesterday is amazing.',
    explanation:
        'Pronoun Omission: "The book" is the object of the verb "bought" (subject: "I"), so you can omit the relative pronoun or use "that" / "which".',
  ),
  Question(
    id: 'q4',
    type: ExerciseType.fillBlank,
    prompt: 'She adopted a rescue dog ___ loves running along the beach.',
    options: ['who', 'which', 'where', 'whose'],
    correctIndex: 1,
    fullCorrectSentence:
        'She adopted a rescue dog which loves running along the beach.',
    explanation:
        'Use "which" (or "that") to refer to animals or things as the subject of the clause.',
  ),
  Question(
    id: 'q5',
    type: ExerciseType.sentenceCombination,
    prompt: 'The teacher helped us with the project.',
    secondSentence: 'She speaks four languages fluently.',
    options: [
      'The teacher who speaks four languages fluently helped us with the project.',
      'The teacher which speaks four languages fluently helped us with the project.',
      'The teacher whose speaks four languages fluently helped us with the project.',
      'The teacher where speaks four languages fluently helped us with the project.',
    ],
    correctIndex: 0,
    fullCorrectSentence:
        'The teacher who speaks four languages fluently helped us with the project.',
    explanation:
        'Place the "who" clause directly after "The teacher" to combine both ideas about the person.',
  ),
  Question(
    id: 'q6',
    type: ExerciseType.fillBlank,
    prompt: 'This is the quiet café ___ I usually study for my exams.',
    options: ['which', 'that', 'whose', 'where'],
    correctIndex: 3,
    fullCorrectSentence:
        'This is the quiet café where I usually study for my exams.',
    explanation:
        'Use "where" to refer to a place ("the quiet café") where an action happens.',
  ),
  Question(
    id: 'q7',
    type: ExerciseType.sentenceCombination,
    prompt: 'We visited the museum.',
    secondSentence: "Our city's oldest map is kept there.",
    options: [
      "We visited the museum who our city's oldest map is kept.",
      "We visited the museum whose our city's oldest map is kept.",
      "We visited the museum where our city's oldest map is kept.",
      "We visited the museum which our city's oldest map is kept there.",
    ],
    correctIndex: 2,
    fullCorrectSentence:
        "We visited the museum where our city's oldest map is kept.",
    explanation:
        'Use "where" to link a location ("the museum") and remove the extra adverb "there".',
  ),
  Question(
    id: 'q8',
    type: ExerciseType.pronounOmission,
    prompt: 'The colleague ___ you emailed this morning has already replied.',
    options: [
      'which',
      'whose',
      "both 'who' and omitting the pronoun (Ø) are correct",
      'where',
    ],
    correctIndex: 2,
    fullCorrectSentence:
        'The colleague you emailed this morning has already replied.',
    explanation:
        'Pronoun Omission: Because "the colleague" is the object of "emailed" (subject: "you"), omitting "who" or "that" is completely natural.',
  ),
  Question(
    id: 'q9',
    type: ExerciseType.fillBlank,
    prompt: 'Everything ___ you need for the presentation is inside this folder.',
    options: ['who', 'that', 'where', 'whose'],
    correctIndex: 1,
    fullCorrectSentence:
        'Everything that you need for the presentation is inside this folder.',
    explanation:
        'Use "that" after indefinite pronouns like "everything", "something", or "nothing".',
  ),
  Question(
    id: 'q10',
    type: ExerciseType.sentenceCombination,
    prompt: 'Daniel bought a new laptop.',
    secondSentence: 'It has a battery life of sixteen hours.',
    options: [
      'Daniel bought a new laptop who has a battery life of sixteen hours.',
      'Daniel bought a new laptop whose has a battery life of sixteen hours.',
      'Daniel bought a new laptop where has a battery life of sixteen hours.',
      'Daniel bought a new laptop which has a battery life of sixteen hours.',
    ],
    correctIndex: 3,
    fullCorrectSentence:
        'Daniel bought a new laptop which has a battery life of sixteen hours.',
    explanation:
        'Use "which" to replace the subject pronoun "It" when referring to an object like a laptop.',
  ),
  Question(
    id: 'q11',
    type: ExerciseType.fillBlank,
    prompt: 'We interviewed an artist ___ paintings are displayed in Madrid.',
    options: ['who', 'which', 'whose', 'where'],
    correctIndex: 2,
    fullCorrectSentence:
        'We interviewed an artist whose paintings are displayed in Madrid.',
    explanation:
        'Use "whose" before a noun ("paintings") to indicate ownership by the artist.',
  ),
  Question(
    id: 'q12',
    type: ExerciseType.sentenceCombination,
    prompt: 'Here is the documentary.',
    secondSentence: "Our professor recommended it during Monday's lecture.",
    options: [
      "Here is the documentary where our professor recommended during Monday's lecture.",
      "Here is the documentary that our professor recommended during Monday's lecture.",
      "Here is the documentary whose our professor recommended during Monday's lecture.",
      "Here is the documentary that our professor recommended it during Monday's lecture.",
    ],
    correctIndex: 1,
    fullCorrectSentence:
        "Here is the documentary that our professor recommended during Monday's lecture.",
    explanation:
        'Use "that" to connect the clause to "the documentary" and drop the redundant object pronoun "it".',
  ),
  Question(
    id: 'q13',
    type: ExerciseType.pronounOmission,
    prompt: 'The movie ___ we watched last night had an unforgettable ending.',
    options: [
      'who',
      "both 'which' and omitting the pronoun (Ø) are correct",
      'where',
      'whose',
    ],
    correctIndex: 1,
    fullCorrectSentence:
        'The movie we watched last night had an unforgettable ending.',
    explanation:
        'Pronoun Omission: Since "we" is the subject of "watched" and "the movie" is the object, both "which" and omitting the pronoun are correct.',
  ),
  Question(
    id: 'q14',
    type: ExerciseType.fillBlank,
    prompt: 'The startup ___ app became a global hit began in a small garage.',
    options: ['which', 'who', 'where', 'whose'],
    correctIndex: 3,
    fullCorrectSentence:
        'The startup whose app became a global hit began in a small garage.',
    explanation:
        'Use "whose" to connect a noun ("the startup") to something that belongs to it ("app").',
  ),
];
