import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/app_theme_extension.dart';
import '../constants/dimensions.dart';
import '../utils/formatters.dart';
import 'robinhood_card.dart';
import 'money_text.dart';
import 'scale_tap.dart';

class PortfolioSummaryCard extends StatelessWidget {
  final double totalInvestment;
  final double currentValue;
  final double monthlyProfit;
  final double totalProfit;

  const PortfolioSummaryCard({
    super.key,
    required this.totalInvestment,
    required this.currentValue,
    required this.monthlyProfit,
    required this.totalProfit,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return RobinhoodCard(
      padding: const EdgeInsets.all(AppDimensions.paddingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Portfolio Balance', style: AppTypography.moneyLabel(colors)),
          const SizedBox(height: 6),
          MoneyText(amount: CurrencyFormatter.format(currentValue), fontSize: 38),
          const SizedBox(height: 8),
          ProfitChangeText(amount: monthlyProfit, prefix: 'Today'),
          const SizedBox(height: AppDimensions.paddingLg),
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  label: 'Invested',
                  value: CurrencyFormatter.formatCompact(totalInvestment),
                  colors: colors,
                ),
              ),
              Expanded(
                child: _StatItem(
                  label: 'Total Profit',
                  value: CurrencyFormatter.formatCompact(totalProfit),
                  colors: colors,
                  green: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final AppThemeExtension colors;
  final bool green;

  const _StatItem({
    required this.label,
    required this.value,
    required this.colors,
    this.green = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.moneyLabel(colors)),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.balance(
            colors,
            color: green ? AppColors.green : colors.textPrimary,
          ).copyWith(fontSize: 16),
        ),
      ],
    );
  }
}

class InvestmentCard extends StatelessWidget {
  final String name;
  final double minimumInvestment;
  final double annualReturn;
  final String risk;
  final VoidCallback? onTap;

  const InvestmentCard({
    super.key,
    required this.name,
    required this.minimumInvestment,
    required this.annualReturn,
    this.risk = 'Medium',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return RobinhoodCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.green.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${annualReturn.toStringAsFixed(1)}% p.a.',
                  style: const TextStyle(
                    color: AppColors.green,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _RowLabel(label: 'Estimated Return', value: '${annualReturn.toStringAsFixed(1)}% p.a.', colors: colors),
          _RowLabel(label: 'Risk', value: risk, colors: colors),
          _RowLabel(label: 'Min', value: CurrencyFormatter.format(minimumInvestment), colors: colors),
          const SizedBox(height: 14),
          ScaleTap(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              height: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.green.withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'Invest Now',
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RowLabel extends StatelessWidget {
  final String label;
  final String value;
  final AppThemeExtension colors;

  const _RowLabel({required this.label, required this.value, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: colors.textSecondary, fontSize: 13)),
          Text(value, style: TextStyle(color: colors.textPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}
