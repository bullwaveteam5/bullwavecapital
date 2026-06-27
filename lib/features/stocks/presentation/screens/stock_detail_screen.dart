import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/bank_verification_guard.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../provider/stock_market_provider.dart';
import '../widgets/candlestick_chart.dart';
import '../widgets/stock_list_tile.dart';
import '../widgets/technical_indicators_panel.dart';

class StockDetailScreen extends StatelessWidget {
  final String symbol;

  const StockDetailScreen({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return Consumer<StockMarketProvider>(
      builder: (context, market, _) {
        final stock = market.getStock(symbol);
        if (stock == null) {
          return Scaffold(
            appBar: const CustomAppBar(title: 'Stock'),
            body: const Center(child: Text('Stock not found')),
          );
        }

        final candles = market.getCandles(symbol);
        final indicators = market.getIndicators(symbol);
        final changeColor = stock.isPositive ? AppColors.green : AppColors.red;

        return Scaffold(
          appBar: CustomAppBar(
            title: stock.symbol,
            actions: [
              IconButton(
                icon: Icon(
                  market.isInWatchlist(stock.symbol) ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: AppColors.yellow,
                ),
                onPressed: () => market.toggleWatchlist(stock.symbol),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stock.name, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      IndexFormatter.format(stock.ltp),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: 8),
                    const LivePriceBadge(),
                  ],
                ),
                Text(
                  '${IndexFormatter.formatChange(stock.change)} (${IndexFormatter.formatPercent(stock.changePercent)})',
                  style: TextStyle(color: changeColor, fontWeight: FontWeight.w700, fontSize: 16),
                ),
                const SizedBox(height: 20),
                RobinhoodCard(
                  child: CandlestickChart(candles: candles, height: 220),
                ),
                const SizedBox(height: 16),
                TechnicalIndicatorsPanel(indicators: indicators),
                const SizedBox(height: 16),
                RobinhoodCard(
                  child: Column(
                    children: [
                      _StatRow('Open', IndexFormatter.format(stock.open)),
                      _StatRow('High', IndexFormatter.format(stock.high)),
                      _StatRow('Low', IndexFormatter.format(stock.low)),
                      _StatRow('Prev Close', IndexFormatter.format(stock.previousClose)),
                      _StatRow('Volume', '${(stock.volume / 100000).toStringAsFixed(2)}L'),
                      _StatRow('P/E', stock.pe.toStringAsFixed(1)),
                      _StatRow('52W High', IndexFormatter.format(stock.week52High)),
                      _StatRow('52W Low', IndexFormatter.format(stock.week52Low)),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (!await ensureBankVerified(context)) return;
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Buy order placed for ${stock.symbol}'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text('Buy'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          if (!await ensureBankVerified(context)) return;
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Sell order placed for ${stock.symbol}'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text('Sell'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.push('${AppRoutes.optionChain}?symbol=$symbol'),
                        child: const Text('Option Chain'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => context.push(AppRoutes.paperTrading),
                        child: const Text('Paper Trade'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  const _StatRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
