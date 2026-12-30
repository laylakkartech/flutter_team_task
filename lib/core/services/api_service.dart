import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../errors/app_exception.dart';
import '../errors/error_handler.dart';

class ApiService {
  final http.Client _client;
  final Duration timeout;

  ApiService({http.Client? client, this.timeout = const Duration(seconds: 30)})
    : _client = client ?? http.Client();

  Future<dynamic> get({
    required String baseUrl,
    required String endpoint,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _request(
      method: 'GET',
      baseUrl: baseUrl,
      endpoint: endpoint,
      queryParameters: queryParameters,
      headers: headers,
    );
  }

  Future<dynamic> postFormData({
    required String baseUrl,
    required String endpoint,
    required Map<String, String> fields,
    List<http.MultipartFile>? files,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(baseUrl, endpoint, queryParameters);

      final request = http.MultipartRequest('POST', uri);

      request.headers.addAll({'Accept': 'application/json', ...?headers});

      request.fields.addAll(fields);

      if (files != null) {
        request.files.addAll(files);
      }

      final streamedResponse = await _client.send(request).timeout(timeout);

      final response = await http.Response.fromStream(
        streamedResponse,
      ).timeout(timeout);

      return _handleResponse(response);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }
  Future<dynamic> put({
    required String baseUrl,
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(baseUrl, endpoint, queryParameters);

      final request = http.Request('PUT', uri);

      request.headers.addAll({
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        ...?headers,
      });

      if (body != null) {
        request.body = jsonEncode(body);
      }

      final streamedResponse = await _client.send(request).timeout(timeout);

      final response = await http.Response.fromStream(
        streamedResponse,
      ).timeout(timeout);

      return _handleResponse(response);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Future<dynamic> _request({
    required String method,
    required String baseUrl,
    required String endpoint,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = _buildUri(baseUrl, endpoint, queryParameters);

      final request = http.Request(method, uri);

      request.headers.addAll({'Accept': 'application/json', ...?headers});

      final streamedResponse = await _client.send(request).timeout(timeout);

      final response = await http.Response.fromStream(
        streamedResponse,
      ).timeout(timeout);

      return _handleResponse(response);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Uri _buildUri(
    String baseUrl,
    String endpoint,
    Map<String, String>? queryParameters,
  ) {
    final uri = Uri.parse(baseUrl).resolve(endpoint);

    if (queryParameters == null || queryParameters.isEmpty) {
      return uri;
    }

    return uri.replace(
      queryParameters: {...uri.queryParameters, ...queryParameters},
    );
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ErrorHandler.fromResponse(response);
    }

    if (response.statusCode == 204 || response.body.trim().isEmpty) {
      return null;
    }

    try {
      return jsonDecode(response.body);
    } on FormatException {
      throw const ParsingException();
    }
  }

  void close() {
    _client.close();
  }
}
