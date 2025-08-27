import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';

class ApiService extends GetxService {
  final _client = http.Client();
  final String baseUrl = 'https://your-api-url.com/api';

  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('API Error: ${response.statusCode}');
    }
  }
}
