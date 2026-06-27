import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/loading_card.dart';
import '../../../../core/widgets/money_text.dart';
import '../../../../core/widgets/portfolio_card.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../../../../core/widgets/robinhood_line_chart.dart';
import '../../../../dummy/dummy_data.dart';
import '../../../stocks/presentation/provider/stock_market_provider.dart';
import '../../../stocks/presentation/provider/stock_portfolio_provider.dart';
import '../../../stocks/presentation/widgets/stock_list_tile.dart';
import '../../../../models/stock_model.dart';
import '../provider/portfolio_provider.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PortfolioProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const SafeArea(
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.paddingMd),
              child: LoadingList(itemCount: 4),
            ),
          );
        }

        final portfolio = provider.portfolio;

        return Consumer2<StockMarketProvider, StockPortfolioProvider>(
          builder: (context, market, stockPortfolio, _) {
            stockPortfolio.syncWithMarketPrices({for (final s in market.allStocks) s.symbol: s.ltp});
            return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Portfolio', style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: AppDimensions.paddingMd),
                PortfolioSummaryCard(
                  totalInvestment: portfolio.totalInvestment,
                  currentValue: portfolio.currentValue,
                  monthlyProfit: portfolio.monthlyProfit,
                  totalProfit: portfolio.totalProfit,
                ),
                const SizedBox(height: AppDimensions.paddingLg),
                SectionHeader(
                  title: 'Stock Holdings',
                  actionLabel: 'Analytics',
                  onAction: () => context.push(AppRoutes.portfolioAnalytics),
                ),
                const SizedBox(height: AppDimensions.paddingSm),
                ...stockPortfolio.holdings.map((StockHoldingModel h) {
                  final stock = market.getStock(h.symbol);
                  if (stock == null) return const SizedBox.shrink();
                  return StockListTile(stock: stock, showWatchlistButton: false);
                }),
                const SizedBox(height: AppDimensions.paddingMd),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.push(AppRoutes.dividendTracker),
                        child: const Text('Dividends'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.push(AppRoutes.sipTracker),
                        child: const Text('SIP Tracker'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingLg),
                SectionHeader(title: 'Growth Overview'),
                const SizedBox(height: AppDimensions.paddingMd),
                RobinhoodCard(
                  child: RobinhoodLineChart(
                    values: provider.monthlyEarnings.map((e) => e.amount).toList(),
                    height: 120,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingLg),
                SectionHeader(title: 'Investment Allocation'),
                const SizedBox(height: AppDimensions.paddingLg),
                SectionHeader(title: 'Holdings'),
                const SizedBox(height: AppDimensions.paddingSm),
                ...provider.allocations.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RobinhoodCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.label, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Allocation', style: Theme.of(context).textTheme.bodySmall),
                              Text('${item.percentage}%', style: const TextStyle(fontWeight: FontWeight.w700)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: item.percentage / 100,
                              minHeight: 6,
                              backgroundColor: AppColors.border,
                              color: AppColors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingLg),
                SectionHeader(title: 'Monthly Earnings'),
                const SizedBox(height: AppDimensions.paddingMd),
                SizedBox(
                  height: 190,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          const labelHeight = 22.0;
                          const gap = 8.0;
                          final maxBarHeight =
                              constraints.maxHeight - labelHeight - gap;
                          final maxAmount = provider.monthlyEarnings
                              .map((m) => m.amount)
                              .reduce((a, b) => a > b ? a : b);

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: provider.monthlyEarnings.map((e) {
                              final barHeight =
                                  (e.amount / maxAmount) * maxBarHeight;
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(milliseconds: 400),
                                        curve: Curves.easeOutCubic,
                                        width: double.infinity,
                                        height: barHeight.clamp(8, maxBarHeight),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            begin: Alignment.bottomCenter,
                                            end: Alignment.topCenter,
                                            colors: [
                                              AppColors.accent,
                                              AppColors.accentLight,
                                            ],
                                          ),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                      ),
                                      const SizedBox(height: gap),
                                      Text(
                                        e.month,
                                        style: Theme.of(context).textTheme.labelSmall,
                                        maxLines: 1,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingLg),
                SectionHeader(title: 'Recent Activity'),
                const SizedBox(height: AppDimensions.paddingSm),
                ...DummyData.transactions.take(3).map(
                      (txn) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: RobinhoodCard(
                          padding: const EdgeInsets.all(AppDimensions.paddingMd),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(txn.description, style: Theme.of(context).textTheme.titleMedium),
                                  Text('Invested: ${CurrencyFormatter.format(txn.amount)}',
                                      style: Theme.of(context).textTheme.bodySmall),
                                ],
                              ),
                              Text(
                                '+${CurrencyFormatter.formatCompact(txn.amount * 0.12)}',
                                style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        );
          },
        );
      },
    );
  }
}
