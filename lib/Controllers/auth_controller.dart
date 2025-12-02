import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  static const String _loginKey = "isLoggedIn";
  static const String _usernameKey = "user_username";
  static const String _passwordKey = "user_password";

  Future<void> register(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, username);
    await prefs.setString(_passwordKey, password);
    await prefs.setBool(_loginKey, false);
  }

  Future<bool> hasCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString(_usernameKey);
    final password = prefs.getString(_passwordKey);
    return (username != null && username.isNotEmpty) &&
        (password != null && password.isNotEmpty);
  }

  Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final storedUsername = prefs.getString(_usernameKey);
    final storedPassword = prefs.getString(_passwordKey);

    final isValid =
        username == storedUsername && password == storedPassword;

    if (isValid) {
      await prefs.setBool(_loginKey, true);
    }

    return isValid;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loginKey) ?? false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, false);
  }
}
