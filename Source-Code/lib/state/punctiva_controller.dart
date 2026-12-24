import 'package:flutter/material.dart';

import '../models/app_settings.dart';
import '../models/quiz_attempt.dart';
import '../models/user_progress.dart';
import '../services/storage_service.dart';

class PunctivaController extends ChangeNotifier {
  PunctivaController({StorageService? storage})
      : _storage = storage ?? StorageService();

  final StorageService _storage;
  UserProgress _progress = const UserProgress();
  AppSettings _settings = const AppSettings();
  bool _initialized = false;

  UserProgress get progress => _progress;
  AppSettings get settings => _settings;
  bool get initialized => _initialized;

  static String dateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  int get todayAnswered => _progress.dailyActivity[dateKey(DateTime.now())] ?? 0;

  Future<void> init() async {
    _progress = await _storage.loadProgress();
    _settings = await _storage.loadSettings();
    _initialized = true;
    notifyListeners();
  }

  Future<void> toggleRuleCompleted(String ruleId) async {
    final next = Set<String>.from(_progress.completedRuleIds);
    if (!next.add(ruleId)) {
      next.remove(ruleId);
    }
    _progress = _progress.copyWith(completedRuleIds: next);
    _touchStreak(incrementActivity: 0);
    await _storage.saveProgress(_progress);
    notifyListeners();
  }

  Future<void> toggleBookmark(String ruleId) async {
    final next = Set<String>.from(_progress.bookmarkedRuleIds);
    if (!next.add(ruleId)) {
      next.remove(ruleId);
    }
    _progress = _progress.copyWith(bookmarkedRuleIds: next);
    await _storage.saveProgress(_progress);
    notifyListeners();
  }

  Future<void> recordAnswer({
    required String questionId,
    required String ruleId,
    required bool isCorrect,
  }) async {
    final attempts = Map<String, int>.from(_progress.ruleAttemptCounts);
    final corrects = Map<String, int>.from(_progress.ruleCorrectCounts);
    final missed = Set<String>.from(_progress.missedQuestionIds);

    attempts[ruleId] = (attempts[ruleId] ?? 0) + 1;
    if (isCorrect) {
      corrects[ruleId] = (corrects[ruleId] ?? 0) + 1;
      missed.remove(questionId);
    } else {
      missed.add(questionId);
    }

    _progress = _progress.copyWith(
      ruleAttemptCounts: attempts,
      ruleCorrectCounts: corrects,
      missedQuestionIds: missed,
    );
    _touchStreak(incrementActivity: 1);
    await _storage.saveProgress(_progress);
    notifyListeners();
  }

  Future<void> recordAttempt(QuizAttempt attempt) async {
    final history = [attempt, ..._progress.attemptHistory];
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }
    _progress = _progress.copyWith(attemptHistory: history);
    await _storage.saveProgress(_progress);
    notifyListeners();
  }

  void _touchStreak({required int incrementActivity}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final todayKey = dateKey(today);

    final activity = Map<String, int>.from(_progress.dailyActivity);
    if (incrementActivity > 0) {
      activity[todayKey] = (activity[todayKey] ?? 0) + incrementActivity;
    }

    var streak = _progress.currentStreak;
    final last = _progress.lastActiveDate;
    if (last == null) {
      streak = 1;
    } else {
      final lastDay = DateTime(last.year, last.month, last.day);
      final diff = today.difference(lastDay).inDays;
      if (diff == 1) {
        streak += 1;
      } else if (diff > 1) {
        streak = 1;
      }
    }

    final best = streak > _progress.bestStreak ? streak : _progress.bestStreak;
    _progress = _progress.copyWith(
      currentStreak: streak,
      bestStreak: best,
      lastActiveDate: today,
      dailyActivity: activity,
    );
  }

  Future<void> updateThemeMode(ThemeMode mode) async {
    _settings = _settings.copyWith(themeMode: mode);
    await _storage.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> updateDailyGoal(int goal) async {
    _settings = _settings.copyWith(dailyGoal: goal);
    _progress = _progress.copyWith(dailyGoal: goal);
    await _storage.saveSettings(_settings);
    await _storage.saveProgress(_progress);
    notifyListeners();
  }

  Future<void> updateHaptics(bool enabled) async {
    _settings = _settings.copyWith(hapticsEnabled: enabled);
    await _storage.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> updateFontScale(double scale) async {
    _settings = _settings.copyWith(fontScale: scale);
    await _storage.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> resetAllProgress() async {
    _progress = UserProgress(dailyGoal: _settings.dailyGoal);
    await _storage.saveProgress(_progress);
    notifyListeners();
  }
}
