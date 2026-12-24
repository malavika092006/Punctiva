import 'package:flutter/material.dart';

import '../state/punctiva_controller.dart';
import '../widgets/empty_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final PunctivaController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const EmptyState(message: 'Settings coming in M6.'),
    );
  }
}
