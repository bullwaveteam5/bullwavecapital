import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../provider/stock_market_provider.dart';
import '../widgets/stock_list_tile.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Watchlist'),
      body: Consumer<StockMarketProvider>(
        builder: (context, market, _) {
          final stocks = market.watchlistStocks;
          if (stocks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star_outline_rounded, size: 64, color: Colors.grey),
                  const SizedBox(height: 12),
                  const Text('No stocks in watchlist'),
                  TextButton(
                    onPressed: () => context.pop(),
                    child: const Text('Browse Markets'),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: stocks.length,
            itemBuilder: (_, i) => StockListTile(stock: stocks[i]),
          );
        },
      ),
    );
  }
}
