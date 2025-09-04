import 'package:flutter/material.dart';
import 'package:my_app/models/user_model.dart';
import 'package:my_app/services/local_storage.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _loading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get loading => _loading;
  String? get errorMessage => _errorMessage;

  // Register (fake API call for demo)
  Future<bool> register(String name, String email, String password) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2)); // simulate network

    try {
      _user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        token: "fake_register_token",
      );

      await LocalStorage.saveUser(_user!.id, _user!.name, _user!.email, _user!.token);

      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _loading = false;
      _errorMessage = "Signup failed";
      notifyListeners();
      return false;
    }
  }

  // Login (fake API call for demo)
  Future<bool> login(String email, String password) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    try {
      _user = User(
        id: "1",
        name: "Demo User",
        email: email,
        token: "fake_login_token",
      );

      await LocalStorage.saveUser(_user!.id, _user!.name, _user!.email, _user!.token);

      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _loading = false;
      _errorMessage = "Login failed";
      notifyListeners();
      return false;
    }
  }

  // Load from storage
  Future<void> loadUserFromStorage() async {
    final data = await LocalStorage.getUser();
    if (data["id"] != null && data["token"] != null) {
      _user = User(
        id: data["id"]!,
        name: data["name"] ?? "",
        email: data["email"] ?? "",
        token: data["token"]!,
      );
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    _user = null;
    await LocalStorage.clearUser();
    notifyListeners();
  }
}
