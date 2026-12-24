import 'package:flutter/material.dart';

import '../data/practice_questions_data.dart';
import '../data/punctuation_rules_data.dart';
import '../models/practice_question.dart';
import '../state/punctiva_controller.dart';
import 'quiz_session_screen.dart';

class PracticeHubScreen extends StatelessWidget {
  const PracticeHubScreen({super.key, required this.controller});

  final PunctivaController controller;

  void _startQuiz(
    BuildContext context, {
    required String title,
    required String mode,
    required List<PracticeQuestion> questions,
    String? ruleId,
  }) {
    if (questions.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizSessionScreen(
          title: title,
          mode: mode,
          ruleId: ruleId,
          questions: questions,
          controller: controller,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final missedIds = controller.progress.missedQuestionIds;
    final missedQuestions = practiceQuestionsData
        .where((q) => missedIds.contains(q.id))
        .toList();
    final fixQuestions = practiceQuestionsData
        .where((q) => q.type == QuestionType.fixSentence)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Choose a Practice Mode',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        _ModeCard(
          icon: Icons.bolt_outlined,
          iconColor: cs.primary,
          title: 'Quick Quiz',
          subtitle: 'Mixed punctuation questions — choose 5, 10, or 15.',
          footer: Wrap(
            spacing: 8,
            children: [5, 10, 15]
                .map(
                  (count) => ActionChip(
                    label: Text('$count Qs'),
                    onPressed: () {
                      final pool = List.of(practiceQuestionsData)..shuffle();
                      _startQuiz(
                        context,
                        title: 'Quick Quiz ($count)',
                        mode: 'quickQuiz',
                        questions: pool.take(count).toList(),
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 12),
        _ModeCard(
          icon: Icons.edit_note_outlined,
          iconColor: cs.secondary,
          title: 'Fix the Sentence',
          subtitle:
              'Spot the error and pick the cleanly punctuated rewrite (${fixQuestions.length} drills).',
          onTap: () {
            final pool = List.of(fixQuestions)..shuffle();
            _startQuiz(
              context,
              title: 'Fix the Sentence',
              mode: 'fixSentence',
              questions: pool.take(8).toList(),
            );
          },
        ),
        const SizedBox(height: 12),
        _ModeCard(
          icon: Icons.refresh_outlined,
          iconColor: cs.tertiary,
          title: 'Mistake Review',
          subtitle: missedQuestions.isEmpty
              ? 'No missed questions yet — great job!'
              : 'Retry ${missedQuestions.length} previously missed question(s).',
          onTap: missedQuestions.isEmpty
              ? null
              : () => _startQuiz(
                    context,
                    title: 'Mistake Review',
                    mode: 'mistakeReview',
                    questions: missedQuestions,
                  ),
        ),
        const SizedBox(height: 20),
        Text(
          'Practice by Category',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: punctuationCategories
              .where((c) => c != 'All')
              .map(
                (cat) => ActionChip(
                  avatar: const Icon(Icons.category_outlined, size: 18),
                  label: Text(cat),
                  onPressed: () {
                    final ruleIds = punctuationRulesData
                        .where((r) => r.category == cat)
                        .map((r) => r.id)
                        .toSet();
                    final qs = practiceQuestionsData
                        .where((q) => ruleIds.contains(q.ruleId))
                        .toList()
                      ..shuffle();
                    _startQuiz(
                      context,
                      title: cat,
                      mode: 'categoryChallenge',
                      questions: qs,
                    );
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.footer,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? footer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: iconColor.withValues(alpha: 0.14),
                    child: Icon(icon, color: iconColor),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: tt.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: tt.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (onTap != null) const Icon(Icons.chevron_right),
                ],
              ),
              if (footer != null) ...[
                const SizedBox(height: 12),
                footer!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
