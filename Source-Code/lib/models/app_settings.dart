import 'package:flutter/material.dart';

class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.dailyGoal = 10,
    this.hapticsEnabled = true,
    this.fontScale = 1.0,
  });

  final ThemeMode themeMode;
  final int dailyGoal;
  final bool hapticsEnabled;
  final double fontScale;
}
