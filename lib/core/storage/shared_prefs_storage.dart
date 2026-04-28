import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_proj/core/storage/local_storage.dart';



class SharedPrefsStorage implements LocalStorage {
  final SharedPreferences prefs;

  SharedPrefsStorage(this.prefs);

  @override
  Future<void> setBool(String key, bool value) {
    return prefs.setBool(key, value);
  }

  @override
  bool? getBool(String key) {
    return prefs.getBool(key);
  }
}
