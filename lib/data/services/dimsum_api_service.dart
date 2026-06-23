import 'dart:convert';
import 'package:http/http.dart' as http;

/// Service class responsible for making network requests to the Dimsum API.
class DimsumApiService {
  final http.Client _client;
  static const String baseUrl = 'https://server-dimsum-438647331242.asia-southeast2.run.app';

  DimsumApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Fetches raw JSON list of dimsum from the server.
  Future<List<Map<String, dynamic>>> fetchDimsumRaw() async {
    final uri = Uri.parse('$baseUrl/api/dimsum');
    try {
      final response = await _client.get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded is List) {
          return decoded.cast<Map<String, dynamic>>();
        } else {
          throw FormatException('Unexpected JSON structure: Expected a List but got ${decoded.runtimeType}');
        }
      } else {
        throw HttpException('Server responded with status code ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}

/// Custom exception for HTTP errors.
class HttpException implements Exception {
  final String message;
  const HttpException(this.message);

  @override
  String toString() => message;
}
