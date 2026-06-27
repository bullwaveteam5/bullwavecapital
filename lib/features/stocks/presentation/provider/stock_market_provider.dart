import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../dummy/stock_dummy_data.dart';
import '../../../../models/stock_model.dart';

class StockMarketProvider extends ChangeNotifier {
  final List<StockModel> _stocks = List.from(StockDummyData.nseStocks);
  final Set<String> _watchlist = Set.from(StockDummyData.defaultWatchlist);
  String _searchQuery = '';
  Timer? _liveTimer;
  bool _isLoading = false;

  StockMarketProvider() {
    _startLiveSimulation();
  }

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  Set<String> get watchlistSymbols => _watchlist;

  List<StockModel> get allStocks => _stocks;

  List<StockModel> get searchResults {
    if (_searchQuery.isEmpty) return _stocks;
    final q = _searchQuery.toLowerCase();
    return _stocks
        .where(
          (s) =>
              s.symbol.toLowerCase().contains(q) ||
              s.name.toLowerCase().contains(q) ||
              s.sector.toLowerCase().contains(q),
        )
        .toList();
  }

  List<StockModel> get trendingStocks =>
      List.from(_stocks)..sort((a, b) => b.changePercent.abs().compareTo(a.changePercent.abs()));

  List<StockModel> get watchlistStocks =>
      _stocks.where((s) => _watchlist.contains(s.symbol)).toList();

  StockModel? getStock(String symbol) {
    try {
      return _stocks.firstWhere((s) => s.symbol == symbol.toUpperCase());
    } catch (_) {
      return null;
    }
  }

  List<CandleModel> getCandles(String symbol) => StockDummyData.generateCandles(symbol);

  TechnicalIndicatorsModel getIndicators(String symbol) =>
      StockDummyData.indicatorsFor(symbol);

  bool isInWatchlist(String symbol) => _watchlist.contains(symbol.toUpperCase());

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleWatchlist(String symbol) {
    final s = symbol.toUpperCase();
    if (_watchlist.contains(s)) {
      _watchlist.remove(s);
    } else {
      _watchlist.add(s);
    }
    notifyListeners();
  }

  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));
    _isLoading = false;
    notifyListeners();
  }

  void _startLiveSimulation() {
    _liveTimer = Timer.periodic(const Duration(seconds: 3), (_) => _tickPrices());
  }

  void _tickPrices() {
    for (var i = 0; i < _stocks.length; i++) {
      final s = _stocks[i];
      final delta = (s.ltp * 0.001) * (i.isEven ? 1 : -1);
      final newLtp = (s.ltp + delta).clamp(s.week52Low, s.week52High);
      final change = newLtp - s.previousClose;
      final changePct = (change / s.previousClose) * 100;
      _stocks[i] = s.copyWithLivePrice(ltp: newLtp, change: change, changePercent: changePct);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _liveTimer?.cancel();
    super.dispose();
  }
}
