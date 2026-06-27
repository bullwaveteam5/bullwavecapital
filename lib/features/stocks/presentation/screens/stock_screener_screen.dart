import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../provider/stock_features_provider.dart';
import '../provider/stock_market_provider.dart';

class StockScreenerScreen extends StatelessWidget {
  const StockScreenerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Stock Screener'),
      body: Consumer2<StockFeaturesProvider, StockMarketProvider>(
        builder: (context, features, market, _) => Column(
          children: [
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: features.sectors.map((s) {
                  final selected = features.screenerSector == s;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(s),
                      selected: selected,
                      onSelected: (_) => features.setScreenerSector(s),
                      selectedColor: AppColors.green.withValues(alpha: 0.15),
                      checkmarkColor: AppColors.green,
                    ),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: features.screenerResults.length,
                itemBuilder: (_, i) {
                  final item = features.screenerResults[i];
                  final stock = market.getStock(item.stock.symbol) ?? item.stock;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RobinhoodCard(
                      onTap: () => context.push('${AppRoutes.stockDetail}?symbol=${stock.symbol}'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(stock.symbol, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                          Text(stock.name, style: Theme.of(context).textTheme.bodySmall),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(IndexFormatter.format(stock.ltp), style: const TextStyle(fontWeight: FontWeight.w800)),
                              _Metric('ROE', '${item.roe.toStringAsFixed(1)}%'),
                              _Metric('D/E', item.debtToEquity.toStringAsFixed(2)),
                              _Metric('Growth', '${item.revenueGrowth.toStringAsFixed(0)}%'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  const _Metric(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
      ],
    );
  }
}
