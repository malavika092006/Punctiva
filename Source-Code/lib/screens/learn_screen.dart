import 'package:flutter/material.dart';

import '../state/punctiva_controller.dart';
import '../widgets/empty_state.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key, required this.controller});

  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    return const EmptyState(message: 'Learn catalog coming in M3.');
  }
}
