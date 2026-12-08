// ngelempar chat warga + riwayat obrolan ke endpoint gita di backend
import '../../../services/api_service.dart';

class ChatbotRepository {
  final ApiService _apiService;

  ChatbotRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  Future<String> sendMessage({
    required String message,
    List<Map<String, String>> history = const [],
  }) async {
    return await _apiService.chatWithGita(message, history: history);
  }
}
