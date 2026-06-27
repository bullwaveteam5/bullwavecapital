import 'package:flutter/material.dart';
import '../../../../dummy/stock_dummy_data.dart';
import '../../../../models/stock_model.dart';

class StockPortfolioProvider extends ChangeNotifier {
  List<StockHoldingModel> _holdings = List.from(StockDummyData.holdings);

  List<StockHoldingModel> get holdings => _holdings;

  double get totalInvested => _holdings.fold(0, (s, h) => s + h.invested);

  double get totalCurrentValue => _holdings.fold(0, (s, h) => s + h.currentValue);

  double get totalPnl => totalCurrentValue - totalInvested;

  double get totalPnlPercent => totalInvested == 0 ? 0 : (totalPnl / totalInvested) * 100;

  Map<String, double> get sectorAllocation {
    final map = <String, double>{};
    for (final h in _holdings) {
      final stock = StockDummyData.findStock(h.symbol);
      final sector = stock?.sector ?? 'Other';
      map[sector] = (map[sector] ?? 0) + h.currentValue;
    }
    return map;
  }

  void updateLtp(String symbol, double ltp) {
    _holdings = _holdings.map((h) {
      if (h.symbol == symbol) {
        return StockHoldingModel(
          symbol: h.symbol,
          name: h.name,
          quantity: h.quantity,
          avgPrice: h.avgPrice,
          ltp: ltp,
        );
      }
      return h;
    }).toList();
    notifyListeners();
  }

  void syncWithMarketPrices(Map<String, double> prices) {
    _holdings = _holdings.map((h) {
      final ltp = prices[h.symbol] ?? h.ltp;
      return StockHoldingModel(
        symbol: h.symbol,
        name: h.name,
        quantity: h.quantity,
        avgPrice: h.avgPrice,
        ltp: ltp,
      );
    }).toList();
    notifyListeners();
  }
}
