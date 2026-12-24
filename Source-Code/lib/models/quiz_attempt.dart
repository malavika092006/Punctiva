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

  double get accuracy =>
      totalQuestions == 0 ? 0.0 : correctAnswers / totalQuestions;

  Map<String, dynamic> toJson() => {
        'id': id,
        'mode': mode,
        'ruleId': ruleId,
        'completedAt': completedAt.toIso8601String(),
        'totalQuestions': totalQuestions,
        'correctAnswers': correctAnswers,
        'missedQuestionIds': missedQuestionIds,
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
        id: json['id'] as String? ?? '',
        mode: json['mode'] as String? ?? 'quickQuiz',
        ruleId: json['ruleId'] as String?,
        completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
            DateTime.now(),
        totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
        correctAnswers: (json['correctAnswers'] as num?)?.toInt() ?? 0,
        missedQuestionIds: (json['missedQuestionIds'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
      );
}
