import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/app_theme_extension.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: colors.surface.withValues(alpha: isDark ? 0.88 : 0.92),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: colors.border.withValues(alpha: isDark ? 0.6 : 0.5),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: NavigationBar(
              height: 68,
              selectedIndex: currentIndex,
              onDestinationSelected: onTap,
              backgroundColor: Colors.transparent,
              elevation: 0,
              indicatorColor: AppColors.brandOrange.withValues(alpha: 0.14),
              surfaceTintColor: Colors.transparent,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              animationDuration: const Duration(milliseconds: 250),
              destinations: List.generate(5, (i) {
                final items = [
                  (Icons.home_outlined, Icons.home_rounded, 'Home'),
                  (Icons.candlestick_chart_outlined, Icons.candlestick_chart_rounded, 'Markets'),
                  (Icons.pie_chart_outline, Icons.pie_chart_rounded, 'Portfolio'),
                  (Icons.account_balance_wallet_outlined, Icons.account_balance_wallet_rounded, 'Wallet'),
                  (Icons.person_outline, Icons.person_rounded, 'Profile'),
                ];
                final (icon, selectedIcon, label) = items[i];
                return NavigationDestination(
                  icon: Icon(icon, color: colors.textMuted, size: 22),
                  selectedIcon: Icon(selectedIcon, color: AppColors.brandOrange, size: 24),
                  label: label,
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
