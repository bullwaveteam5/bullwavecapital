import 'package:flutter/material.dart';
import 'colors.dart';
import 'app_theme_extension.dart';
import '../constants/dimensions.dart';

class AppDecorations {
  AppDecorations._();

  static BoxDecoration heroCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final c = context.appColors;

    return BoxDecoration(
      gradient: isDark ? AppColors.heroGradientDark : AppColors.heroGradientLight,
      borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      border: Border.all(
        color: isDark ? c.border : AppColors.green.withValues(alpha: 0.12),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.green.withValues(alpha: isDark ? 0.08 : 0.12),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration iconBadge(Color color) {
    return BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(14),
    );
  }

  static BoxDecoration card(
    BuildContext context, {
    Color? color,
    bool glow = false,
    Color? glowColor,
  }) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BoxDecoration(
      color: color ?? c.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      border: isDark ? Border.all(color: c.border) : null,
      boxShadow: glow
          ? [
              BoxShadow(
                color: (glowColor ?? AppColors.green).withValues(alpha: 0.15),
                blurRadius: 20,
              ),
            ]
          : [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
                blurRadius: isDark ? 12 : 10,
                offset: Offset(0, isDark ? 4 : 2),
              ),
            ],
    );
  }

  static BoxDecoration glassCard(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      color: c.surface.withValues(alpha: isDark ? 0.92 : 0.98),
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      border: Border.all(color: c.border.withValues(alpha: isDark ? 0.8 : 0.4)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.06 : 0.08),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static InputDecoration pillSearch(BuildContext context, {String? hint}) {
    final c = context.appColors;
    return InputDecoration(
      hintText: hint ?? 'Search',
      filled: true,
      fillColor: c.surfaceSecondary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      prefixIcon: Icon(Icons.search, color: c.textMuted, size: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: BorderSide(color: c.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: const BorderSide(color: AppColors.green, width: 1.5),
      ),
    );
  }
}
