import 'package:http/http.dart' as http;

import 'api.dart';

class AuthApi {
  static Future<http.Response> login(String email, String password) async {
    return await Api.post('login', {'email': email, 'password': password});
  }

  static Future<http.Response> register(Map<String, dynamic> data) async {
    return await Api.post('register', data);
  }

  // Get current user info
  static Future<http.Response> getMe(id) async {
    return await Api.get('me/$id');
  }
}
