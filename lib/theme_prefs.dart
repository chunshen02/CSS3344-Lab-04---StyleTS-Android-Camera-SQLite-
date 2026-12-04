// Remembers the Light / Dark choice between app starts.
//
// FlutterSecureStorage keeps key-value pairs encrypted. On Android the
// encryption key lives in the Android Keystore, so the saved value cannot
// be read by other apps or by copying the app's files off the phone.
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  ThemePrefs._();

  static const _storage = FlutterSecureStorage();

  /// The key of the saved value: 'dark' or 'light'.
  static const _key = 'app_theme_mode';

  /// true = dark, false = light. Nothing saved yet means dark,
  /// the original StyleTS look.
  static Future<bool> loadThemeMode() async {
    try {
      return await _storage.read(key: _key) != 'light';
    } on Exception catch (e) {
      // Never stop the app from starting because of a theme setting.
      debugPrint('Could not read the theme mode: $e');
      return true;
    }
  }

  /// Saves [isDarkMode] as 'dark' or 'light'.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
    } on Exception catch (e) {
      debugPrint('Could not save the theme mode: $e');
    }
  }
}
