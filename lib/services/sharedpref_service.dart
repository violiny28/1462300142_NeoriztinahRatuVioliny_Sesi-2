import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  static const String keyLogin = 'isLogin';

  // SAVE LOGIN STATUS
  Future<void> setLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyLogin, value);
  }

  // GET LOGIN STATUS
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyLogin) ?? false;
  }

  // CLEAR SESSION (LOGOUT)
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
