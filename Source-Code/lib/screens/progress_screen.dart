import 'package:flutter/material.dart';

import '../state/punctiva_controller.dart';
import '../widgets/empty_state.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, required this.controller});

  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    return const EmptyState(message: 'Progress analytics coming in M5.');
  }
}
