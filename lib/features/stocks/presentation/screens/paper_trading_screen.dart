import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/bank_verification_guard.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../provider/stock_features_provider.dart';

class PaperTradingScreen extends StatelessWidget {
  const PaperTradingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Paper Trading (F&O)'),
      body: Consumer<StockFeaturesProvider>(
        builder: (context, features, _) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (!await ensureBankVerified(context)) return;
                        if (!context.mounted) return;
                        features.placePaperTrade(
                          symbol: 'RELIANCE',
                          side: 'BUY',
                          qty: 10,
                          price: 2950,
                        );
                      },
                      child: const Text('Buy RELIANCE'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        if (!await ensureBankVerified(context)) return;
                        if (!context.mounted) return;
                        features.placePaperTrade(
                          symbol: 'TCS',
                          side: 'SELL',
                          qty: 5,
                          price: 4120,
                        );
                      },
                      child: const Text('Sell TCS'),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: features.paperTrades.length,
                itemBuilder: (_, i) {
                  final t = features.paperTrades[i];
                  final color = t.side == 'BUY' ? AppColors.green : AppColors.red;
                  return ListTile(
                    title: Text('${t.side} ${t.symbol} x${t.quantity}'),
                    subtitle: Text('@ ₹${t.price} • ${t.status}'),
                    trailing: Text(
                      '₹${(t.price * t.quantity).toStringAsFixed(0)}',
                      style: TextStyle(color: color, fontWeight: FontWeight.w800),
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
