// narik data beranda (pengumuman, tagihan aktif, profil) dr api backend
import '../../../services/api_service.dart';
import '../models/announcement_model.dart';

class DashboardRepository {
  final ApiService _apiService;

  DashboardRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  Map<String, dynamic>? get cachedCurrentUser => _apiService.currentUser;

  Future<List<AnnouncementModel>> getAnnouncements() async {
    try {
      final list = await _apiService.getAnnouncements();
      return list.map((item) => AnnouncementModel.fromJson(item)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<Map<String, dynamic>?> getMyBill() async {
    try {
      return await _apiService.getMyBill();
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> getMe() async {
    try {
      return await _apiService.getMe();
    } catch (_) {
      return null;
    }
  }
}
