import 'package:flutter/material.dart';
import '../../../../dummy/dummy_data.dart';
import '../../../../models/investment_model.dart';
import '../../../../models/market_index_model.dart';
import '../../../../models/portfolio_model.dart';

class HomeProvider extends ChangeNotifier {
  bool _isLoading = true;

  bool get isLoading => _isLoading;
  PortfolioModel get portfolio => DummyData.portfolio;

  HomeProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _isLoading = false;
    notifyListeners();
  }

  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();
    await _loadData();
  }

  List<InvestmentPlanModel> get featuredPlans => DummyData.featuredPlans;
  List<MarketIndexModel> get marketIndices => DummyData.marketIndices;
  List<Map<String, String>> get marketNews => DummyData.marketNews;
}
