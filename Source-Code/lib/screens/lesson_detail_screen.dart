import 'package:flutter/material.dart';

class LessonDetailScreen extends StatelessWidget {
  const LessonDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lesson Detail')),
      body: const Center(child: Text('Lesson details')),
    );
  }
}
