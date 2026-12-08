// nyiapin data tagihan, pengumuman, sm profil buat ditampilin di beranda
import 'package:flutter/material.dart';
import '../repositories/dashboard_repository.dart';
import '../models/announcement_model.dart';
import '../../../data/dummy_data.dart';

class DashboardViewModel extends ChangeNotifier {
  final DashboardRepository _repository;
  final DummyDataStore _dataStore;

  DashboardViewModel({
    DashboardRepository? repository,
    DummyDataStore? dataStore,
  })  : _repository = repository ?? DashboardRepository(),
        _dataStore = dataStore ?? DummyDataStore();

  bool _isLoading = false;
  List<AnnouncementModel> _announcements = [];
  Map<String, dynamic>? _activeBill;

  bool get isLoading => _isLoading;
  List<AnnouncementModel> get announcements => _announcements;
  Map<String, dynamic>? get activeBill => _activeBill;
  UserData get currentUser => _dataStore.activeUser;
  UserProfile get profile => _dataStore.profile;

  void syncInitialUser() {
    final apiUser = _repository.cachedCurrentUser;
    if (_dataStore.currentUser == null && apiUser != null) {
      _dataStore.syncFromBackendUser(apiUser);
    }
  }

  Future<void> loadDashboardData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getAnnouncements(),
        _repository.getMyBill(),
        _repository.getMe(),
      ]);

      _announcements = results[0] as List<AnnouncementModel>;
      _activeBill = results[1] as Map<String, dynamic>?;
      final profileData = results[2] as Map<String, dynamic>?;

      if (profileData != null) {
        _dataStore.syncFromBackendUser(profileData);
      }
    } catch (_) {
      // keep existing data gracefully
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
