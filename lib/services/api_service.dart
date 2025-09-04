import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_app/constants/api_endpoints.dart';
import 'package:my_app/models/user_model.dart';

class ApiService {
  Future<User> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse(ApiEndpoints.register),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      return User.fromJson(data['user']); // ✅ parse user
    } else {
      // 👇 handle validation error messages from Laravel
      if (data['errors'] != null) {
        final errors = data['errors'] as Map<String, dynamic>;
        final firstError = errors.values.first[0]; // get first error message
        throw Exception(firstError);
      }
      throw Exception(data['message'] ?? 'Signup failed');
    }
  }

  Future<User> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(ApiEndpoints.login),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      return User.fromJson(data['user']); // ✅ parse user
    } else {
      if (data['errors'] != null) {
        final errors = data['errors'] as Map<String, dynamic>;
        final firstError = errors.values.first[0];
        throw Exception(firstError);
      }
      throw Exception(data['message'] ?? 'Login failed');
    }
  }
}
