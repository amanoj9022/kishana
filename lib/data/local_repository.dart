import 'package:hive/hive.dart';
import '../models/app_models.dart';

/// Local data source using Hive for offline-first storage
class LocalRepository {
  static const String _userBoxName = 'user_box';
  static const String _scanBoxName = 'scan_history_box';
  static const String _settingsBoxName = 'settings_box';

  /// Save user profile locally
  Future<void> saveUser(UserModel user) async {
    final box = await Hive.openBox(_userBoxName);
    await box.put('current_user', user.toJson());
  }

  /// Get cached user profile
  Future<UserModel?> getUser() async {
    final box = await Hive.openBox(_userBoxName);
    final data = box.get('current_user');
    if (data != null) {
      return UserModel.fromJson(Map<String, dynamic>.from(data as Map));
    }
    return null;
  }

  /// Save scan result
  Future<void> saveScanResult(ScanResultModel scan) async {
    final box = await Hive.openBox(_scanBoxName);
    final history = await getScanHistory();
    history.insert(0, scan);
    await box.put('history', history.map((s) => s.toJson()).toList());
  }

  /// Get scan history
  Future<List<ScanResultModel>> getScanHistory() async {
    final box = await Hive.openBox(_scanBoxName);
    final data = box.get('history', defaultValue: []);
    if (data is List) {
      return data
          .map((e) => ScanResultModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    return [];
  }

  /// Save app settings
  Future<void> saveSetting(String key, dynamic value) async {
    final box = await Hive.openBox(_settingsBoxName);
    await box.put(key, value);
  }

  /// Get app setting
  Future<T?> getSetting<T>(String key) async {
    final box = await Hive.openBox(_settingsBoxName);
    return box.get(key) as T?;
  }

  /// Check if onboarding is complete
  Future<bool> isOnboardingComplete() async {
    return await getSetting<bool>('onboarding_complete') ?? false;
  }

  /// Mark onboarding as complete
  Future<void> completeOnboarding() async {
    await saveSetting('onboarding_complete', true);
  }

  /// Get selected language
  Future<String> getLanguage() async {
    return await getSetting<String>('language') ?? 'en';
  }

  /// Set language
  Future<void> setLanguage(String languageCode) async {
    await saveSetting('language', languageCode);
  }

  /// Clear all local data
  Future<void> clearAll() async {
    await Hive.deleteBoxFromDisk(_userBoxName);
    await Hive.deleteBoxFromDisk(_scanBoxName);
  }
}
