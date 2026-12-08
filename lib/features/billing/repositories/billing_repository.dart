// ngambil tagihan, bikin qris, sm kirim bukti transfer ke api
import '../../../services/api_service.dart';
import '../../../data/dummy_data.dart';

class BillingRepository {
  final ApiService _apiService;
  final DummyDataStore _dataStore;

  BillingRepository({
    ApiService? apiService,
    DummyDataStore? dataStore,
  })  : _apiService = apiService ?? ApiService(),
        _dataStore = dataStore ?? DummyDataStore();

  Map<String, dynamic>? get cachedCurrentUser => _apiService.currentUser;

  Future<Map<String, dynamic>?> syncProfile() async {
    final me = await _apiService.getMe();
    if (me != null) {
      _dataStore.syncFromBackendUser(me);
    }
    return me;
  }

  Future<Map<String, dynamic>?> getMyBill() async {
    return await _apiService.getMyBill();
  }

  Future<List<Map<String, dynamic>>> getMyPaymentHistory() async {
    return await _apiService.getMyPaymentHistory();
  }

  Future<Map<String, dynamic>> createQrisTransaction({
    int? billId,
    int? amount,
    String? residentName,
    String? unit,
  }) async {
    return await _apiService.createQrisTransaction(
      billId: billId,
      amount: amount,
      residentName: residentName,
      unit: unit,
    );
  }

  Future<Map<String, dynamic>> simulatePayQris([String? transactionId]) async {
    return await _apiService.simulatePayQris(transactionId);
  }

  Future<Map<String, dynamic>> checkPaymentStatus(String transactionId) async {
    return await _apiService.checkPaymentStatus(transactionId);
  }

  Future<Map<String, dynamic>> submitManualTransfer({
    required int amount,
    required String bankName,
    required String senderAccount,
    int? billId,
    String? residentName,
    String? unit,
    String? notes,
  }) async {
    return await _apiService.submitManualTransfer(
      amount: amount,
      bankName: bankName,
      senderAccount: senderAccount,
      billId: billId,
      residentName: residentName,
      unit: unit,
      notes: notes,
    );
  }
}
