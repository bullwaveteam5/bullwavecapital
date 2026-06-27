import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../provider/stock_portfolio_provider.dart';

class PortfolioAnalyticsScreen extends StatelessWidget {
  const PortfolioAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Portfolio Analytics'),
      body: Consumer<StockPortfolioProvider>(
        builder: (context, portfolio, _) {
          final sectors = portfolio.sectorAllocation;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              RobinhoodCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Stock Portfolio Summary', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 12),
                    _Row('Invested', CurrencyFormatter.format(portfolio.totalInvested)),
                    _Row('Current', CurrencyFormatter.format(portfolio.totalCurrentValue)),
                    _Row('P&L', CurrencyFormatter.format(portfolio.totalPnl), color: portfolio.totalPnl >= 0 ? AppColors.green : AppColors.red),
                    _Row('Return', '${portfolio.totalPnlPercent.toStringAsFixed(2)}%'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('Sector Allocation', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              ...sectors.entries.map((e) {
                final pct = portfolio.totalCurrentValue == 0 ? 0.0 : (e.value / portfolio.totalCurrentValue * 100);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: RobinhoodCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.key, style: const TextStyle(fontWeight: FontWeight.w700)),
                            Text('${pct.toStringAsFixed(1)}%'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(value: pct / 100),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),
              ...portfolio.holdings.map((h) => RobinhoodCard(
                    onTap: () => context.push('${AppRoutes.stockDetail}?symbol=${h.symbol}'),
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(child: Text('${h.symbol} x${h.quantity}', style: const TextStyle(fontWeight: FontWeight.w800))),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(CurrencyFormatter.format(h.currentValue)),
                            Text(
                              '${h.pnlPercent >= 0 ? '+' : ''}${h.pnlPercent.toStringAsFixed(2)}%',
                              style: TextStyle(color: h.pnl >= 0 ? AppColors.green : AppColors.red, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
            ],
          );
        },
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  const _Row(this.label, this.value, {this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(value, style: TextStyle(fontWeight: FontWeight.w800, color: color)),
        ],
      ),
    );
  }
}
