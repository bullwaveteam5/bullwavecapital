import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme_extension.dart';

class AppTypography {
  AppTypography._();

  static TextTheme forBrightness(AppThemeExtension colors) {
    TextStyle s({
      required double size,
      required FontWeight weight,
      Color? color,
      double? height,
      double? letterSpacing,
    }) {
      return GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color ?? colors.textPrimary,
        height: height ?? 1.35,
        letterSpacing: letterSpacing,
      );
    }

    return TextTheme(
      displayLarge: s(size: 34, weight: FontWeight.w700, letterSpacing: -0.8),
      displayMedium: s(size: 30, weight: FontWeight.w700, letterSpacing: -0.6),
      displaySmall: s(size: 26, weight: FontWeight.w700, letterSpacing: -0.4),
      headlineLarge: s(size: 22, weight: FontWeight.w700, letterSpacing: -0.3),
      headlineMedium: s(size: 20, weight: FontWeight.w600, letterSpacing: -0.2),
      titleLarge: s(size: 18, weight: FontWeight.w600),
      titleMedium: s(size: 16, weight: FontWeight.w600),
      bodyLarge: s(size: 15, weight: FontWeight.w400, color: colors.textPrimary),
      bodyMedium: s(size: 14, weight: FontWeight.w400, color: colors.textSecondary),
      bodySmall: s(size: 12, weight: FontWeight.w400, color: colors.textSecondary),
      labelLarge: s(size: 14, weight: FontWeight.w600),
      labelMedium: s(size: 12, weight: FontWeight.w500, color: colors.textSecondary),
      labelSmall: s(size: 11, weight: FontWeight.w500, color: colors.textMuted),
    );
  }

  static TextStyle balance(AppThemeExtension colors, {Color? color}) =>
      GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: color ?? colors.textPrimary,
        letterSpacing: -0.6,
        height: 1.1,
      );

  static TextStyle moneyLabel(AppThemeExtension colors) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: colors.textSecondary,
        letterSpacing: 0.1,
      );

  static TextStyle profitChange({required bool isPositive}) => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: isPositive ? const Color(0xFF00875A) : const Color(0xFFE53935),
      );

  static TextStyle sectionTitle(AppThemeExtension colors) => GoogleFonts.inter(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: colors.textPrimary,
        letterSpacing: -0.2,
      );
}
