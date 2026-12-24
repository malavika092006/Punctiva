import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/practice_question.dart';
import '../models/quiz_attempt.dart';
import '../state/punctiva_controller.dart';
import '../widgets/progress_ring.dart';
import 'quiz_session_screen.dart';

class QuizResultsScreen extends StatelessWidget {
  const QuizResultsScreen({
    super.key,
    required this.title,
    required this.mode,
    required this.questions,
    required this.answersByQuestion,
    required this.attempt,
    required this.controller,
    this.ruleId,
  });

  final String title;
  final String mode;
  final String? ruleId;
  final List<PracticeQuestion> questions;
  final Map<String, int> answersByQuestion;
  final QuizAttempt attempt;
  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final errorColor = isDark ? AppColors.errorDark : AppColors.errorLight;

    final pct = (attempt.accuracy * 100).round();
    final headline = pct >= 80
        ? 'Excellent work!'
        : pct >= 50
            ? 'Solid progress!'
            : 'Keep practicing!';

    return Scaffold(
      appBar: AppBar(title: const Text('Session Results')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: cs.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  ProgressRing(
                    value: attempt.accuracy,
                    size: 96,
                    strokeWidth: 10,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    headline,
                    style: tt.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: cs.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${attempt.correctAnswers} of ${attempt.totalQuestions} correct  •  Streak: ${controller.progress.currentStreak}d',
                    style: tt.bodyMedium?.copyWith(
                      color: cs.onPrimaryContainer.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Review Answers',
            style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...questions.map((q) {
            final chosen = answersByQuestion[q.id];
            final right = chosen == q.correctIndex;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            right ? Icons.check_circle : Icons.cancel,
                            size: 20,
                            color: right ? successColor : errorColor,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              q.prompt,
                              style: tt.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Answer: ${q.options[q.correctIndex]}',
                        style: tt.bodySmall?.copyWith(
                          color: successColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        q.explanation,
                        style: tt.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).pushReplacement(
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
            },
            icon: const Icon(Icons.replay),
            label: const Text('Retry Session'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Back to App'),
          ),
        ],
      ),
    );
  }
}
