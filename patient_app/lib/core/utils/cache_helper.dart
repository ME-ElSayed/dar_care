import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Convenience wrapper for non-sensitive preferences ([SharedPreferences]) and
/// sensitive secrets/tokens ([FlutterSecureStorage]).
///
/// Never store passwords, medical records, prescription payloads, or private
/// messages in unencrypted [SharedPreferences].
final class CacheHelper {
  CacheHelper({
    FlutterSecureStorage? secureStorage,
    Future<SharedPreferences> Function()? preferencesProvider,
  }) : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
       _preferencesProvider =
           preferencesProvider ?? SharedPreferences.getInstance;

  final FlutterSecureStorage _secureStorage;
  final Future<SharedPreferences> Function() _preferencesProvider;

  // ---------------------------------------------------------------------------
  // SharedPreferences (non-sensitive UI/device preferences only)
  // ---------------------------------------------------------------------------

  /// Persists a supported primitive or `List<String>` value, or removes [key]
  /// when [value] is `null`.
  Future<bool> setData(String key, Object? value) async {
    final prefs = await _preferencesProvider();

    if (value == null) {
      return prefs.remove(key);
    }
    if (value is String) {
      return prefs.setString(key, value);
    }
    if (value is int) {
      return prefs.setInt(key, value);
    }
    if (value is double) {
      return prefs.setDouble(key, value);
    }
    if (value is bool) {
      return prefs.setBool(key, value);
    }
    if (value is List<String>) {
      return prefs.setStringList(key, value);
    }

    throw ArgumentError.value(
      value,
      'value',
      'Unsupported SharedPreferences value type.',
    );
  }

  /// Reads a [bool] preference, returning [defaultValue] when absent.
  Future<bool> getBool(String key, {bool defaultValue = false}) async {
    final prefs = await _preferencesProvider();
    return prefs.getBool(key) ?? defaultValue;
  }

  /// Reads an [int] preference, returning [defaultValue] when absent.
  Future<int> getInt(String key, {int defaultValue = 0}) async {
    final prefs = await _preferencesProvider();
    return prefs.getInt(key) ?? defaultValue;
  }

  /// Reads a [double] preference, returning [defaultValue] when absent.
  Future<double> getDouble(String key, {double defaultValue = 0.0}) async {
    final prefs = await _preferencesProvider();
    return prefs.getDouble(key) ?? defaultValue;
  }

  /// Reads a [String] preference, returning [defaultValue] when absent.
  Future<String> getString(String key, {String defaultValue = ''}) async {
    final prefs = await _preferencesProvider();
    return prefs.getString(key) ?? defaultValue;
  }

  /// Reads a `List<String>` preference, returning [defaultValue] when absent.
  Future<List<String>> getStringList(
    String key, {
    List<String> defaultValue = const <String>[],
  }) async {
    final prefs = await _preferencesProvider();
    return prefs.getStringList(key) ?? defaultValue;
  }

  /// Removes a single non-sensitive preference entry.
  Future<bool> removeData(String key) async {
    final prefs = await _preferencesProvider();
    return prefs.remove(key);
  }

  /// Clears all keys from [SharedPreferences].
  Future<bool> clearAllData() async {
    final prefs = await _preferencesProvider();
    return prefs.clear();
  }

  // ---------------------------------------------------------------------------
  // FlutterSecureStorage (tokens, encryption keys, and sensitive values)
  // ---------------------------------------------------------------------------

  /// Stores a sensitive value in encrypted platform secure storage.
  Future<void> setSecuredString(String key, String value) {
    return _secureStorage.write(key: key, value: value);
  }

  /// Reads a sensitive value, returning [defaultValue] when absent.
  Future<String> getSecuredString(
    String key, {
    String defaultValue = '',
  }) async {
    return await _secureStorage.read(key: key) ?? defaultValue;
  }

  /// Removes one key from encrypted platform secure storage.
  Future<void> removeSecuredData(String key) {
    return _secureStorage.delete(key: key);
  }

  /// Deletes all keys stored by this secure-storage instance.
  ///
  /// Use carefully: this clears all secure storage entries for the app, not only
  /// authentication tokens.
  Future<void> clearAllSecuredData() {
    return _secureStorage.deleteAll();
  }
}
