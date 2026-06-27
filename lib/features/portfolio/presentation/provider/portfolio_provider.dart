import 'package:flutter/material.dart';
import '../../../../dummy/dummy_data.dart';
import '../../../../models/portfolio_model.dart';

class PortfolioProvider extends ChangeNotifier {
  bool _isLoading = true;

  bool get isLoading => _isLoading;
  PortfolioModel get portfolio => DummyData.portfolio;
  List<AllocationItem> get allocations => DummyData.allocations;
  List<MonthlyEarning> get monthlyEarnings => DummyData.monthlyEarnings;

  PortfolioProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _isLoading = false;
    notifyListeners();
  }
}
