import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../models/stock_model.dart';
import '../provider/stock_features_provider.dart';

class OptionChainScreen extends StatelessWidget {
  final String symbol;

  const OptionChainScreen({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Option Chain • $symbol'),
      body: Consumer<StockFeaturesProvider>(
        builder: (context, features, _) {
          final chain = features.optionChain(symbol);
          final calls = chain.where((c) => c.type == 'CE').toList();
          final puts = chain.where((c) => c.type == 'PE').toList();
          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                const TabBar(tabs: [Tab(text: 'Calls (CE)'), Tab(text: 'Puts (PE)')]),
                Expanded(
                  child: TabBarView(
                    children: [
                      _ChainList(contracts: calls),
                      _ChainList(contracts: puts),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ChainList extends StatelessWidget {
  final List<OptionContractModel> contracts;
  const _ChainList({required this.contracts});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: contracts.length,
      itemBuilder: (_, i) {
        final c = contracts[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey.shade300)),
            title: Text('Strike ${c.strike.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w800)),
            subtitle: Text('Vol ${c.volume} • OI ${(c.oi / 1000).toStringAsFixed(0)}K'),
            trailing: Text('₹${c.ltp.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.green)),
          ),
        );
      },
    );
  }
}
