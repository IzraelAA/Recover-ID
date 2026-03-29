import 'dart:io';

import 'package:flutter/material.dart';
import 'package:recover_id/features/auth/data/datasources/register_remote_data_source.dart';
import 'package:recover_id/features/auth/data/models/register_request_model.dart';
import 'package:recover_id/features/auth/data/models/register_response_model.dart';

class RegisterNotifier extends ChangeNotifier {
  RegisterNotifier({RegisterRemoteDataSource? remoteDataSource})
    : _remoteDataSource = remoteDataSource ?? RegisterRemoteDataSource();

  final RegisterRemoteDataSource _remoteDataSource;

  bool _isLoading = false;
  String? _errorMessage;
  RegisterResponseModel? _response;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  RegisterResponseModel? get response => _response;

  Future<bool> register(RegisterRequestModel payload) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final RegisterResponseModel result = await _remoteDataSource.register(
        payload,
      );
      _response = result;
      return result.success;
    } on SocketException {
      _errorMessage = 'Tidak ada koneksi internet.';
      return false;
    } on RegisterRequestException catch (error) {
      _errorMessage = error.message;
      return false;
    } catch (_) {
      _errorMessage = 'Terjadi kesalahan. Coba lagi.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
