// ngurus list chat, status gita lagi ngetik, sm kirim pesan dr layar
import 'package:flutter/material.dart';
import '../models/chat_message_model.dart';
import '../repositories/chatbot_repository.dart';
import '../../../data/dummy_data.dart';

class ChatbotViewModel extends ChangeNotifier {
  final ChatbotRepository _repository;
  final DummyDataStore _dataStore;

  ChatbotViewModel({
    ChatbotRepository? repository,
    DummyDataStore? dataStore,
  })  : _repository = repository ?? ChatbotRepository(),
        _dataStore = dataStore ?? DummyDataStore();

  final List<ChatMessageModel> _messages = [];
  bool _isTyping = false;
  late String _sessionTimeLabel;

  List<ChatMessageModel> get messages => List.unmodifiable(_messages);
  bool get isTyping => _isTyping;
  String get sessionTimeLabel => _sessionTimeLabel;

  Future<String> askGita(String message, {List<Map<String, String>> history = const []}) {
    return _repository.sendMessage(message: message, history: history);
  }

  void initChat() {
    if (_messages.isNotEmpty) return;
    final user = _dataStore.currentUser;
    final firstName = (user != null && user.nama.isNotEmpty) ? user.nama.split(' ').first : 'Warga';
    final now = TimeOfDay.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    _sessionTimeLabel = 'Hari ini, $timeStr WIB';

    _messages.add(
      ChatMessageModel(
        isUser: false,
        text: 'Halo **$firstName**! 👋 Saya **Gita**, asisten virtual GateLand. Ada yang bisa Gita bantu hari ini seputar tagihan iuran, pengumuman pengurus, jadwal kebersihan, atau layanan warga?',
        time: timeStr,
      ),
    );
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final now = TimeOfDay.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    _messages.add(
      ChatMessageModel(
        isUser: true,
        text: trimmed,
        time: timeStr,
      ),
    );
    _isTyping = true;
    notifyListeners();

    try {
      final List<Map<String, String>> history = _messages
          .take(_messages.length - 1)
          .map((m) => {
                'role': m.isUser ? 'user' : 'model',
                'text': m.text,
              })
          .toList();

      final reply = await _repository.sendMessage(
        message: trimmed,
        history: history,
      );

      final replyNow = TimeOfDay.now();
      final replyTimeStr = '${replyNow.hour.toString().padLeft(2, '0')}:${replyNow.minute.toString().padLeft(2, '0')}';

      _messages.add(
        ChatMessageModel(
          isUser: false,
          text: reply,
          time: replyTimeStr,
        ),
      );
    } catch (e) {
      final replyNow = TimeOfDay.now();
      final replyTimeStr = '${replyNow.hour.toString().padLeft(2, '0')}:${replyNow.minute.toString().padLeft(2, '0')}';
      _messages.add(
        ChatMessageModel(
          isUser: false,
          text: 'Maaf, terjadi kesalahan saat menghubungi asisten Gita. Silakan coba lagi nanti.',
          time: replyTimeStr,
        ),
      );
    } finally {
      _isTyping = false;
      notifyListeners();
    }
  }
}
