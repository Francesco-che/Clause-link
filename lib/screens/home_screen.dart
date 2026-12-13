import 'package:flutter/material.dart';

import '../data/questions_data.dart';
import '../theme/app_colors.dart';
import 'quiz_screen.dart';

/// Welcome screen introducing the app, color-coded connector guide, and Start button.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Column(
          children: [
            // Top gradient header banner with decorative circles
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
                    child: const Padding(
                      padding: EdgeInsets.fromLTRB(24, 28, 24, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 26,
                                backgroundColor: Colors.white24,
                                child: Icon(
                                  Icons.school_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                              SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  'Relative Clause Connector',
                                  style: TextStyle(
                                    fontSize: 25,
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
                            'Master English relative clauses offline with color-coded connectors, sentence combination, and instant grammar feedback.',
                            style: TextStyle(
                              fontSize: 15.5,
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
                        _buildOverviewCard(),
                        const SizedBox(height: 16),
                        _buildCheatSheetCard(),
                        const SizedBox(height: 24),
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
      ),
    );
  }

  Widget _buildOverviewCard() {
    final int totalCount = relativeClauseQuestions.length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.havelockBlue.withValues(alpha: 0.20),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.havelockBlue.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.link_rounded,
                  color: AppColors.havelockBlue,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'What You Will Practice',
                style: AppColors.headingMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Complete $totalCount interactive exercises covering who, which, that, whose, and where, including sentence combination tasks and pronoun omission.',
            style: AppColors.bodyMedium,
          ),
          const SizedBox(height: 14),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _TopicTag(
                icon: Icons.palette_rounded,
                label: '5 Color-Coded Pronouns',
                color: AppColors.havelockBlue,
              ),
              _TopicTag(
                icon: Icons.link_rounded,
                label: 'Sentence Combination',
                color: AppColors.danube,
              ),
              _TopicTag(
                icon: Icons.visibility_off_rounded,
                label: 'Pronoun Omission (Ø)',
                color: AppColors.softViolet,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheatSheetCard() {
    final List<ConnectorVisual> connectors = [
      AppColors.connectorStyles['who']!,
      AppColors.connectorStyles['which']!,
      AppColors.connectorStyles['that']!,
      AppColors.connectorStyles['whose']!,
      AppColors.connectorStyles['where']!,
    ];

    final List<String> descriptions = [
      'People (subject or object)',
      'Things & animals',
      'People or things (defining clauses)',
      'Possession / belonging',
      'Places & locations',
    ];

    final List<String> examples = [
      'The engineer who built it.',
      'The laptop which runs fast.',
      'Everything that you need.',
      'An artist whose work shines.',
      'The café where I study.',
    ];

    final ConnectorVisual omission = AppColors.connectorStyles['omission']!;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.puertoRico.withValues(alpha: 0.25),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.warmAmber.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_outline_rounded,
                  color: AppColors.warmAmber,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Connector Color Guide',
                style: AppColors.headingMedium,
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < connectors.length; i++) ...[
            _GrammarRuleRow(
              visual: connectors[i],
              description: descriptions[i],
              example: examples[i],
            ),
            if (i < connectors.length - 1) const SizedBox(height: 10),
          ],
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: omission.tintColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: omission.accentColor.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  omission.icon,
                  size: 20,
                  color: omission.accentColor,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Pronoun Omission Tip (Ø): When the relative pronoun is the object of the clause (e.g., "The book (that) I bought"), you can leave it out!',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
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
}

class _TopicTag extends StatelessWidget {
  const _TopicTag({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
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
}

class _GrammarRuleRow extends StatelessWidget {
  const _GrammarRuleRow({
    required this.visual,
    required this.description,
    required this.example,
  });

  final ConnectorVisual visual;
  final String description;
  final String example;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: visual.tintColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: visual.accentColor.withValues(alpha: 0.30),
        ),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 102),
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
            decoration: BoxDecoration(
              color: visual.accentColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(visual.icon, size: 15, color: Colors.white),
                const SizedBox(width: 5),
                Text(
                  visual.label,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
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
                    fontWeight: FontWeight.w700,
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
      ),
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
            color: AppColors.havelockBlue.withValues(alpha: 0.34),
            blurRadius: 16,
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
