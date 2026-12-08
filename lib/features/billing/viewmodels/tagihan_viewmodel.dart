// ngurus state daftar tagihan & riwayat bayar biar layar tinggal nampilin aja
import 'package:flutter/material.dart';
import '../repositories/billing_repository.dart';

class TagihanViewModel extends ChangeNotifier {
  final BillingRepository _repository;

  TagihanViewModel({BillingRepository? repository})
      : _repository = repository ?? BillingRepository();

  bool _isLoading = false;
  Map<String, dynamic>? _myBill;
  List<Map<String, dynamic>> _paymentHistory = [];
  String? _errorMessage;

  bool get isLoading => _isLoading;
  Map<String, dynamic>? get myBill => _myBill;
  List<Map<String, dynamic>> get paymentHistory => _paymentHistory;
  String? get errorMessage => _errorMessage;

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
