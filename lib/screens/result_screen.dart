import 'package:flutter/material.dart';

import '../models/question_model.dart';
import '../theme/app_colors.dart';
import 'quiz_screen.dart';

/// Final summary screen showing score, percentage, color-coded topic breakdown,
/// and a prominent Restart Practice button.
class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.questions,
    required this.results,
  });

  final int score;
  final int totalQuestions;
  final List<Question> questions;
  final List<bool> results;

  int get _percentage =>
      totalQuestions == 0 ? 0 : ((score / totalQuestions) * 100).round();

  String get _encouragementMessage {
    if (_percentage >= 85) {
      return 'Outstanding work! You have a strong command of English relative clauses.';
    } else if (_percentage >= 60) {
      return 'Great effort! Review the grammar tips on tricky items and try once more for 100%.';
    } else {
      return 'Good start! Practicing sentence combination and pronoun omission again will boost your confidence.';
    }
  }

  /// Calculates (correct, total) counts for a given exercise category.
  (int, int) _statsForType(ExerciseType targetType) {
    int correct = 0;
    int total = 0;

    for (int i = 0; i < questions.length; i++) {
      if (questions[i].type == targetType) {
        total++;
        if (i < results.length && results[i]) {
          correct++;
        }
      }
    }
    return (correct, total);
  }

  @override
  Widget build(BuildContext context) {
    final (int fillCorrect, int fillTotal) =
        _statsForType(ExerciseType.fillBlank);
    final (int comboCorrect, int comboTotal) =
        _statsForType(ExerciseType.sentenceCombination);
    final (int omitCorrect, int omitTotal) =
        _statsForType(ExerciseType.pronounOmission);

    final List<ConnectorVisual> practicedConnectors = [
      AppColors.connectorStyles['who']!,
      AppColors.connectorStyles['which']!,
      AppColors.connectorStyles['that']!,
      AppColors.connectorStyles['whose']!,
      AppColors.connectorStyles['where']!,
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Column(
          children: [
            // Top gradient header with trophy icon
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x263D96D6),
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: SafeArea(
                bottom: false,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                      child: Column(
                        children: [
                          Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.24),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.45),
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.emoji_events_rounded,
                              color: Colors.white,
                              size: 42,
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Practice Complete!',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.20),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '$score / $totalQuestions Correct ($_percentage%)',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Main scrollable results content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Encouraging feedback card
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.cardSurface,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: AppColors.vistaBlue.withValues(alpha: 0.55),
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0D0F172A),
                                blurRadius: 18,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Your Summary',
                                style: AppColors.headingMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _encouragementMessage,
                                style: AppColors.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Topics practiced breakdown card
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.cardSurface,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color:
                                  AppColors.havelockBlue.withValues(alpha: 0.25),
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0D0F172A),
                                blurRadius: 18,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Topics Practiced',
                                style: AppColors.headingMedium,
                              ),
                              const SizedBox(height: 14),
                              _BreakdownRow(
                                icon: Icons.edit_note_rounded,
                                label: 'Relative Pronoun Selection',
                                scoreText: '$fillCorrect / $fillTotal',
                                accentColor: AppColors.havelockBlue,
                                tintColor: const Color(0xFFEAF4FC),
                              ),
                              const SizedBox(height: 10),
                              _BreakdownRow(
                                icon: Icons.link_rounded,
                                label: 'Sentence Combination',
                                scoreText: '$comboCorrect / $comboTotal',
                                accentColor: AppColors.danube,
                                tintColor: const Color(0xFFEEF3FB),
                              ),
                              const SizedBox(height: 10),
                              _BreakdownRow(
                                icon: Icons.visibility_off_rounded,
                                label: 'Pronoun Omission',
                                scoreText: '$omitCorrect / $omitTotal',
                                accentColor: AppColors.softViolet,
                                tintColor: const Color(0xFFF2EFFE),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Relative Pronouns Covered:',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final ConnectorVisual visual
                                      in practicedConnectors)
                                    _PronounChip(visual: visual),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Prominent Restart Practice gradient button
                        Container(
                          decoration: BoxDecoration(
                            gradient: AppColors.buttonGradient,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.havelockBlue
                                    .withValues(alpha: 0.32),
                                blurRadius: 14,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const QuizScreen(),
                                  ),
                                );
                              },
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 24,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.refresh_rounded,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Restart Practice',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Secondary Back to Home button
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side:
                                const BorderSide(color: AppColors.borderLight),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            backgroundColor: AppColors.cardSurface,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text(
                            'Back to Home',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.icon,
    required this.label,
    required this.scoreText,
    required this.accentColor,
    required this.tintColor,
  });

  final IconData icon;
  final String label;
  final String scoreText;
  final Color accentColor;
  final Color tintColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: tintColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.30)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: accentColor,
            child: Icon(icon, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: accentColor.withValues(alpha: 0.45)),
            ),
            child: Text(
              scoreText,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: accentColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PronounChip extends StatelessWidget {
  const _PronounChip({required this.visual});

  final ConnectorVisual visual;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: visual.tintColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: visual.accentColor.withValues(alpha: 0.50),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(visual.icon, size: 15, color: visual.accentColor),
          const SizedBox(width: 5),
          Text(
            visual.label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: visual.accentColor,
            ),
          ),
        ],
      ),
    );
  }
}
