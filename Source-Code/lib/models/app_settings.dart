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

  AppSettings copyWith({
    ThemeMode? themeMode,
    int? dailyGoal,
    bool? hapticsEnabled,
    double? fontScale,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      fontScale: fontScale ?? this.fontScale,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode.name,
        'dailyGoal': dailyGoal,
        'hapticsEnabled': hapticsEnabled,
        'fontScale': fontScale,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final modeName = json['themeMode'] as String? ?? 'system';
    final mode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.system,
    );
    return AppSettings(
      themeMode: mode,
      dailyGoal: (json['dailyGoal'] as num?)?.toInt() ?? 10,
      hapticsEnabled: json['hapticsEnabled'] as bool? ?? true,
      fontScale: (json['fontScale'] as num?)?.toDouble() ?? 1.0,
    );
  }
}
