import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static SharedPreferences? pref;
  static String test = "";

  static Future<void> init() async {
    test = "x";
    pref = await SharedPreferences.getInstance();
  }

  static void hasBeenInitialized() {
    assert(
      pref != null,
      "You need to initialize shared preferences",
    );
  }

  static Future<void> setString(String key, String value) async {
    hasBeenInitialized();
    await pref!.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    hasBeenInitialized();
    return pref!.getString(key);
  }

  static Future<void> setBool(String key, bool value) async {
    hasBeenInitialized();
    await pref!.setBool(key, value);
  }

  static Future<bool?> getBool(String key) async {
    hasBeenInitialized();
    return pref!.getBool(key);
  }

  static Future<void> setInt(String key, int value) async {
    hasBeenInitialized();
    await pref!.setInt(key, value);
  }

  static Future<int?> getInt(String key) async {
    hasBeenInitialized();
    return pref!.getInt(key);
  }

  static Future<void> setDouble(String key, double value) async {
    hasBeenInitialized();
    await pref!.setDouble(key, value);
  }

  static Future<double?> getDouble(String key) async {
    hasBeenInitialized();
    return pref!.getDouble(key);
  }

  static Future<void> setStringList(
    String key,
    List<String> value,
  ) async {
    hasBeenInitialized();
    await pref!.setStringList(key, value);
  }

  static Future<List<String>?> getStringList(String key) async {
    hasBeenInitialized();
    return pref!.getStringList(key);
  }

  static Future<void> remove(String key) async {
    hasBeenInitialized();
    await pref!.remove(key);
  }

  static Future<void> clear() async {
    hasBeenInitialized();
    await pref!.clear();
  }

  static Future<bool> containsKey(String key) async {
    hasBeenInitialized();
    return pref!.containsKey(key);
  }
}
