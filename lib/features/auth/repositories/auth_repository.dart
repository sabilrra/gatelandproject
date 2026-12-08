// jalur data login/register: nembak backend dulu, kalo mati baru pake data lokal
import '../../../services/api_service.dart';
import '../../../data/dummy_data.dart';
import '../models/user_model.dart';

class AuthRepository {
  final ApiService _apiService;
  final DummyDataStore _dataStore;

  AuthRepository({
    ApiService? apiService,
    DummyDataStore? dataStore,
  })  : _apiService = apiService ?? ApiService(),
        _dataStore = dataStore ?? DummyDataStore();

  bool get isLoggedIn => _apiService.isLoggedIn;
  UserModel? get currentUser => _apiService.currentUser != null
      ? UserModel.fromJson(_apiService.currentUser!)
      : null;

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _apiService.login(email, password);
      final userMap = response['data']?['user'] as Map<String, dynamic>?;
      if (userMap != null) {
        _dataStore.syncFromBackendUser(userMap, password: password);
      }
      return response;
    } catch (e) {
      final dummyUser = _dataStore.login(email, password);
      if (dummyUser != null) {
        _dataStore.currentUser = dummyUser;
        return {
          'status': 'success',
          'data': {
            'user': {
              'name': dummyUser.nama,
              'email': dummyUser.email,
              'whatsapp': dummyUser.noWhatsapp,
              'address': dummyUser.alamat,
            }
          }
        };
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String? address,
    String? whatsapp,
  }) async {
    try {
      final response = await _apiService.register(
        name: name,
        email: email,
        password: password,
        address: address,
        whatsapp: whatsapp,
      );
      return response;
    } catch (e) {
      final ok = _dataStore.register(
        UserData(
          nama: name,
          email: email,
          noWhatsapp: whatsapp ?? '-',
          alamat: address ?? '',
          password: password,
        ),
      );
      if (ok) {
        return {'status': 'success', 'message': 'Registrasi lokal berhasil'};
      }
      rethrow;
    }
  }

  Future<void> logout() async {
    await _apiService.logout();
    _dataStore.currentUser = null;
  }

  Future<Map<String, dynamic>> sendOtp(
    String target, {
    String method = 'email',
  }) async {
    return await _apiService.sendOtp(target, method: method);
  }

  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    return await _apiService.verifyOtp(
      email: email,
      code: code,
      newPassword: newPassword,
    );
  }
}
