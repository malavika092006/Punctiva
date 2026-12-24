class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.mode,
    this.ruleId,
    required this.completedAt,
    required this.totalQuestions,
    required this.correctAnswers,
    this.missedQuestionIds = const [],
  });

  final String id;
  final String mode;
  final String? ruleId;
  final DateTime completedAt;
  final int totalQuestions;
  final int correctAnswers;
  final List<String> missedQuestionIds;
}
