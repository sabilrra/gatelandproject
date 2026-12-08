import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';
import '../../../services/api_service.dart';
export '../../../services/api_service.dart' show ApiException;

class RegisterViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  RegisterViewModel({AuthRepository? repository})
      : _repository = repository ?? AuthRepository();

  bool _isLoading = false;
  bool _isObscurePassword = true;
  bool _isObscureConfirmPassword = true;
  String? _errorMessage;
  Map<String, String> _fieldErrors = {};

  bool get isLoading => _isLoading;
  bool get isObscurePassword => _isObscurePassword;
  bool get isObscureConfirmPassword => _isObscureConfirmPassword;
  String? get errorMessage => _errorMessage;
  Map<String, String> get fieldErrors => _fieldErrors;

  void togglePasswordVisibility() {
    _isObscurePassword = !_isObscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _isObscureConfirmPassword = !_isObscureConfirmPassword;
    notifyListeners();
  }

  void clearErrors() {
    _errorMessage = null;
    _fieldErrors = {};
    notifyListeners();
  }

  Future<Map<String, dynamic>> registerRaw({
    required String name,
    required String email,
    required String password,
    String? address,
    String? whatsapp,
  }) {
    return _repository.register(
      name: name,
      email: email,
      password: password,
      address: address,
      whatsapp: whatsapp,
    );
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String address,
    required String whatsapp,
    String? nik,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _fieldErrors = {};
    notifyListeners();

    try {
      await _repository.register(
        name: name.trim(),
        email: email.trim(),
        password: password,
        address: address.trim(),
        whatsapp: whatsapp.trim(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _isLoading = false;
      _errorMessage = e.message;
      _fieldErrors = e.fieldErrors;
      notifyListeners();
      return false;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}
