import 'package:flutter/material.dart';

class QuizSessionScreen extends StatelessWidget {
  const QuizSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Session')),
      body: const Center(child: Text('Quiz session')),
    );
  }
}
