import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<dynamic>> getUsers() => _get('/users');
  static Future<List<dynamic>> getPosts() => _get('/posts');

  static Future<List<dynamic>> _get(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl$path'))
        .timeout(const Duration(seconds: 15));

    // Activity 4.2 debug statements
    debugPrint('GET $path -> ${response.statusCode}');
    debugPrint(response.body);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('API Error: ${response.statusCode}');
  }
}
