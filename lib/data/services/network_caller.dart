import 'dart:convert';

import 'package:http/http.dart' as http;

class NetworkCaller {
  static Future<Map<String, dynamic>> postRequest({
    required String url,
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      Map<String, String> headers = {
        'Content-Type': 'application/json',
      };

      if (token != null) {
        headers['token'] = token;
      }

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      return {
        'isSuccess': response.statusCode == 200,
        'statusCode': response.statusCode,
        'data': jsonDecode(response.body),
      };
    } catch (e) {
      return {
        'isSuccess': false,
        'data': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>> getRequest({
    required String url,
    String? token,
  }) async {
    try {
      Map<String, String> headers = {};

      if (token != null) {
        headers['token'] = token;
      }

      final response = await http.get(
        Uri.parse(url),
        headers: headers,
      );

      return {
        'isSuccess': response.statusCode == 200,
        'statusCode': response.statusCode,
        'data': jsonDecode(response.body),
      };
    } catch (e) {
      return {
        'isSuccess': false,
        'data': e.toString(),
      };
    }
  }
}