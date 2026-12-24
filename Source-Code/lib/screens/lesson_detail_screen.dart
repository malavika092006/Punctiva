import 'package:flutter/material.dart';

import '../models/punctuation_rule.dart';
import '../state/punctiva_controller.dart';

class LessonDetailScreen extends StatelessWidget {
  const LessonDetailScreen({
    super.key,
    required this.rule,
    required this.controller,
  });

  final PunctuationRule rule;
  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(rule.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(rule.explanation),
      ),
    );
  }
}
