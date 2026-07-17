import 'dart:convert';
import 'package:http/http.dart' as http;

import '/helper/constants.dart';

class Api {
  static Future<http.Response> get(String endpoint, {headers}) async {
    return await http.get(Uri.parse('$kApiUrl/$endpoint'), headers: headers);
  }

  static Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    return await http.post(
      Uri.parse('$kApiUrl/$endpoint'),
      body: jsonEncode(data),
      headers: {'Content-Type': 'application/json'},
    );
  }

  static Future<http.Response> update({
    required String endpoint,
    required int id,
    required Map<String, dynamic> data,
  }) async {
    return await http.put(
      Uri.parse('$kApiUrl/$endpoint/$id'),
      body: jsonEncode(data),
      headers: {'Content-Type': 'application/json'},
    );
  }
}
