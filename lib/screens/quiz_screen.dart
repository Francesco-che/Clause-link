import 'package:flutter/material.dart';

import '../data/questions_data.dart';
import '../models/question_model.dart';
import '../theme/app_colors.dart';
import 'result_screen.dart';

/// Main interactive practice screen with live score, progress bar,
/// immediate full-sentence feedback, and restart support.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<Question> _questions = relativeClauseQuestions;

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;

  // Tracks per-question correctness so the result screen can summarize topics.
  final List<bool> _results = [];

  Question get _currentQuestion => _questions[_currentIndex];
  bool get _hasAnswered => _selectedOptionIndex != null;
  bool get _isLastQuestion => _currentIndex == _questions.length - 1;

  /// Locks options, updates the live score, and reveals full-sentence feedback.
  void _selectOption(int index) {
    if (_hasAnswered) {
      return;
    }

    final bool isCorrect = index == _currentQuestion.correctIndex;
    setState(() {
      _selectedOptionIndex = index;
      if (isCorrect) {
        _score++;
      }
      _results.add(isCorrect);
    });
  }

  /// Advances to the next exercise or opens the final summary screen.
  void _goToNext() {
    if (!_hasAnswered) {
      return;
    }

    if (_isLastQuestion) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(
            score: _score,
            totalQuestions: _questions.length,
            questions: _questions,
            results: List<bool>.from(_results),
          ),
        ),
      );
      return;
    }

    setState(() {
      _currentIndex++;
      _selectedOptionIndex = null;
    });
  }

  /// Resets the quiz back to Question 1, asking confirmation if progress exists.
  Future<void> _handleRestart() async {
    if (_currentIndex == 0 && !_hasAnswered) {
      return;
    }

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text('Restart Practice?'),
          content: const Text(
            'Your current score and progress will be reset to Question 1.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.havelockBlue,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Restart'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        _currentIndex = 0;
        _score = 0;
        _selectedOptionIndex = null;
        _results.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top gradient AppBar with Restart button
          _buildTopBar(context),

          // Main scrollable quiz body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Progress counter, animated progress bar, and live score pill
                      _buildProgressAndScoreSection(),
                      const SizedBox(height: 16),

                      // Exercise type badge + Question prompt card
                      _buildQuestionCard(),
                      const SizedBox(height: 16),

                      // Multiple-choice answer cards
                      ..._buildOptionCards(),

                      // Immediate full-sentence feedback & grammar tip
                      if (_hasAnswered) ...[
                        const SizedBox(height: 16),
                        _buildFeedbackCard(),
                        const SizedBox(height: 20),
                        _buildNextButton(),
                      ],
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    tooltip: 'Back to Home',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 4),
                  const Expanded(
                    child: Text(
                      'Relative Clause Connector',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _handleRestart,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.white.withValues(alpha: 0.18),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text(
                      'Restart',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressAndScoreSection() {
    final int answeredOffset = _hasAnswered ? 1 : 0;
    final double targetProgress =
        (_currentIndex + answeredOffset) / _questions.length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.vistaBlue.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.vistaBlue),
                ),
                child: Text(
                  'Score: $_score',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: targetProgress),
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  backgroundColor: AppColors.borderLight,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.puertoRico,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F172A),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildExerciseTypeBadge(_currentQuestion.type),
          const SizedBox(height: 14),
          if (_currentQuestion.type == ExerciseType.sentenceCombination &&
              _currentQuestion.secondSentence != null) ...[
            const Text(
              'Combine these two sentences into one clear sentence:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            _SentenceBox(
              label: 'Sentence A',
              sentence: _currentQuestion.prompt,
              accentColor: AppColors.havelockBlue,
            ),
            const SizedBox(height: 10),
            _SentenceBox(
              label: 'Sentence B',
              sentence: _currentQuestion.secondSentence!,
              accentColor: AppColors.danube,
            ),
          ] else ...[
            Text(
              _currentQuestion.type == ExerciseType.pronounOmission
                  ? 'Choose the best option (check if the pronoun can be omitted):'
                  : 'Select the correct relative pronoun:',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _currentQuestion.prompt,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                height: 1.45,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExerciseTypeBadge(ExerciseType type) {
    late final String label;
    late final IconData icon;
    late final Color backgroundColor;
    late final Color borderColor;

    switch (type) {
      case ExerciseType.fillBlank:
        label = 'Relative Pronoun';
        icon = Icons.edit_note_rounded;
        backgroundColor = AppColors.havelockBlue.withValues(alpha: 0.12);
        borderColor = AppColors.havelockBlue.withValues(alpha: 0.4);
      case ExerciseType.sentenceCombination:
        label = 'Sentence Combination';
        icon = Icons.link_rounded;
        backgroundColor = AppColors.danube.withValues(alpha: 0.15);
        borderColor = AppColors.danube.withValues(alpha: 0.5);
      case ExerciseType.pronounOmission:
        label = 'Pronoun Omission';
        icon = Icons.lightbulb_outline_rounded;
        backgroundColor = AppColors.brandy.withValues(alpha: 0.35);
        borderColor = AppColors.brandy;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: AppColors.textPrimary),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildOptionCards() {
    const List<String> optionLetters = ['A', 'B', 'C', 'D'];
    final List<Widget> widgets = [];

    for (int i = 0; i < _currentQuestion.options.length; i++) {
      final bool isSelected = _selectedOptionIndex == i;
      final bool isCorrectOption = i == _currentQuestion.correctIndex;

      Color cardColor = AppColors.cardSurface;
      Color borderColor = AppColors.borderLight;
      Color badgeColor = AppColors.background;
      Color badgeTextColor = AppColors.textPrimary;
      Widget? trailingIcon;

      if (_hasAnswered) {
        if (isCorrectOption) {
          cardColor = AppColors.successSurface;
          borderColor = AppColors.vistaBlue;
          badgeColor = AppColors.vistaBlue;
          trailingIcon = const Icon(
            Icons.check_circle_rounded,
            color: AppColors.successText,
          );
        } else if (isSelected) {
          cardColor = AppColors.errorSurface;
          borderColor = AppColors.errorBorder;
          badgeColor = AppColors.errorCoral;
          badgeTextColor = Colors.white;
          trailingIcon = const Icon(
            Icons.cancel_rounded,
            color: AppColors.errorCoral,
          );
        }
      }

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Material(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: _hasAnswered ? null : () => _selectOption(i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: borderColor,
                    width: (isSelected || (_hasAnswered && isCorrectOption))
                        ? 2
                        : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        optionLetters[i],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: badgeTextColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        _currentQuestion.options[i],
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          height: 1.35,
                        ),
                      ),
                    ),
                    if (trailingIcon != null) ...[
                      const SizedBox(width: 10),
                      trailingIcon,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return widgets;
  }

  Widget _buildFeedbackCard() {
    final bool isCorrect =
        _selectedOptionIndex == _currentQuestion.correctIndex;

    final Color bgColor =
        isCorrect ? AppColors.successSurface : AppColors.errorSurface;
    final Color borderColor =
        isCorrect ? AppColors.vistaBlue : AppColors.errorBorder;
    final Color headerColor =
        isCorrect ? AppColors.successText : AppColors.errorCoral;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: headerColor,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                isCorrect ? 'Correct!' : 'Not quite right',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: headerColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Complete Correct Sentence:',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          // Always show the full grammatically correct sentence in bold
          Text(
            _currentQuestion.fullCorrectSentence,
            style: const TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.lightbulb_outline_rounded,
                  size: 19,
                  color: AppColors.havelockBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _currentQuestion.explanation,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textPrimary,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final String buttonLabel =
        _isLastQuestion ? 'See Results' : 'Next Question';

    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.buttonGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.havelockBlue.withValues(alpha: 0.28),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _goToNext,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  buttonLabel,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _isLastQuestion
                      ? Icons.emoji_events_rounded
                      : Icons.arrow_forward_rounded,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SentenceBox extends StatelessWidget {
  const _SentenceBox({
    required this.label,
    required this.sentence,
    required this.accentColor,
  });

  final String label;
  final String sentence;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(color: accentColor, width: 4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: accentColor,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            sentence,
            style: const TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
