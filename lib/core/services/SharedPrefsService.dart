import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  SharedPrefsService._(); // prevent instantiation

  static late SharedPreferences _prefs;

  /// Call this once in main() before runApp()
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Keys
  static const _keyOnboardingCompleted = 'onboarding_completed';
  static const _keyIsLoggedIn = 'is_logged_in';
  static const _keyUserId = 'user_id';
  static const _keyUserRole = 'user_role';
  static const _keyThemeMode = 'theme_mode';
  static const _keyHasRestaurantRegistered = 'has_restaurant_registered';

  // ---------- Onboarding ----------
  static Future<void> setOnboardingCompleted() =>
      _prefs.setBool(_keyOnboardingCompleted, true);

  static bool get isOnboardingCompleted =>
      _prefs.getBool(_keyOnboardingCompleted) ?? false;

  // ---------- Auth / session ----------
  static Future<void> setLoggedIn({
    required String userId,
    required String role,
  }) async {
    await _prefs.setBool(_keyIsLoggedIn, true);
    await _prefs.setString(_keyUserId, userId);
    await _prefs.setString(_keyUserRole, role);
  }

  static Future<void> logout() async {
    await _prefs.setBool(_keyIsLoggedIn, false);
    await _prefs.remove(_keyUserId);
    await _prefs.remove(_keyUserRole);
  }

  // ---------- Restaurant Registration ----------
  static Future<void> setRestaurantRegistered(bool value) =>
      _prefs.setBool(_keyHasRestaurantRegistered, value);

  static bool get hasRestaurantRegistered =>
      _prefs.getBool(_keyHasRestaurantRegistered) ?? false;

  static Future<void> clearRestaurantRegistration() =>
      _prefs.remove(_keyHasRestaurantRegistered);

  static bool get isLoggedIn => _prefs.getBool(_keyIsLoggedIn) ?? false;

  static String? get userId => _prefs.getString(_keyUserId);

  static String? get userRole => _prefs.getString(_keyUserRole);

  // ---------- Theme ----------
  static Future<void> setThemeMode(String mode) =>
      _prefs.setString(_keyThemeMode, mode);

  static String? get themeMode => _prefs.getString(_keyThemeMode);

  // ---------- Utility ----------
  static Future<void> clearAll() => _prefs.clear();
}
