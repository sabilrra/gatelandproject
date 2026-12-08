// ambil & update data profil ke api terus disimpen ke session lokal
import '../../../services/api_service.dart';
import '../../../data/dummy_data.dart';

class ProfileRepository {
  final ApiService _apiService;
  final DummyDataStore _dataStore;

  ProfileRepository({
    ApiService? apiService,
    DummyDataStore? dataStore,
  })  : _apiService = apiService ?? ApiService(),
        _dataStore = dataStore ?? DummyDataStore();

  bool get isLoggedIn => _apiService.isLoggedIn;

  Future<void> logout() async {
    await _apiService.logout();
    _dataStore.currentUser = null;
  }

  Future<Map<String, dynamic>?> getProfile() async {
    try {
      final res = await _apiService.getMe();
      if (res != null) {
        _dataStore.syncFromBackendUser(res);
      }
      return res;
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> fields) async {
    final res = await _apiService.updateProfile(fields);
    final userMap = res['data'] as Map<String, dynamic>?;
    if (userMap != null) {
      _dataStore.syncFromBackendUser(userMap);
    }
    return res;
  }
}
