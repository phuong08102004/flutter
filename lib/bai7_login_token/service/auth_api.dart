import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/user.dart';

class AuthApi {
  final String baseUrl = 'https://dummyjson.com';

  // LOGIN
  Future<Map<String, dynamic>> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Login failed');
    }
  }

  // 👉 GET PROFILE
  Future<User> getProfile(String token) async {
    final res = await http.get(
      Uri.parse('$baseUrl/auth/me'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (res.statusCode == 200) {
      return User.fromJson(jsonDecode(res.body));
    } else {
      throw Exception('Get profile failed');
    }
  }
}
