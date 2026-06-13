import 'package:shared_preferences/shared_preferences.dart';

class AuthUtility {
  static const String accessToken = 'token';

  static Future<void> saveToken(String token) async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(accessToken, token);
  }

  static Future<String?> getToken() async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    return prefs.getString(accessToken);
  }

  static Future<void> clearToken() async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.clear();
  }
}