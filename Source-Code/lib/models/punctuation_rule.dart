class ExamplePair {
  const ExamplePair({
    required this.incorrect,
    required this.correct,
    required this.note,
  });

  final String incorrect;
  final String correct;
  final String note;
}

class PunctuationRule {
  const PunctuationRule({
    required this.id,
    required this.symbol,
    required this.name,
    required this.category,
    required this.shortSummary,
    required this.explanation,
    required this.examples,
    required this.commonMistakes,
  });

  final String id;
  final String symbol;
  final String name;
  final String category;
  final String shortSummary;
  final String explanation;
  final List<ExamplePair> examples;
  final List<String> commonMistakes;
}
