// satu viewmodel buat seluruh fitur billing (tagihan, qris, transfer manual, & riwayat)
import 'package:flutter/material.dart';
import '../repositories/billing_repository.dart';
import '../../../data/dummy_data.dart';

class TagihanViewModel extends ChangeNotifier {
  final BillingRepository _repository;
  final DummyDataStore _dataStore;

  TagihanViewModel({
    BillingRepository? repository,
    DummyDataStore? dataStore,
  })  : _repository = repository ?? BillingRepository(),
        _dataStore = dataStore ?? DummyDataStore();

  bool _isLoading = false;
  Map<String, dynamic>? _myBill;
  List<Map<String, dynamic>> _paymentHistory = [];
  String? _errorMessage;

  bool get isLoading => _isLoading;
  Map<String, dynamic>? get myBill => _myBill;
  List<Map<String, dynamic>> get paymentHistory => _paymentHistory;
  String? get errorMessage => _errorMessage;

  void syncInitialUser() {
    final apiUser = _repository.cachedCurrentUser;
    if (_dataStore.currentUser == null && apiUser != null) {
      _dataStore.syncFromBackendUser(apiUser);
    }
  }

  Future<Map<String, dynamic>?> loadActiveBill() async {
    await _repository.syncProfile();
    return await _repository.getMyBill();
  }

  Future<List<Map<String, dynamic>>> loadPaymentHistory() async {
    await _repository.syncProfile();
    return await _repository.getMyPaymentHistory();
  }

  Future<Map<String, dynamic>> createQrisTransaction({
    int? billId,
    int? amount,
    String? residentName,
    String? unit,
  }) {
    return _repository.createQrisTransaction(
      billId: billId,
      amount: amount,
      residentName: residentName,
      unit: unit,
    );
  }

  Future<Map<String, dynamic>> simulatePayQris([String? transactionId]) {
    return _repository.simulatePayQris(transactionId);
  }

  Future<Map<String, dynamic>> submitManualTransfer({
    required int amount,
    required String bankName,
    required String senderAccount,
    int? billId,
    String? residentName,
    String? unit,
    String? notes,
  }) {
    return _repository.submitManualTransfer(
      amount: amount,
      bankName: bankName,
      senderAccount: senderAccount,
      billId: billId,
      residentName: residentName,
      unit: unit,
      notes: notes,
    );
  }

  Future<void> fetchBills() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getMyBill(),
        _repository.getMyPaymentHistory(),
      ]);
      _myBill = results[0] as Map<String, dynamic>?;
      _paymentHistory = results[1] as List<Map<String, dynamic>>;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
