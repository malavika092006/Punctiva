import 'package:flutter/material.dart';

import '../models/app_settings.dart';
import '../models/user_progress.dart';
import '../services/storage_service.dart';

class PunctivaController extends ChangeNotifier {
  PunctivaController({StorageService? storage})
      : _storage = storage ?? StorageService();

  final StorageService _storage;
  UserProgress _progress = const UserProgress();
  AppSettings _settings = const AppSettings();

  UserProgress get progress => _progress;
  AppSettings get settings => _settings;

  Future<void> init() async {
    _progress = await _storage.loadProgress();
    _settings = await _storage.loadSettings();
    notifyListeners();
  }
}
