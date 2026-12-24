import 'package:flutter/material.dart';

import '../models/practice_question.dart';
import '../state/punctiva_controller.dart';

class QuizSessionScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('${questions.length} questions ready (full quiz in M4).'),
      ),
    );
  }
}
