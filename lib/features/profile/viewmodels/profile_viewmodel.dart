// ngurus state liat & edit profil warga biar nyambung ke db
import 'package:flutter/material.dart';
import '../repositories/profile_repository.dart';
import '../../../data/dummy_data.dart';
import '../../../services/api_service.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileRepository _repository;
  final DummyDataStore _dataStore;

  ProfileViewModel({
    ProfileRepository? repository,
    DummyDataStore? dataStore,
  })  : _repository = repository ?? ProfileRepository(),
        _dataStore = dataStore ?? DummyDataStore();

  bool _isLoading = false;
  String? _errorMessage;
  Map<String, String> _fieldErrors = {};

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _repository.isLoggedIn;
  String? get errorMessage => _errorMessage;
  Map<String, String> get fieldErrors => _fieldErrors;
  UserProfile get profile => _dataStore.profile;
  UserData get activeUser => _dataStore.activeUser;

  Future<void> logout() async {
    await _repository.logout();
    notifyListeners();
  }

  Future<Map<String, dynamic>?> refreshAndGetProfile() {
    return _repository.getProfile();
  }

  Future<Map<String, dynamic>> updateProfileRaw(Map<String, dynamic> fields) {
    return _repository.updateProfile(fields);
  }

  Future<void> loadProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _repository.getProfile();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> fields) async {
    _isLoading = true;
    _errorMessage = null;
    _fieldErrors = {};
    notifyListeners();

    try {
      await _repository.updateProfile(fields);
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
