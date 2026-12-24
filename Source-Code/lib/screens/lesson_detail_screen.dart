import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../data/practice_questions_data.dart';
import '../models/punctuation_rule.dart';
import '../state/punctiva_controller.dart';
import '../widgets/mark_badge.dart';
import 'quiz_session_screen.dart';

class LessonDetailScreen extends StatelessWidget {
  const LessonDetailScreen({
    super.key,
    required this.rule,
    required this.controller,
  });

  final PunctuationRule rule;
  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final errorColor = isDark ? AppColors.errorDark : AppColors.errorLight;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final cs = Theme.of(context).colorScheme;
        final tt = Theme.of(context).textTheme;
        final isCompleted =
            controller.progress.completedRuleIds.contains(rule.id);
        final isBookmarked =
            controller.progress.bookmarkedRuleIds.contains(rule.id);
        final mastery = controller.progress.masteryForRule(rule.id);
        final ruleQuestions = practiceQuestionsData
            .where((q) => q.ruleId == rule.id)
            .toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(rule.name),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark rule',
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: isBookmarked ? cs.tertiary : null,
                ),
                onPressed: () => controller.toggleBookmark(rule.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Header card
              Card(
                color: cs.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      MarkBadge(symbol: rule.symbol, size: 64),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rule.category,
                              style: tt.labelMedium?.copyWith(
                                color: cs.onPrimaryContainer
                                    .withValues(alpha: 0.75),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              rule.name,
                              style: tt.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: cs.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Mastery: ${(mastery * 100).round()}%',
                              style: tt.bodySmall?.copyWith(
                                color: cs.onPrimaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Explanation
              Text(
                'How to Use It',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    rule.explanation,
                    style: tt.bodyLarge?.copyWith(height: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Examples
              Text(
                'Examples',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              ...rule.examples.map(
                (ex) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.close, size: 18, color: errorColor),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  ex.incorrect,
                                  style: tt.bodyMedium?.copyWith(
                                    color: errorColor,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check, size: 18, color: successColor),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  ex.correct,
                                  style: tt.bodyMedium?.copyWith(
                                    color: successColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ex.note,
                            style: tt.bodySmall?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Common Mistakes
              Text(
                'Common Mistakes',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: rule.commonMistakes
                        .map(
                          (mistake) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.warning_amber_rounded,
                                  size: 18,
                                  color: cs.tertiary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(mistake, style: tt.bodyMedium),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Actions
              FilledButton.icon(
                onPressed: ruleQuestions.isEmpty
                    ? null
                    : () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => QuizSessionScreen(
                              title: 'Practice: ${rule.name}',
                              mode: 'rulePractice',
                              ruleId: rule.id,
                              questions: ruleQuestions,
                              controller: controller,
                            ),
                          ),
                        );
                      },
                icon: const Icon(Icons.quiz_outlined),
                label: Text('Practice ${rule.name} (${ruleQuestions.length} Qs)'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => controller.toggleRuleCompleted(rule.id),
                icon: Icon(
                  isCompleted
                      ? Icons.check_circle
                      : Icons.check_circle_outline,
                ),
                label: Text(
                  isCompleted ? 'Completed (Tap to Undo)' : 'Mark as Complete',
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
