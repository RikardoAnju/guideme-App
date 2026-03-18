import 'dart:convert';
import 'package:flutter/foundation.dart'; // Untuk debugPrint
import 'package:http/http.dart' as http;

class ApiClient {
  static final http.Client _client = http.Client();
  static const String _baseUrl = "https://guidee-pi-rikardoanju9587-7dc1n4x1.leapcell.dev/api/v1";
  static Map<String, String> _getHeaders(String? token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'User-Agent': 'GuideMe/1.0 (Android)',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  static Uri _getUri(String endpoint) {
    final path = endpoint.startsWith('/') ? endpoint : '/$endpoint';
    return Uri.parse('$_baseUrl$path');
  }

  // --- RE-ADDED: buildUri ---
  static Uri buildUri(String endpoint) => _getUri(endpoint);

  // --- LOGGER HELPERS ---
  static void _logRequest(String method, Uri uri, dynamic body) {
    debugPrint('--------------------------');
    debugPrint('🚀 [$method] URL: $uri');
    if (body != null) {
      debugPrint('📦 Payload: ${body is String ? body : jsonEncode(body)}');
    }
  }

  static void _logResponse(http.Response response) {
    debugPrint('✅ [RESPONSE] Status: ${response.statusCode}');
    debugPrint('📑 Body: ${response.body}');
    debugPrint('--------------------------');
  }

  // --- HTTP METHODS ---

  static Future<http.Response> get(String endpoint, {String? token}) async {
    final uri = _getUri(endpoint);
    _logRequest('GET', uri, null);
    final response = await _client.get(uri, headers: _getHeaders(token));
    _logResponse(response);
    return response;
  }

  static Future<http.Response> post(String endpoint, {dynamic body, String? token}) async {
    final uri = _getUri(endpoint);
    _logRequest('POST', uri, body);
    final response = await _client.post(
      uri,
      headers: _getHeaders(token),
      body: body is String ? body : jsonEncode(body),
    );
    _logResponse(response);
    return response;
  }

  static Future<http.Response> put(String endpoint, {dynamic body, String? token}) async {
    final uri = _getUri(endpoint);
    _logRequest('PUT', uri, body);
    final response = await _client.put(
      uri,
      headers: _getHeaders(token),
      body: body is String ? body : jsonEncode(body),
    );
    _logResponse(response);
    return response;
  }

  static Future<http.Response> patch(String endpoint, {dynamic body, String? token}) async {
    final uri = _getUri(endpoint);
    _logRequest('PATCH', uri, body);
    final response = await _client.patch(
      uri,
      headers: _getHeaders(token),
      body: body is String ? body : jsonEncode(body),
    );
    _logResponse(response);
    return response;
  }

  static Future<http.Response> delete(String endpoint, {String? token}) async {
    final uri = _getUri(endpoint);
    _logRequest('DELETE', uri, null);
    final response = await _client.delete(uri, headers: _getHeaders(token));
    _logResponse(response);
    return response;
  }
}
