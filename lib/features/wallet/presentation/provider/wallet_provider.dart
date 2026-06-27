import 'package:flutter/material.dart';
import '../../../../dummy/dummy_data.dart';
import '../../../../models/wallet_model.dart';

class WalletProvider extends ChangeNotifier {
  bool _isLoading = true;

  bool get isLoading => _isLoading;
  WalletModel get wallet => DummyData.wallet;
  List<WalletTransaction> get transactions => DummyData.walletTransactions;

  WalletProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> withdraw(double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<bool> deposit(double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
