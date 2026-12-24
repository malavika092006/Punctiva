import 'package:flutter/material.dart';

import '../data/punctuation_rules_data.dart';
import '../state/punctiva_controller.dart';
import '../widgets/mark_badge.dart';
import '../widgets/stat_card.dart';
import 'lesson_detail_screen.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, required this.controller});

  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final p = controller.progress;

    final dailyDone = controller.todayAnswered;
    final dailyGoal = p.dailyGoal == 0 ? 1 : p.dailyGoal;
    final goalRatio = (dailyDone / dailyGoal).clamp(0.0, 1.0);

    final today = DateTime.now();
    final last7Days = List.generate(
      7,
      (i) => DateTime(today.year, today.month, today.day - (6 - i)),
    );
    const weekdayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final counts = last7Days
        .map((d) => p.dailyActivity[PunctivaController.dateKey(d)] ?? 0)
        .toList();
    final maxCount = counts.fold<int>(dailyGoal, (m, c) => c > m ? c : m);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Streak & Accuracy Stats Grid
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
                label: 'Best Streak',
                value: '${p.bestStreak}d',
                icon: Icons.emoji_events_outlined,
                iconColor: cs.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Answered',
                value: '${p.totalQuestionsAnswered}',
                icon: Icons.quiz_outlined,
                iconColor: cs.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                label: 'Accuracy',
                value: '${(p.overallAccuracy * 100).round()}%',
                icon: Icons.check_circle_outline,
                iconColor: cs.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Daily Goal Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Daily Goal',
                      style: tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '$dailyDone / ${p.dailyGoal} Qs',
                      style: tt.labelLarge?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: goalRatio,
                    minHeight: 10,
                    backgroundColor: cs.surfaceContainerHighest,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // 7-day Activity Chart
        Text(
          'Last 7 Days',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
            child: SizedBox(
              height: 132,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(7, (i) {
                  final count = counts[i];
                  final barHeight = maxCount == 0
                      ? 4.0
                      : (count / maxCount * 84).clamp(4.0, 84.0);
                  final isToday = i == 6;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '$count',
                        style: tt.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 22,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: isToday
                              ? cs.primary
                              : (count > 0
                                  ? cs.secondary
                                  : cs.surfaceContainerHighest),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        weekdayLabels[last7Days[i].weekday - 1],
                        style: tt.labelSmall?.copyWith(
                          fontWeight:
                              isToday ? FontWeight.w700 : FontWeight.normal,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Mastery by Mark
        Text(
          'Mastery by Punctuation Mark',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        ...punctuationRulesData.map((rule) {
          final mastery = p.masteryForRule(rule.id);
          final attempts = p.ruleAttemptCounts[rule.id] ?? 0;
          final completed = p.completedRuleIds.contains(rule.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                leading: MarkBadge(symbol: rule.symbol, size: 42),
                title: Row(
                  children: [
                    Text(
                      rule.name,
                      style: tt.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (completed) ...[
                      const SizedBox(width: 6),
                      Icon(Icons.check_circle, size: 16, color: cs.secondary),
                    ],
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: mastery,
                        minHeight: 6,
                        backgroundColor: cs.surfaceContainerHighest,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$attempts answered',
                      style: tt.labelSmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                trailing: Text(
                  '${(mastery * 100).round()}%',
                  style: tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => LessonDetailScreen(
                        rule: rule,
                        controller: controller,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        }),
      ],
    );
  }
}
