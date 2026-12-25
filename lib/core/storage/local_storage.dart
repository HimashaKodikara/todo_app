import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper, so features don't depend on SharedPreferences directly.
class LocalStorage {
  const LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  String? readString(String key) => _prefs.getString(key);

  Future<void> writeString(String key, String value) async {
    await _prefs.setString(key, value);
  }
}

/// Overridden in main.dart, once SharedPreferences has loaded.
final localStorageProvider = Provider<LocalStorage>(
  (ref) => throw UnimplementedError('Override localStorageProvider in main()'),
);
