import 'quiz_attempt.dart';

class UserProgress {
  const UserProgress({
    this.completedRuleIds = const {},
    this.bookmarkedRuleIds = const {},
    this.missedQuestionIds = const {},
    this.ruleCorrectCounts = const {},
    this.ruleAttemptCounts = const {},
    this.attemptHistory = const [],
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.lastActiveDate,
    this.dailyGoal = 10,
    this.dailyActivity = const {},
  });

  final Set<String> completedRuleIds;
  final Set<String> bookmarkedRuleIds;
  final Set<String> missedQuestionIds;
  final Map<String, int> ruleCorrectCounts;
  final Map<String, int> ruleAttemptCounts;
  final List<QuizAttempt> attemptHistory;
  final int currentStreak;
  final int bestStreak;
  final DateTime? lastActiveDate;
  final int dailyGoal;
  final Map<String, int> dailyActivity;
}
