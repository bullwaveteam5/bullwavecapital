import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/authentication/presentation/screens/splash_screen.dart';
import '../../features/authentication/presentation/screens/onboarding_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/otp_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/investment/presentation/screens/investment_details_screen.dart';
import '../../features/stocks/presentation/screens/stock_markets_screen.dart';
import '../../features/stocks/presentation/screens/stock_detail_screen.dart';
import '../../features/stocks/presentation/screens/watchlist_screen.dart';
import '../../features/stocks/presentation/screens/stock_news_screen.dart';
import '../../features/stocks/presentation/screens/stock_screener_screen.dart';
import '../../features/stocks/presentation/screens/price_alerts_screen.dart';
import '../../features/stocks/presentation/screens/sip_tracker_screen.dart';
import '../../features/stocks/presentation/screens/option_chain_screen.dart';
import '../../features/stocks/presentation/screens/paper_trading_screen.dart';
import '../../features/stocks/presentation/screens/portfolio_analytics_screen.dart';
import '../../features/stocks/presentation/screens/dividend_tracker_screen.dart';
import '../../features/stocks/presentation/screens/ai_assistant_screen.dart';
import '../../features/portfolio/presentation/screens/portfolio_screen.dart';
import '../../features/wallet/presentation/screens/wallet_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/transactions/presentation/screens/transactions_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/support/presentation/screens/support_screen.dart';
import '../../features/kyc/presentation/screens/kyc_screen.dart';
import '../../features/kyc/presentation/screens/kyc_success_screen.dart';
import '../../features/kyc/presentation/screens/documents_setup_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/profile/presentation/screens/referral_screen.dart';
import '../../features/wallet/presentation/screens/withdraw_screen.dart';
import '../../features/wallet/presentation/screens/deposit_screen.dart';
import '../../features/wallet/presentation/screens/deposit_success_screen.dart';
import '../../features/profile/presentation/screens/bank_details_screen.dart';
import '../../features/profile/presentation/screens/documents_screen.dart';
import '../../features/profile/presentation/screens/privacy_screen.dart';
import '../../features/profile/presentation/screens/terms_screen.dart';
import '../widgets/main_shell.dart';
import '../constants/routes.dart';
import '../constants/dimensions.dart';

class AppRouter {
  AppRouter._();

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: AppRoutes.documentsSetup,
        builder: (context, state) => const DocumentsSetupScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => _fadePage(state, const HomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.invest,
            pageBuilder: (context, state) =>
                _fadePage(state, const StockMarketsScreen()),
          ),
          GoRoute(
            path: AppRoutes.portfolio,
            pageBuilder: (context, state) =>
                _fadePage(state, const PortfolioScreen()),
          ),
          GoRoute(
            path: AppRoutes.wallet,
            pageBuilder: (context, state) => _fadePage(state, const WalletScreen()),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) => _fadePage(state, const ProfileScreen()),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.transactions,
        builder: (context, state) => const TransactionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.support,
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        path: AppRoutes.kyc,
        builder: (context, state) => const KycScreen(),
      ),
      GoRoute(
        path: AppRoutes.kycSuccess,
        builder: (context, state) => const KycSuccessScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.referral,
        builder: (context, state) => const ReferralScreen(),
      ),
      GoRoute(
        path: AppRoutes.withdraw,
        builder: (context, state) => const WithdrawScreen(),
      ),
      GoRoute(
        path: AppRoutes.deposit,
        builder: (context, state) => const DepositScreen(),
      ),
      GoRoute(
        path: AppRoutes.depositSuccess,
        builder: (context, state) => const DepositSuccessScreen(),
      ),
      GoRoute(
        path: AppRoutes.investmentDetails,
        builder: (context, state) => const InvestmentDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.bankDetails,
        builder: (context, state) => const BankDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.documents,
        builder: (context, state) => const DocumentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.privacy,
        builder: (context, state) => const PrivacyScreen(),
      ),
      GoRoute(
        path: AppRoutes.terms,
        builder: (context, state) => const TermsScreen(),
      ),
      GoRoute(
        path: AppRoutes.stockDetail,
        builder: (context, state) {
          final symbol = state.uri.queryParameters['symbol'] ?? 'RELIANCE';
          return StockDetailScreen(symbol: symbol);
        },
      ),
      GoRoute(
        path: AppRoutes.watchlist,
        builder: (context, state) => const WatchlistScreen(),
      ),
      GoRoute(
        path: AppRoutes.stockNews,
        builder: (context, state) => const StockNewsScreen(),
      ),
      GoRoute(
        path: AppRoutes.stockScreener,
        builder: (context, state) => const StockScreenerScreen(),
      ),
      GoRoute(
        path: AppRoutes.priceAlerts,
        builder: (context, state) => const PriceAlertsScreen(),
      ),
      GoRoute(
        path: AppRoutes.sipTracker,
        builder: (context, state) => const SipTrackerScreen(),
      ),
      GoRoute(
        path: AppRoutes.optionChain,
        builder: (context, state) {
          final symbol = state.uri.queryParameters['symbol'] ?? 'NIFTY';
          return OptionChainScreen(symbol: symbol);
        },
      ),
      GoRoute(
        path: AppRoutes.paperTrading,
        builder: (context, state) => const PaperTradingScreen(),
      ),
      GoRoute(
        path: AppRoutes.portfolioAnalytics,
        builder: (context, state) => const PortfolioAnalyticsScreen(),
      ),
      GoRoute(
        path: AppRoutes.dividendTracker,
        builder: (context, state) => const DividendTrackerScreen(),
      ),
      GoRoute(
        path: AppRoutes.aiAssistant,
        builder: (context, state) => const AiAssistantScreen(),
      ),
    ],
  );

  static CustomTransitionPage _fadePage(GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: AppDimensions.transitionFast,
      reverseTransitionDuration: AppDimensions.transitionFast,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slide = Tween<Offset>(begin: const Offset(0.03, 0), end: Offset.zero)
            .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
    );
  }
}
