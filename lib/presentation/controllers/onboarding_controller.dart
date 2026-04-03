import 'package:flutter/material.dart';

import '../../data/local/local_storage_service.dart';

class OnboardingController extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();

  bool initialized = false;
  bool isCompleted = false;

  Future<void> initialize() async {
    isCompleted = await _storage.isOnboardingDone();
    initialized = true;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    await _storage.setOnboardingDone(true);
    isCompleted = true;
    notifyListeners();
  }
}
