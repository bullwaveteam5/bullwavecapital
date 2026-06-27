import 'package:flutter/material.dart';
import '../../../../dummy/stock_dummy_data.dart';
import '../../../../models/stock_model.dart';

class StockFeaturesProvider extends ChangeNotifier {
  List<StockNewsModel> _news = List.from(StockDummyData.news);
  List<PriceAlertModel> _alerts = List.from(StockDummyData.priceAlerts);
  List<SipPlanModel> _sipPlans = List.from(StockDummyData.sipPlans);
  List<PaperTradeModel> _paperTrades = List.from(StockDummyData.paperTrades);
  List<DividendModel> _dividends = List.from(StockDummyData.dividends);
  List<AiMessageModel> _aiMessages = [
    AiMessageModel(
      role: 'assistant',
      content: 'Hi! I\'m your BullWave AI Stock Assistant. Ask me about stocks, sectors, or indicators.',
      time: DateTime.now(),
    ),
  ];
  String _screenerSector = 'All';

  List<StockNewsModel> get news => _news;
  List<PriceAlertModel> get alerts => _alerts;
  List<SipPlanModel> get sipPlans => _sipPlans;
  List<PaperTradeModel> get paperTrades => _paperTrades;
  List<DividendModel> get dividends => _dividends;
  List<AiMessageModel> get aiMessages => _aiMessages;
  String get screenerSector => _screenerSector;

  List<ScreenerStockModel> get screenerResults {
    if (_screenerSector == 'All') return StockDummyData.screenerResults;
    return StockDummyData.screenerResults
        .where((s) => s.stock.sector == _screenerSector)
        .toList();
  }

  List<String> get sectors =>
      ['All', ...StockDummyData.nseStocks.map((s) => s.sector).toSet()];

  List<OptionContractModel> optionChain(String symbol) =>
      StockDummyData.optionChain(symbol);

  void setScreenerSector(String sector) {
    _screenerSector = sector;
    notifyListeners();
  }

  void addAlert(PriceAlertModel alert) {
    _alerts = [..._alerts, alert];
    notifyListeners();
  }

  void toggleAlert(String id) {
    _alerts = _alerts
        .map((a) => a.id == id ? PriceAlertModel(
              id: a.id,
              symbol: a.symbol,
              name: a.name,
              targetPrice: a.targetPrice,
              condition: a.condition,
              isActive: !a.isActive,
            ) : a)
        .toList();
    notifyListeners();
  }

  void placePaperTrade({required String symbol, required String side, required int qty, required double price}) {
    _paperTrades = [
      PaperTradeModel(
        id: 'P${_paperTrades.length + 1}',
        symbol: symbol,
        side: side,
        quantity: qty,
        price: price,
        time: DateTime.now(),
        status: 'Filled',
      ),
      ..._paperTrades,
    ];
    notifyListeners();
  }

  Future<void> sendAiMessage(String query) async {
    _aiMessages = [
      ..._aiMessages,
      AiMessageModel(role: 'user', content: query, time: DateTime.now()),
    ];
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    _aiMessages = [
      ..._aiMessages,
      AiMessageModel(
        role: 'assistant',
        content: StockDummyData.aiResponse(query),
        time: DateTime.now(),
      ),
    ];
    notifyListeners();
  }
}
