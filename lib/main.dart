import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/authentication/presentation/provider/auth_provider.dart';
import 'features/home/presentation/provider/home_provider.dart';
import 'features/investment/presentation/provider/investment_provider.dart';
import 'features/portfolio/presentation/provider/portfolio_provider.dart';
import 'features/wallet/presentation/provider/wallet_provider.dart';
import 'features/transactions/presentation/provider/transaction_provider.dart';
import 'features/notifications/presentation/provider/notification_provider.dart';
import 'features/kyc/presentation/provider/kyc_provider.dart';
import 'features/kyc/presentation/provider/bank_verification_provider.dart';
import 'features/profile/presentation/provider/app_provider.dart';
import 'features/stocks/presentation/provider/stock_market_provider.dart';
import 'features/stocks/presentation/provider/stock_portfolio_provider.dart';
import 'features/stocks/presentation/provider/stock_features_provider.dart';

void main() {
  runApp(const BullWaveApp());
}

class BullWaveApp extends StatelessWidget {
  const BullWaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => InvestmentProvider()),
        ChangeNotifierProvider(create: (_) => PortfolioProvider()),
        ChangeNotifierProvider(create: (_) => WalletProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => KycProvider()),
        ChangeNotifierProvider(create: (_) => BankVerificationProvider()),
        ChangeNotifierProvider(create: (_) => StockMarketProvider()),
        ChangeNotifierProvider(create: (_) => StockPortfolioProvider()),
        ChangeNotifierProvider(create: (_) => StockFeaturesProvider()),
      ],
      child: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          return MaterialApp.router(
            title: 'BullWave Invest',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: appProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
