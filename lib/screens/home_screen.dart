import 'package:flutter/material.dart';

import '../data/questions_data.dart';
import '../theme/app_colors.dart';
import 'quiz_screen.dart';

/// Welcome screen introducing the app, grammar cheat-sheet, and Start button.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top gradient header banner
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(24, 28, 24, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.white24,
                              child: Icon(
                                Icons.school_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                'Relative Clause Connector',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Master English relative clauses offline with interactive practice, sentence combination, and instant grammar feedback.',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Scrollable centered main content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Practice overview card
                      _buildOverviewCard(),
                      const SizedBox(height: 16),

                      // Color-coded grammar cheat-sheet card
                      _buildCheatSheetCard(),
                      const SizedBox(height: 24),

                      // Start Practice gradient CTA button
                      _StartPracticeButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const QuizScreen(),
                            ),
                          );
                        },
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
    );
  }

  Widget _buildOverviewCard() {
    final int totalCount = relativeClauseQuestions.length;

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
          const Row(
            children: [
              Icon(
                Icons.link_rounded,
                color: AppColors.havelockBlue,
                size: 22,
              ),
              SizedBox(width: 8),
              Text(
                'What You Will Practice',
                style: AppColors.headingMedium,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Complete $totalCount focused exercises covering who, which, that, whose, and where, including sentence combination tasks and pronoun omission.',
            style: AppColors.bodyMedium,
          ),
          const SizedBox(height: 14),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _TopicTag(
                label: '5 Relative Pronouns',
                color: AppColors.havelockBlue,
              ),
              _TopicTag(
                label: 'Sentence Combination',
                color: AppColors.danube,
              ),
              _TopicTag(
                label: 'Pronoun Omission (Ø)',
                color: AppColors.puertoRico,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheatSheetCard() {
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                color: AppColors.havelockBlue,
                size: 22,
              ),
              SizedBox(width: 8),
              Text(
                'Quick Grammar Cheat-Sheet',
                style: AppColors.headingMedium,
              ),
            ],
          ),
          SizedBox(height: 14),
          _GrammarRuleRow(
            badge: 'who',
            description: 'People (subject or object)',
            example: 'The engineer who built it.',
            badgeColor: AppColors.havelockBlue,
          ),
          SizedBox(height: 10),
          _GrammarRuleRow(
            badge: 'which',
            description: 'Things & animals',
            example: 'The laptop which runs fast.',
            badgeColor: AppColors.danube,
          ),
          SizedBox(height: 10),
          _GrammarRuleRow(
            badge: 'that',
            description: 'People or things (defining clauses)',
            example: 'Everything that you need.',
            badgeColor: AppColors.puertoRico,
          ),
          SizedBox(height: 10),
          _GrammarRuleRow(
            badge: 'whose',
            description: 'Possession / belonging',
            example: 'An artist whose work shines.',
            badgeColor: AppColors.brandy,
            darkTextOnBadge: true,
          ),
          SizedBox(height: 10),
          _GrammarRuleRow(
            badge: 'where',
            description: 'Places & locations',
            example: 'The café where I study.',
            badgeColor: AppColors.vistaBlue,
            darkTextOnBadge: true,
          ),
          SizedBox(height: 14),
          Divider(color: AppColors.borderLight, height: 1),
          SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: AppColors.textSecondary,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Pronoun Omission Tip: When the relative pronoun is the object of the clause (e.g., "The book (that) I bought"), you can leave it out!',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopicTag extends StatelessWidget {
  const _TopicTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _GrammarRuleRow extends StatelessWidget {
  const _GrammarRuleRow({
    required this.badge,
    required this.description,
    required this.example,
    required this.badgeColor,
    this.darkTextOnBadge = false,
  });

  final String badge;
  final String description;
  final String example;
  final Color badgeColor;
  final bool darkTextOnBadge;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 74,
          padding: const EdgeInsets.symmetric(vertical: 5),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            badge,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: darkTextOnBadge ? AppColors.textPrimary : Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                example,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StartPracticeButton extends StatelessWidget {
  const _StartPracticeButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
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
          onTap: onPressed,
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Start Practice',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
