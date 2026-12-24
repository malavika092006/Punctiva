import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_strings.dart';
import '../models/app_settings.dart';
import '../models/user_progress.dart';

class StorageService {
  Future<UserProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppStrings.progressStorageKey);
    if (raw == null || raw.isEmpty) {
      return const UserProgress();
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return UserProgress.fromJson(decoded);
    } catch (_) {
      return const UserProgress();
    }
  }

  Future<void> saveProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppStrings.progressStorageKey,
      jsonEncode(progress.toJson()),
    );
  }

  Future<AppSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppStrings.settingsStorageKey);
    if (raw == null || raw.isEmpty) {
      return const AppSettings();
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return AppSettings.fromJson(decoded);
    } catch (_) {
      return const AppSettings();
    }
  }

  Future<void> saveSettings(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppStrings.settingsStorageKey,
      jsonEncode(settings.toJson()),
    );
  }

  Future<void> resetAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppStrings.progressStorageKey);
    await prefs.remove(AppStrings.settingsStorageKey);
  }
}
