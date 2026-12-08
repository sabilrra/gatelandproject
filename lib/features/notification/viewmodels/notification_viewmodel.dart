// ngurus list notifikasi pengumuman sm pengingat tagihan buat warga
import 'package:flutter/material.dart';
import '../repositories/notification_repository.dart';

class NotificationViewModel extends ChangeNotifier {
  final NotificationRepository _repository;

  NotificationViewModel({NotificationRepository? repository})
      : _repository = repository ?? NotificationRepository();

  bool _isLoading = false;
  List<Map<String, dynamic>> _announcements = [];
  Map<String, dynamic>? _bill;

  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get announcements => _announcements;
  Map<String, dynamic>? get bill => _bill;

  Future<void> loadNotifications() async {
    _isLoading = true;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getAnnouncements(),
        _repository.getMyBill(),
      ]);
      _announcements = results[0] as List<Map<String, dynamic>>;
      _bill = results[1] as Map<String, dynamic>?;
    } catch (_) {
      // graceful error handling
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
