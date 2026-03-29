import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recover_id/features/auth/data/models/register_request_model.dart';
import 'package:recover_id/features/auth/data/models/register_response_model.dart';

class RegisterRemoteDataSource {
  RegisterRemoteDataSource({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  static const String _registerUrl =
      'https://recover.peken.cyou/api/v1/auth/register';

  Future<RegisterResponseModel> register(RegisterRequestModel payload) async {
    final response = await _client.post(
      Uri.parse(_registerUrl),
      headers: const {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(payload.toJson()),
    );

    final Map<String, dynamic> body = _tryDecodeJson(response.body);
    final RegisterResponseModel result = RegisterResponseModel.fromJson(body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return result;
    }

    throw RegisterRequestException(
      result.message.isNotEmpty
          ? result.message
          : 'Register gagal dengan status ${response.statusCode}.',
    );
  }

  Map<String, dynamic> _tryDecodeJson(String raw) {
    try {
      final dynamic decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } catch (_) {
      return {};
    }
  }
}

class RegisterRequestException implements Exception {
  RegisterRequestException(this.message);

  final String message;

  @override
  String toString() => message;
}
