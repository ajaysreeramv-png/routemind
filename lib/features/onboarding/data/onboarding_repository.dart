import 'package:shared_preferences/shared_preferences.dart';

/// Thrown when the onboarding flag cannot be written to device storage.
class OnboardingStorageException implements Exception {
  const OnboardingStorageException(this.message);

  final String message;

  @override
  String toString() => 'OnboardingStorageException: $message';
}

/// Stores whether the user has finished onboarding on this device.
class OnboardingRepository {
  const OnboardingRepository();

  /// Preference key. The "_v1" suffix lets us reset onboarding in a future version.
  static const String completedKey = 'onboarding_completed_v1';

  Future<bool> isCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(completedKey) ?? false;
  }

  Future<void> markCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setBool(completedKey, true);
    if (!saved) {
      throw const OnboardingStorageException(
        'The onboarding flag could not be saved.',
      );
    }
  }
}
