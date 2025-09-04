import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_app/models/user_model.dart';

class LocalStorage {
  static const String _userKey = "user_data";

  /// Save user data to local storage
  static Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  /// Load user data from local storage
  static Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);

    if (userJson == null) return null;
    return User.fromJson(jsonDecode(userJson));
  }

  /// Remove user data (logout)
  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}
