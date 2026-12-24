import '../models/app_settings.dart';
import '../models/user_progress.dart';

class StorageService {
  Future<UserProgress> loadProgress() async => const UserProgress();
  Future<void> saveProgress(UserProgress progress) async {}
  Future<AppSettings> loadSettings() async => const AppSettings();
  Future<void> saveSettings(AppSettings settings) async {}
  Future<void> resetAll() async {}
}
