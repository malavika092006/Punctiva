import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:punctiva/models/app_settings.dart';
import 'package:punctiva/models/quiz_attempt.dart';
import 'package:punctiva/models/user_progress.dart';

void main() {
  group('Models JSON serialization', () {
    test('QuizAttempt round-trips cleanly', () {
      final attempt = QuizAttempt(
        id: 'att-1',
        mode: 'quickQuiz',
        ruleId: 'comma',
        completedAt: DateTime(2026, 12, 24, 10, 30),
        totalQuestions: 5,
        correctAnswers: 4,
        missedQuestionIds: const ['q2'],
      );
      final restored = QuizAttempt.fromJson(attempt.toJson());
      expect(restored.id, 'att-1');
      expect(restored.accuracy, 0.8);
      expect(restored.missedQuestionIds, ['q2']);
    });

    test('UserProgress round-trips cleanly', () {
      final progress = UserProgress(
        completedRuleIds: const {'period', 'comma'},
        bookmarkedRuleIds: const {'semicolon'},
        missedQuestionIds: const {'q3'},
        ruleCorrectCounts: const {'comma': 3},
        ruleAttemptCounts: const {'comma': 4},
        currentStreak: 3,
        bestStreak: 5,
        lastActiveDate: DateTime(2026, 12, 24),
        dailyGoal: 15,
        dailyActivity: const {'2026-12-24': 4},
      );
      final restored = UserProgress.fromJson(progress.toJson());
      expect(restored.completedRuleIds, {'period', 'comma'});
      expect(restored.bookmarkedRuleIds, {'semicolon'});
      expect(restored.currentStreak, 3);
      expect(restored.dailyGoal, 15);
      expect(restored.overallAccuracy, 0.75);
    });

    test('AppSettings round-trips cleanly', () {
      const settings = AppSettings(
        themeMode: ThemeMode.dark,
        dailyGoal: 20,
        hapticsEnabled: false,
        fontScale: 1.15,
      );
      final restored = AppSettings.fromJson(settings.toJson());
      expect(restored.themeMode, ThemeMode.dark);
      expect(restored.dailyGoal, 20);
      expect(restored.hapticsEnabled, false);
      expect(restored.fontScale, 1.15);
    });
  });
}
