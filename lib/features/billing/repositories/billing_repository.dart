// ngambil tagihan, bikin qris, sm kirim bukti transfer ke api
import '../../../services/api_service.dart';

class BillingRepository {
  final ApiService _apiService;

  BillingRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  Future<Map<String, dynamic>?> getMyBill() async {
    return await _apiService.getMyBill();
  }

  Future<List<Map<String, dynamic>>> getMyPaymentHistory() async {
    return await _apiService.getMyPaymentHistory();
  }

  Future<Map<String, dynamic>> createQrisTransaction({
    required int billId,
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
