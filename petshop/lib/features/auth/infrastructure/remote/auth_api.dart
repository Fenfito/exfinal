import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:petshop/core/api_config.dart';

/// Thrown when the server rejects the credentials.
class InvalidCredentialsException implements Exception {}

class AuthApi {
  /// Returns the auth token (empty string if the API does not send one).
  Future<String> login(String email, String password) async {
    final Uri uri = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.loginPath}');

    final http.Response response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == HttpStatus.ok ||
        response.statusCode == HttpStatus.created) {
      final dynamic json = jsonDecode(response.body);
      if (json is Map<String, dynamic>) {
        final dynamic token =
            json['token'] ?? json['accessToken'] ?? json['access_token'];
        return token?.toString() ?? '';
      }
      return '';
    }

    if (response.statusCode == HttpStatus.unauthorized ||
        response.statusCode == HttpStatus.badRequest ||
        response.statusCode == HttpStatus.forbidden ||
        response.statusCode == HttpStatus.notFound) {
      throw InvalidCredentialsException();
    }

    throw Exception('Login failed (${response.statusCode})');
  }
}
