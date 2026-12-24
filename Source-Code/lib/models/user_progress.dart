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

  int get totalQuestionsAnswered =>
      ruleAttemptCounts.values.fold(0, (sum, v) => sum + v);

  int get totalCorrectAnswers =>
      ruleCorrectCounts.values.fold(0, (sum, v) => sum + v);

  double get overallAccuracy => totalQuestionsAnswered == 0
      ? 0.0
      : totalCorrectAnswers / totalQuestionsAnswered;

  double masteryForRule(String ruleId) {
    final attempts = ruleAttemptCounts[ruleId] ?? 0;
    final completedBonus = completedRuleIds.contains(ruleId) ? 0.3 : 0.0;
    if (attempts == 0) return completedBonus;
    final correct = ruleCorrectCounts[ruleId] ?? 0;
    final accuracyPart = (correct / attempts) * 0.7;
    return (completedBonus + accuracyPart).clamp(0.0, 1.0);
  }

  UserProgress copyWith({
    Set<String>? completedRuleIds,
    Set<String>? bookmarkedRuleIds,
    Set<String>? missedQuestionIds,
    Map<String, int>? ruleCorrectCounts,
    Map<String, int>? ruleAttemptCounts,
    List<QuizAttempt>? attemptHistory,
    int? currentStreak,
    int? bestStreak,
    DateTime? lastActiveDate,
    int? dailyGoal,
    Map<String, int>? dailyActivity,
  }) {
    return UserProgress(
      completedRuleIds: completedRuleIds ?? this.completedRuleIds,
      bookmarkedRuleIds: bookmarkedRuleIds ?? this.bookmarkedRuleIds,
      missedQuestionIds: missedQuestionIds ?? this.missedQuestionIds,
      ruleCorrectCounts: ruleCorrectCounts ?? this.ruleCorrectCounts,
      ruleAttemptCounts: ruleAttemptCounts ?? this.ruleAttemptCounts,
      attemptHistory: attemptHistory ?? this.attemptHistory,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      dailyActivity: dailyActivity ?? this.dailyActivity,
    );
  }

  Map<String, dynamic> toJson() => {
        'completedRuleIds': completedRuleIds.toList(),
        'bookmarkedRuleIds': bookmarkedRuleIds.toList(),
        'missedQuestionIds': missedQuestionIds.toList(),
        'ruleCorrectCounts': ruleCorrectCounts,
        'ruleAttemptCounts': ruleAttemptCounts,
        'attemptHistory': attemptHistory.map((a) => a.toJson()).toList(),
        'currentStreak': currentStreak,
        'bestStreak': bestStreak,
        'lastActiveDate': lastActiveDate?.toIso8601String(),
        'dailyGoal': dailyGoal,
        'dailyActivity': dailyActivity,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    Map<String, int> parseIntMap(dynamic raw) {
      if (raw is! Map) return {};
      return raw.map(
        (key, value) => MapEntry(key.toString(), (value as num?)?.toInt() ?? 0),
      );
    }

    return UserProgress(
      completedRuleIds: (json['completedRuleIds'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toSet(),
      bookmarkedRuleIds: (json['bookmarkedRuleIds'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toSet(),
      missedQuestionIds: (json['missedQuestionIds'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toSet(),
      ruleCorrectCounts: parseIntMap(json['ruleCorrectCounts']),
      ruleAttemptCounts: parseIntMap(json['ruleAttemptCounts']),
      attemptHistory: (json['attemptHistory'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(QuizAttempt.fromJson)
          .toList(),
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
      lastActiveDate:
          DateTime.tryParse(json['lastActiveDate'] as String? ?? ''),
      dailyGoal: (json['dailyGoal'] as num?)?.toInt() ?? 10,
      dailyActivity: parseIntMap(json['dailyActivity']),
    );
  }
}
