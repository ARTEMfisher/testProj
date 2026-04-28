abstract class LocalStorage {
  Future<void> setBool(String key, bool value);
  bool? getBool(String key);
}