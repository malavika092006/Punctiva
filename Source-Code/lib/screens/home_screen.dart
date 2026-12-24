import 'package:flutter/material.dart';

import '../state/punctiva_controller.dart';
import '../widgets/mark_badge.dart';
import '../widgets/stat_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    this.onNavigateTab,
  });

  final PunctivaController controller;
  final ValueChanged<int>? onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final p = controller.progress;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: cs.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const MarkBadge(symbol: ';', size: 56),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome to Punctiva',
                        style: tt.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Master punctuation marks through short lessons and daily drills.',
                        style: tt.bodyMedium?.copyWith(
                          color: cs.onPrimaryContainer.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Current Streak',
                value: '${p.currentStreak} days',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                label: 'Lessons Done',
                value: '${p.completedRuleIds.length} / 12',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: Icon(Icons.menu_book_outlined, color: cs.primary),
            title: const Text('Browse Punctuation Rules'),
            subtitle: const Text('12 essential marks ready to explore'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onNavigateTab?.call(1),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: Icon(Icons.quiz_outlined, color: cs.secondary),
            title: const Text('Start Practice'),
            subtitle: const Text('Quick quizzes and sentence-fixing drills'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onNavigateTab?.call(2),
          ),
        ),
      ],
    );
  }
}
