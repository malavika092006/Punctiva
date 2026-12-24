import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_colors.dart';
import '../models/practice_question.dart';
import '../models/quiz_attempt.dart';
import '../state/punctiva_controller.dart';
import '../widgets/option_tile.dart';
import 'quiz_results_screen.dart';

class QuizSessionScreen extends StatefulWidget {
  const QuizSessionScreen({
    super.key,
    required this.title,
    required this.mode,
    required this.questions,
    required this.controller,
    this.ruleId,
  });

  final String title;
  final String mode;
  final List<PracticeQuestion> questions;
  final PunctivaController controller;
  final String? ruleId;

  @override
  State<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<QuizSessionScreen> {
  int _index = 0;
  int? _selectedOption;
  int _correctCount = 0;
  final List<String> _missedIds = [];
  final Map<String, int> _answersByQuestion = {};

  PracticeQuestion get _current => widget.questions[_index];
  bool get _answered => _selectedOption != null;
  bool get _isLast => _index >= widget.questions.length - 1;

  Future<void> _selectOption(int optionIndex) async {
    if (_answered) return;
    final isCorrect = optionIndex == _current.correctIndex;

    if (widget.controller.settings.hapticsEnabled) {
      if (isCorrect) {
        HapticFeedback.lightImpact();
      } else {
        HapticFeedback.mediumImpact();
      }
    }

    setState(() {
      _selectedOption = optionIndex;
      _answersByQuestion[_current.id] = optionIndex;
      if (isCorrect) {
        _correctCount += 1;
      } else {
        _missedIds.add(_current.id);
      }
    });

    await widget.controller.recordAnswer(
      questionId: _current.id,
      ruleId: _current.ruleId,
      isCorrect: isCorrect,
    );
  }

  Future<void> _next() async {
    if (!_isLast) {
      setState(() {
        _index += 1;
        _selectedOption = null;
      });
      return;
    }

    final attempt = QuizAttempt(
      id: 'att_${DateTime.now().millisecondsSinceEpoch}',
      mode: widget.mode,
      ruleId: widget.ruleId,
      completedAt: DateTime.now(),
      totalQuestions: widget.questions.length,
      correctAnswers: _correctCount,
      missedQuestionIds: List.of(_missedIds),
    );
    await widget.controller.recordAttempt(attempt);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => QuizResultsScreen(
          title: widget.title,
          mode: widget.mode,
          ruleId: widget.ruleId,
          questions: widget.questions,
          answersByQuestion: _answersByQuestion,
          attempt: attempt,
          controller: widget.controller,
        ),
      ),
    );
  }

  OptionTileState _tileState(int i) {
    if (!_answered) return OptionTileState.neutral;
    if (i == _current.correctIndex) return OptionTileState.correct;
    if (i == _selectedOption) return OptionTileState.incorrect;
    return OptionTileState.neutral;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final errorColor = isDark ? AppColors.errorDark : AppColors.errorLight;

    final progress = (_index + 1) / widget.questions.length;
    final isCorrect = _answered && _selectedOption == _current.correctIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                'Score: $_correctCount',
                style: tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: progress, minHeight: 5),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Question ${_index + 1} of ${widget.questions.length}',
                  style: tt.labelLarge?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      _current.prompt,
                      style: tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ...List.generate(
                  _current.options.length,
                  (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: OptionTile(
                      label: _current.options[i],
                      state: _tileState(i),
                      onTap: _answered ? null : () => _selectOption(i),
                    ),
                  ),
                ),
                if (_answered) ...[
                  const SizedBox(height: 8),
                  Card(
                    color: (isCorrect ? successColor : errorColor)
                        .withValues(alpha: 0.12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isCorrect
                                ? Icons.check_circle_outline
                                : Icons.info_outline,
                            color: isCorrect ? successColor : errorColor,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isCorrect ? 'Correct!' : 'Not quite',
                                  style: tt.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color:
                                        isCorrect ? successColor : errorColor,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _current.explanation,
                                  style: tt.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (_answered)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _next,
                    child: Text(_isLast ? 'See Results' : 'Next Question'),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
