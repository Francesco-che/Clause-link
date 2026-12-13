import 'package:flutter/material.dart';

import '../data/questions_data.dart';
import '../models/question_model.dart';
import '../theme/app_colors.dart';
import 'result_screen.dart';

/// Main interactive practice screen with live score, progress bar,
/// visual question elements, color-coded connector answers, and instant feedback.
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Column(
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

                        // Visual question card with type badge & blank/combination graphics
                        _buildQuestionCard(),
                        const SizedBox(height: 16),

                        // Color-coded multiple-choice option cards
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
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: Color(0x223D96D6),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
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
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                    ),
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
                      backgroundColor: Colors.white.withValues(alpha: 0.20),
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
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x080F172A),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.havelockBlue.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.quiz_rounded,
                      size: 16,
                      color: AppColors.havelockBlue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.vistaBlue.withValues(alpha: 0.45),
                      AppColors.puertoRico.withValues(alpha: 0.28),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.vistaBlue),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.stars_rounded,
                      size: 17,
                      color: AppColors.successText,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Score: $_score',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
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
                  minHeight: 9,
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

  Color _accentForExerciseType(ExerciseType type) {
    switch (type) {
      case ExerciseType.fillBlank:
        return AppColors.havelockBlue;
      case ExerciseType.sentenceCombination:
        return AppColors.danube;
      case ExerciseType.pronounOmission:
        return AppColors.softViolet;
    }
  }

  Widget _buildQuestionCard() {
    final Color typeAccent = _accentForExerciseType(_currentQuestion.type);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: typeAccent.withValues(alpha: 0.30)),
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
          // Colorful top accent bar
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: typeAccent,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildExerciseTypeBadge(_currentQuestion.type),
                const SizedBox(height: 16),
                if (_currentQuestion.type == ExerciseType.sentenceCombination &&
                    _currentQuestion.secondSentence != null)
                  _buildCombinationPrompt()
                else
                  _buildBlankPrompt(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Renders Sentence A + visual connector bridge + Sentence B.
  Widget _buildCombinationPrompt() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          tintColor: const Color(0xFFEAF4FC),
          icon: Icons.looks_one_rounded,
        ),
        // Visual bridge linking Sentence A and Sentence B
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              const Expanded(child: Divider(color: AppColors.borderLight)),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.danube.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.danube.withValues(alpha: 0.45),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.link_rounded,
                      size: 16,
                      color: AppColors.danube,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Connect Ideas',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.danube,
                      ),
                    ),
                  ],
                ),
              ),
              const Expanded(child: Divider(color: AppColors.borderLight)),
            ],
          ),
        ),
        _SentenceBox(
          label: 'Sentence B',
          sentence: _currentQuestion.secondSentence!,
          accentColor: AppColors.puertoRico,
          tintColor: const Color(0xFFE8FAF7),
          icon: Icons.looks_two_rounded,
        ),
      ],
    );
  }

  /// Renders a fill-in-the-blank or pronoun-omission prompt with a visual slot pill.
  Widget _buildBlankPrompt() {
    final String prompt = _currentQuestion.prompt;
    final List<String> parts = prompt.split('___');
    final String instruction =
        _currentQuestion.type == ExerciseType.pronounOmission
            ? 'Choose the best option (check if the pronoun can be omitted):'
            : 'Select the correct relative pronoun:';

    final String correctOption =
        _currentQuestion.options[_currentQuestion.correctIndex];
    final ConnectorVisual correctVisual =
        AppColors.connectorForOption(correctOption);

    final String slotText = _hasAnswered
        ? (correctVisual.key == 'omission' ? 'Ø (omitted)' : correctVisual.label)
        : '  ?  ';
    final Color slotColor =
        _hasAnswered ? correctVisual.accentColor : AppColors.havelockBlue;
    final Color slotBg =
        _hasAnswered ? correctVisual.tintColor : const Color(0xFFEAF4FC);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          instruction,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: parts.length == 2
              ? Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.55,
                    ),
                    children: [
                      TextSpan(text: parts[0]),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: slotBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: slotColor, width: 2),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_hasAnswered) ...[
                                Icon(
                                  correctVisual.icon,
                                  size: 16,
                                  color: slotColor,
                                ),
                                const SizedBox(width: 5),
                              ],
                              Text(
                                slotText,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: slotColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      TextSpan(text: parts[1]),
                    ],
                  ),
                )
              : Text(
                  prompt,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.45,
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildExerciseTypeBadge(ExerciseType type) {
    late final String label;
    late final IconData icon;
    late final Color accentColor;
    late final Color backgroundColor;

    switch (type) {
      case ExerciseType.fillBlank:
        label = 'Relative Pronoun';
        icon = Icons.edit_note_rounded;
        accentColor = AppColors.havelockBlue;
        backgroundColor = const Color(0xFFEAF4FC);
      case ExerciseType.sentenceCombination:
        label = 'Sentence Combination';
        icon = Icons.link_rounded;
        accentColor = AppColors.danube;
        backgroundColor = const Color(0xFFEEF3FB);
      case ExerciseType.pronounOmission:
        label = 'Pronoun Omission';
        icon = Icons.visibility_off_rounded;
        accentColor = AppColors.softViolet;
        backgroundColor = const Color(0xFFF2EFFE);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: accentColor),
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

  /// Builds color-coded option cards so each connector (who, which, that, whose, where, Ø)
  /// stands out visually.
  List<Widget> _buildOptionCards() {
    const List<String> optionLetters = ['A', 'B', 'C', 'D'];
    final List<Widget> widgets = [];

    for (int i = 0; i < _currentQuestion.options.length; i++) {
      final String optionText = _currentQuestion.options[i];
      final ConnectorVisual connectorVisual =
          AppColors.connectorForOption(optionText);
      final bool isSelected = _selectedOptionIndex == i;
      final bool isCorrectOption = i == _currentQuestion.correctIndex;

      Color cardColor = AppColors.cardSurface;
      Color borderColor = connectorVisual.accentColor.withValues(alpha: 0.40);
      Color stripeColor = connectorVisual.accentColor;
      Color badgeColor = connectorVisual.tintColor;
      Color badgeTextColor = connectorVisual.accentColor;
      Widget? trailingIcon;

      if (_hasAnswered) {
        if (isCorrectOption) {
          cardColor = AppColors.successSurface;
          borderColor = AppColors.vistaBlue;
          stripeColor = AppColors.mintEmerald;
          badgeColor = AppColors.vistaBlue;
          badgeTextColor = AppColors.successText;
          trailingIcon = const Icon(
            Icons.check_circle_rounded,
            color: AppColors.successText,
          );
        } else if (isSelected) {
          cardColor = AppColors.errorSurface;
          borderColor = AppColors.errorBorder;
          stripeColor = AppColors.errorCoral;
          badgeColor = AppColors.errorCoral;
          badgeTextColor = Colors.white;
          trailingIcon = const Icon(
            Icons.cancel_rounded,
            color: AppColors.errorCoral,
          );
        } else {
          cardColor = AppColors.cardSurface.withValues(alpha: 0.72);
          borderColor = AppColors.borderLight;
          stripeColor = AppColors.borderLight;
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
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: borderColor,
                    width: (isSelected || (_hasAnswered && isCorrectOption))
                        ? 2
                        : 1.4,
                  ),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Left connector color bar
                      Container(
                        width: 7,
                        decoration: BoxDecoration(
                          color: stripeColor,
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(14),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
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
                                    fontWeight: FontWeight.w800,
                                    color: badgeTextColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _currentQuestion.type ==
                                        ExerciseType.sentenceCombination
                                    ? _buildHighlightedSentenceOption(
                                        optionText,
                                        connectorVisual,
                                      )
                                    : Text(
                                        optionText,
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                          height: 1.35,
                                        ),
                                      ),
                              ),
                              const SizedBox(width: 8),
                              // Connector icon + label/category chip
                              _ConnectorOptionChip(
                                visual: connectorVisual,
                                showCategoryOnly: _currentQuestion.type !=
                                    ExerciseType.sentenceCombination,
                              ),
                              if (trailingIcon != null) ...[
                                const SizedBox(width: 8),
                                trailingIcon,
                              ],
                            ],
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
      );
    }

    return widgets;
  }

  /// Highlights the relative connector word inside sentence-combination options.
  Widget _buildHighlightedSentenceOption(
    String sentence,
    ConnectorVisual visual,
  ) {
    final RegExp pattern = RegExp(
      r'\b(whose|who|which|where|that)\b',
      caseSensitive: false,
    );
    final RegExpMatch? match = pattern.firstMatch(sentence);
    if (match == null) {
      return Text(
        sentence,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.35,
        ),
      );
    }

    return Text.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.35,
        ),
        children: [
          TextSpan(text: sentence.substring(0, match.start)),
          TextSpan(
            text: sentence.substring(match.start, match.end),
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: visual.accentColor,
              backgroundColor: visual.tintColor,
            ),
          ),
          TextSpan(text: sentence.substring(match.end)),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard() {
    final bool isCorrect =
        _selectedOptionIndex == _currentQuestion.correctIndex;
    final String correctOption =
        _currentQuestion.options[_currentQuestion.correctIndex];
    final ConnectorVisual visual =
        AppColors.connectorForOption(correctOption);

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
              Expanded(
                child: Text(
                  isCorrect ? 'Correct!' : 'Not quite right',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: headerColor,
                  ),
                ),
              ),
              _ConnectorOptionChip(visual: visual, showCategoryOnly: false),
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
              color: Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  size: 19,
                  color: visual.accentColor,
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
            color: AppColors.havelockBlue.withValues(alpha: 0.30),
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

class _ConnectorOptionChip extends StatelessWidget {
  const _ConnectorOptionChip({
    required this.visual,
    required this.showCategoryOnly,
  });

  final ConnectorVisual visual;
  final bool showCategoryOnly;

  @override
  Widget build(BuildContext context) {
    final String chipText =
        showCategoryOnly ? visual.categoryHint : visual.label;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: visual.tintColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: visual.accentColor.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(visual.icon, size: 14, color: visual.accentColor),
          const SizedBox(width: 4),
          Text(
            chipText,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: visual.accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _SentenceBox extends StatelessWidget {
  const _SentenceBox({
    required this.label,
    required this.sentence,
    required this.accentColor,
    required this.tintColor,
    required this.icon,
  });

  final String label;
  final String sentence;
  final Color accentColor;
  final Color tintColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tintColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: accentColor,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  sentence,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
