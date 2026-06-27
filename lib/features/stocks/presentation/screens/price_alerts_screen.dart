import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../../../../models/stock_model.dart';
import '../provider/stock_features_provider.dart';

class PriceAlertsScreen extends StatelessWidget {
  const PriceAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Price Alerts'),
      body: Consumer<StockFeaturesProvider>(
        builder: (context, features, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ...features.alerts.map((a) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: RobinhoodCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.symbol, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                              Text('${a.condition} ₹${a.targetPrice.toStringAsFixed(0)}', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                        Switch(
                          value: a.isActive,
                          activeThumbColor: AppColors.green,
                          onChanged: (_) => features.toggleAlert(a.id),
                        ),
                      ],
                    ),
                  ),
                )),
            OutlinedButton.icon(
              onPressed: () {
                features.addAlert(
                  PriceAlertModel(
                    id: 'A${features.alerts.length + 1}',
                    symbol: 'INFY',
                    name: 'Infosys Ltd',
                    targetPrice: 1900,
                    condition: 'Above',
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Sample Alert'),
            ),
          ],
        ),
      ),
    );
  }
}
