enum QuestionType { multipleChoice, fixSentence }

class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.ruleId,
    required this.type,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String ruleId;
  final QuestionType type;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
