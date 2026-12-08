// ngurus state loading, mata password, sm pesan eror pas warga login
import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';
import '../../../services/api_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  LoginViewModel({AuthRepository? repository})
      : _repository = repository ?? AuthRepository();

  bool _isLoading = false;
  bool _isObscurePassword = true;
  String? _errorMessage;
  Map<String, String> _fieldErrors = {};

  bool get isLoading => _isLoading;
  bool get isObscurePassword => _isObscurePassword;
  String? get errorMessage => _errorMessage;
  Map<String, String> get fieldErrors => _fieldErrors;

  void togglePasswordVisibility() {
    _isObscurePassword = !_isObscurePassword;
    notifyListeners();
  }

  void clearErrors() {
    _errorMessage = null;
    _fieldErrors = {};
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    _fieldErrors = {};
    notifyListeners();

    try {
      await _repository.login(email.trim(), password);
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
