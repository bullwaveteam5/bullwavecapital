import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/robinhood_card.dart';
import '../provider/stock_features_provider.dart';

class DividendTrackerScreen extends StatelessWidget {
  const DividendTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Dividend Tracker'),
      body: Consumer<StockFeaturesProvider>(
        builder: (context, features, _) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: features.dividends.length,
          itemBuilder: (_, i) {
            final d = features.dividends[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RobinhoodCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${d.symbol} • ${d.name}', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                    Text('₹${d.amountPerShare}/share × ${d.sharesHeld} shares', style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 8),
                    Text('Total: ₹${d.totalPayout.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                    Text('Ex-date: ${DateFormatter.display(d.exDate)} • Pay: ${DateFormatter.display(d.paymentDate)}'),
                    Text(
                      d.status,
                      style: TextStyle(
                        color: d.status == 'Credited' ? AppColors.green : AppColors.yellow,
                        fontWeight: FontWeight.w700,
                      ),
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
