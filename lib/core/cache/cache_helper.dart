
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {

  // --------- singleton pattern ------------
  static final CacheHelper _initance = CacheHelper._internal();
  CacheHelper._internal();
  factory CacheHelper() => _initance;

  // --------- storage instances ------------
  late SharedPreferences _sharedPreferences;


  // --------- initialization ------------
  Future<void> init() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }


  // --------- shared preferences methods ------------
  Future<void> saveData({required String key, required dynamic value}) async {
    if (value is String) {
      await _sharedPreferences.setString(key, value);
    } else if (value is bool) {
      await _sharedPreferences.setBool(key, value);
    } else if (value is int) {
      await _sharedPreferences.setInt(key, value);
    } else if (value is double) {
      await _sharedPreferences.setDouble(key, value);
    } else if (value is List<String>) {
      _sharedPreferences.setStringList(key, value);
    }
  }

  dynamic getData({required String key}) {
    return _sharedPreferences.get(key);
  }

  Future<bool> removeData({required String key}) async {
    return await _sharedPreferences.remove(key);
  }

  Future<bool> clearData() async {
    return await _sharedPreferences.clear();
  }
  
}
