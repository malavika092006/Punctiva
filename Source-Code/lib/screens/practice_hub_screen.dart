import 'package:flutter/material.dart';

import '../state/punctiva_controller.dart';
import '../widgets/empty_state.dart';

class PracticeHubScreen extends StatelessWidget {
  const PracticeHubScreen({super.key, required this.controller});

  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    return const EmptyState(message: 'Practice hub coming in M4.');
  }
}
