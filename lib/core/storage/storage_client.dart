import 'package:shared_preferences/shared_preferences.dart';

abstract class StorageClient {
  Future<String?> getString(String key);
  Future<bool> setString(String key, String value);
  Future<List<String>?> getStringList(String key);
  Future<bool> setStringList(String key, List<String> value);
  Future<bool> remove(String key);
  Future<bool> clear();
}

class SharedPreferencesStorageClient implements StorageClient {
  final SharedPreferences sharedPreferences;

  SharedPreferencesStorageClient(this.sharedPreferences);

  @override
  Future<String?> getString(String key) async {
    return sharedPreferences.getString(key);
  }

  @override
  Future<bool> setString(String key, String value) async {
    return sharedPreferences.setString(key, value);
  }

  @override
  Future<List<String>?> getStringList(String key) async {
    return sharedPreferences.getStringList(key);
  }

  @override
  Future<bool> setStringList(String key, List<String> value) async {
    return sharedPreferences.setStringList(key, value);
  }

  @override
  Future<bool> remove(String key) async {
    return sharedPreferences.remove(key);
  }

  @override
  Future<bool> clear() async {
    return sharedPreferences.clear();
  }
}
