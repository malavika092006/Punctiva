import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../state/punctiva_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final PunctivaController controller;

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset all progress?'),
        content: const Text(
          'This clears your completed lessons, streaks, quiz history, and bookmarks. Your theme preference will stay.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.resetAllProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Progress has been reset.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final cs = Theme.of(context).colorScheme;
        final tt = Theme.of(context).textTheme;
        final settings = controller.settings;

        return Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Appearance
              Text(
                'Appearance',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Theme Mode', style: tt.titleSmall),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text('System'),
                              icon: Icon(Icons.brightness_auto_outlined),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('Light'),
                              icon: Icon(Icons.light_mode_outlined),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('Dark'),
                              icon: Icon(Icons.dark_mode_outlined),
                            ),
                          ],
                          selected: {settings.themeMode},
                          onSelectionChanged: (selection) {
                            controller.updateThemeMode(selection.first);
                          },
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text('Reading Size', style: tt.titleSmall),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          (0.9, 'Compact'),
                          (1.0, 'Default'),
                          (1.15, 'Large'),
                        ]
                            .map(
                              (entry) => ChoiceChip(
                                label: Text(entry.$2),
                                selected:
                                    (settings.fontScale - entry.$1).abs() < 0.01,
                                onSelected: (_) =>
                                    controller.updateFontScale(entry.$1),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Learning Preferences
              Text(
                'Learning Preferences',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Daily Goal (Questions)', style: tt.titleSmall),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [5, 10, 15, 20]
                            .map(
                              (goal) => ChoiceChip(
                                label: Text('$goal / day'),
                                selected: settings.dailyGoal == goal,
                                onSelected: (_) =>
                                    controller.updateDailyGoal(goal),
                              ),
                            )
                            .toList(),
                      ),
                      const Divider(height: 28),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Haptic Feedback'),
                        subtitle: const Text(
                          'Subtle vibration when answering quiz questions',
                        ),
                        value: settings.hapticsEnabled,
                        onChanged: controller.updateHaptics,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Data Management
              Text(
                'Data & About',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.restore_outlined, color: cs.error),
                      title: Text(
                        'Reset All Progress',
                        style: TextStyle(color: cs.error),
                      ),
                      subtitle: const Text(
                        'Clears streaks, lessons, history, and bookmarks',
                      ),
                      onTap: () => _confirmReset(context),
                    ),
                    const Divider(height: 1),
                    const ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text(AppStrings.appName),
                      subtitle: Text('Version 1.0.0  •  100% offline-first'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
