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
      return GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: weight,
        color: color ?? colors.textPrimary,
        height: height,
        letterSpacing: letterSpacing,
      );
    }

    return TextTheme(
      displayLarge: s(size: 40, weight: FontWeight.w800, letterSpacing: -1),
      displayMedium: s(size: 36, weight: FontWeight.w800, letterSpacing: -0.8),
      displaySmall: s(size: 32, weight: FontWeight.w800, letterSpacing: -0.6),
      headlineLarge: s(size: 26, weight: FontWeight.w700, letterSpacing: -0.4),
      headlineMedium: s(size: 22, weight: FontWeight.w700, letterSpacing: -0.3),
      titleLarge: s(size: 20, weight: FontWeight.w700, letterSpacing: -0.2),
      titleMedium: s(size: 17, weight: FontWeight.w600),
      bodyLarge: s(size: 16, weight: FontWeight.w400),
      bodyMedium: s(size: 14, weight: FontWeight.w400, color: colors.textSecondary),
      bodySmall: s(size: 12, weight: FontWeight.w500, color: colors.textMuted),
      labelLarge: s(size: 14, weight: FontWeight.w700),
      labelMedium: s(size: 12, weight: FontWeight.w600, color: colors.textSecondary),
      labelSmall: s(size: 11, weight: FontWeight.w500, color: colors.textMuted),
    );
  }

  static TextStyle balance(AppThemeExtension colors, {Color? color}) =>
      GoogleFonts.plusJakartaSans(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        color: color ?? colors.textPrimary,
        letterSpacing: -1,
      );

  static TextStyle moneyLabel(AppThemeExtension colors) => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: colors.textMuted,
        letterSpacing: 0.3,
      );

  static TextStyle profitChange({required bool isPositive}) => GoogleFonts.plusJakartaSans(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: isPositive ? const Color(0xFF00A152) : const Color(0xFFFF4D4F),
      );

  static TextStyle sectionTitle(AppThemeExtension colors) => GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: colors.textPrimary,
        letterSpacing: -0.2,
      );
}
