import 'package:flutter/material.dart';
import 'package:my_app/models/user_model.dart';
import 'package:my_app/services/api_service.dart';
import 'package:my_app/services/local_storage.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  User? _user;
  User? get user => _user;

  bool _loading = false;
  bool get loading => _loading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// Load saved user from local storage (auto-login)
  Future<void> loadUser() async {
    _user = await LocalStorage.getUser();
    notifyListeners();
  }

  /// Login
  Future<bool> login(String email, String password) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _apiService.login(email, password);

      if (_user != null) {
        await LocalStorage.saveUser(_user!); // Save user locally
      }

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Register
  Future<bool> register(String name, String email, String password) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _apiService.register(name, email, password);

      if (_user != null) {
        await LocalStorage.saveUser(_user!); // Save user locally
      }

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Logout
  Future<void> logout() async {
    _user = null;
    await LocalStorage.clearUser();
    notifyListeners();
  }
}
