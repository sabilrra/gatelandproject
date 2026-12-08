// ngurus kirim & verifikasi kode otp lupa password biar ga langsung manggil api di screen
import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';

class OtpViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  OtpViewModel({AuthRepository? repository})
      : _repository = repository ?? AuthRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<Map<String, dynamic>> sendOtp(
    String target, {
    String method = 'email',
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await _repository.sendOtp(target, method: method);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await _repository.verifyOtp(
        email: email,
        code: code,
        newPassword: newPassword,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
