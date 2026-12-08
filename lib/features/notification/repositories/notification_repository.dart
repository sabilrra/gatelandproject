// narik pengumuman & tagihan dr api buat ditampilin di menu notif
import '../../../services/api_service.dart';

class NotificationRepository {
  final ApiService _apiService;

  NotificationRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  Future<List<Map<String, dynamic>>> getAnnouncements() async {
    try {
      return await _apiService.getAnnouncements();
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
}
