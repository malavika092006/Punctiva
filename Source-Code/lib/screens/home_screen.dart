import 'package:flutter/material.dart';

import '../data/practice_questions_data.dart';
import '../data/punctuation_rules_data.dart';
import '../models/punctuation_rule.dart';
import '../state/punctiva_controller.dart';
import '../widgets/mark_badge.dart';
import '../widgets/progress_ring.dart';
import '../widgets/stat_card.dart';
import 'lesson_detail_screen.dart';
import 'quiz_session_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    this.onNavigateTab,
  });

  final PunctivaController controller;
  final ValueChanged<int>? onNavigateTab;

  PunctuationRule _nextRule() {
    for (final rule in punctuationRulesData) {
      if (!controller.progress.completedRuleIds.contains(rule.id)) {
        return rule;
      }
    }
    return punctuationRulesData.first;
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _todayTip() {
    final dayIndex = DateTime.now().day % dailyPunctuationTips.length;
    return dailyPunctuationTips[dayIndex];
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final p = controller.progress;
    final totalRules = punctuationRulesData.length;
    final completedCount = p.completedRuleIds.length;
    final overallMastery = punctuationRulesData.isEmpty
        ? 0.0
        : punctuationRulesData
                .map((r) => p.masteryForRule(r.id))
                .reduce((a, b) => a + b) /
            totalRules;
    final dailyDone = controller.todayAnswered;
    final dailyGoal = p.dailyGoal;
    final nextRule = _nextRule();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Hero Greeting & Mastery Ring
        Card(
          color: cs.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _greeting(),
                        style: tt.labelLarge?.copyWith(
                          color: cs.onPrimaryContainer.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sharp writing starts with great punctuation.',
                        style: tt.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: (dailyDone / (dailyGoal == 0 ? 1 : dailyGoal))
                              .clamp(0.0, 1.0),
                          minHeight: 8,
                          backgroundColor:
                              cs.onPrimaryContainer.withValues(alpha: 0.15),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Daily goal: $dailyDone / $dailyGoal questions',
                        style: tt.bodySmall?.copyWith(
                          color: cs.onPrimaryContainer.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                ProgressRing(value: overallMastery, size: 78, strokeWidth: 8),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Key stats row
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Current Streak',
                value: '${p.currentStreak}d',
                icon: Icons.local_fire_department_outlined,
                iconColor: cs.tertiary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                label: 'Lessons Done',
                value: '$completedCount / $totalRules',
                icon: Icons.menu_book_outlined,
                iconColor: cs.secondary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                label: 'Accuracy',
                value: '${(p.overallAccuracy * 100).round()}%',
                icon: Icons.check_circle_outline,
                iconColor: cs.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Continue Learning
        Text(
          'Continue Learning',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => LessonDetailScreen(
                    rule: nextRule,
                    controller: controller,
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  MarkBadge(symbol: nextRule.symbol, size: 54),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nextRule.name,
                          style: tt.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          nextRule.shortSummary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: tt.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Quick Practice Shortcuts
        Text(
          'Quick Practice',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    final qs = List.of(practiceQuestionsData)..shuffle();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => QuizSessionScreen(
                          title: 'Quick 5 Quiz',
                          mode: 'quickQuiz',
                          questions: qs.take(5).toList(),
                          controller: controller,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.bolt_outlined, color: cs.primary),
                        const SizedBox(height: 8),
                        Text(
                          'Quick 5 Quiz',
                          style: tt.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Fast warm-up drill',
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
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onNavigateTab?.call(1),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.bookmark_border, color: cs.secondary),
                        const SizedBox(height: 8),
                        Text(
                          'Bookmarks',
                          style: tt.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${p.bookmarkedRuleIds.length} saved rules',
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
          ],
        ),
        const SizedBox(height: 20),

        // Daily Tip
        Card(
          color: cs.tertiaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline, color: cs.onTertiaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tip of the Day',
                        style: tt.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: cs.onTertiaryContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _todayTip(),
                        style: tt.bodyMedium?.copyWith(
                          color: cs.onTertiaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
