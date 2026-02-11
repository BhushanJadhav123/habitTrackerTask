import 'package:shared_preferences/shared_preferences.dart';

class AppPreference {
  AppPreference._internal();

  static final AppPreference _instance = AppPreference._internal();
  static SharedPreferences? _prefs;

  static AppPreference get instance => _instance;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Store bool only
  Future<void> setBool(String key, bool value) async {
    try{
      await _prefs?.setBool(key, value);
    }catch(e){
      print("error: $e");
    }
  }

  bool getBool(String key, {bool defaultValue = true}) {
    return _prefs?.getBool(key) ?? defaultValue;
  }

  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  Future<void> clear() async {
    await _prefs?.clear();
  }
}
