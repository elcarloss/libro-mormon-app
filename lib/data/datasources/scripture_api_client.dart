import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/app_constants.dart';

/// Excepciones específicas del API del Libro de Mormón.
class ScriptureApiException implements Exception {
  ScriptureApiException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => 'ScriptureApiException($statusCode): $message';
}

/// Cliente HTTP minimalista que consume el API REST del Libro de Mormón.
class ScriptureApiClient {
  ScriptureApiClient({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  Uri _u(String path) => Uri.parse('${AppConstants.apiBaseUrl}$path');

  Future<List<dynamic>> getOnePerBook() async {
    try {
      final res = await _client
          .get(_u('/api/one_per_book'))
          .timeout(Duration(seconds: AppConstants.receiveTimeout));
      if (res.statusCode != 200) {
        throw ScriptureApiException(
          'Error al obtener versículos (${res.statusCode})',
          statusCode: res.statusCode,
        );
      }
      final body = jsonDecode(res.body);
      if (body is List) return body;
      throw ScriptureApiException('Respuesta inesperada del API');
    } on TimeoutException {
      throw ScriptureApiException('Tiempo de espera agotado');
    } on FormatException catch (e) {
      throw ScriptureApiException('JSON inválido: ${e.message}');
    }
  }

  void dispose() => _client.close();
}