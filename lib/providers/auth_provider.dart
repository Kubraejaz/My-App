import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/constants/api_endpoints.dart';
import 'package:my_app/models/user_model.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> register(String name, String email, String password) async {
    _setLoading(true);
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.register),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': name, 'email': email, 'password': password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        _errorMessage = null; // success
      } else {
        _errorMessage = data['message'] ?? "Registration failed";
      }
    } catch (e) {
      _errorMessage = "Something went wrong: $e";
    }
    _setLoading(false);
  }

  Future<void> login(String email, String password) async {
    _setLoading(true);
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['user'] != null) {
        _user = UserModel.fromJson(data['user']);
        _errorMessage = null;
      } else {
        // ✅ Proper error handling for email/password
        if (data['message'] != null) {
          _errorMessage = data['message'];
        } else if (response.statusCode == 404) {
          _errorMessage = "This email is not registered";
        } else if (response.statusCode == 401) {
          _errorMessage = "Invalid password";
        } else {
          _errorMessage = "Invalid email or password";
        }
      }
    } catch (e) {
      _errorMessage = "Something went wrong: $e";
    }
    _setLoading(false);
  }

  Future<void> logout() async {
    _user = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
