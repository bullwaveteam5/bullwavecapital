import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../provider/stock_features_provider.dart';

class SipTrackerScreen extends StatelessWidget {
  const SipTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'SIP Tracker'),
      body: Consumer<StockFeaturesProvider>(
        builder: (context, features, _) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: features.sipPlans.length,
          itemBuilder: (_, i) {
            final sip = features.sipPlans[i];
            final progress = sip.installmentsDone / sip.totalInstallments;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RobinhoodCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${sip.symbol} • ${sip.name}', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    Text('${CurrencyFormatter.format(sip.monthlyAmount)}/month', style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(value: progress, minHeight: 8),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${sip.installmentsDone}/${sip.totalInstallments} installments'),
                        Text('Next: ${DateFormatter.display(sip.nextDate)}'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Invested ${CurrencyFormatter.format(sip.totalInvested)} → ${CurrencyFormatter.format(sip.currentValue)}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
