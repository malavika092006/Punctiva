import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:punctiva/state/punctiva_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('PunctivaController persists lessons, bookmarks, answers and settings',
      () async {
    final controller = PunctivaController();
    await controller.init();

    await controller.toggleRuleCompleted('comma');
    await controller.toggleBookmark('semicolon');
    await controller.recordAnswer(
      questionId: 'q1',
      ruleId: 'comma',
      isCorrect: true,
    );
    await controller.recordAnswer(
      questionId: 'q2',
      ruleId: 'comma',
      isCorrect: false,
    );
    await controller.updateThemeMode(ThemeMode.dark);

    final reloaded = PunctivaController();
    await reloaded.init();

    expect(reloaded.progress.completedRuleIds, contains('comma'));
    expect(reloaded.progress.bookmarkedRuleIds, contains('semicolon'));
    expect(reloaded.progress.missedQuestionIds, contains('q2'));
    expect(reloaded.progress.ruleAttemptCounts['comma'], 2);
    expect(reloaded.progress.ruleCorrectCounts['comma'], 1);
    expect(reloaded.progress.currentStreak, 1);
    expect(reloaded.todayAnswered, 2);
    expect(reloaded.settings.themeMode, ThemeMode.dark);
  });
}
