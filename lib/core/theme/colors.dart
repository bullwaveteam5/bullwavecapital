import 'package:flutter/material.dart';

/// Robinhood-style fintech color system (dark mode first).
class AppColors {
  AppColors._();

  // ── Backgrounds ──
  static const Color background = Color(0xFF0B0F14);
  static const Color surface = Color(0xFF121826);
  static const Color surfaceSecondary = Color(0xFF1A2232);
  static const Color border = Color(0xFF263041);

  // ── Semantic ──
  static const Color green = Color(0xFF00875A);
  static const Color greenSoft = Color(0xFF36B37E);
  static const Color greenDark = Color(0xFF006644);
  static const Color red = Color(0xFFFF4D4F);
  static const Color blue = Color(0xFF3B82F6);
  static const Color yellow = Color(0xFFFACC15);
  static const Color secondary = Color(0xFF5F259F);

  // ── Text ──
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0AAB8);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF3B4252);

  // ── Aliases (used across existing widgets) ──
  static const Color primary = green;
  static const Color accent = green;
  static const Color accentLight = greenSoft;
  static const Color primaryLight = surfaceSecondary;
  static const Color primaryDark = background;
  static const Color card = surface;
  static const Color profit = green;
  static const Color loss = red;
  static const Color success = green;
  static const Color error = red;
  static const Color warning = yellow;
  static const Color textHint = textMuted;
  static const Color shimmerBase = surfaceSecondary;
  static const Color shimmerHighlight = border;

  static const LinearGradient heroGradientLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFFAFAFA)],
  );

  static const LinearGradient heroGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF141B2B), Color(0xFF0F1520)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00C853), Color(0xFF00E676)],
  );

  // Chart gradient fill
  static const LinearGradient chartFillGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x4000C805), Color(0x0000C805)],
  );

  static const LinearGradient greenGlowGradient = LinearGradient(
    colors: [Color(0x3300C805), Color(0x0000C805)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Legacy alias — maps to dark surface gradient
  static const LinearGradient paytmHeaderGradient = LinearGradient(
    colors: [surface, surfaceSecondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [surfaceSecondary, surface],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
