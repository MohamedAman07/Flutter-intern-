// lib/src/theme/app_theme.dart
import 'package:flutter/material.dart';

/// Central token system for HyperMart UI.
/// Every color, radius, and spacing comes from here — nothing hardcoded in widgets.
class AppColors {
  AppColors._();

  // Brand
  static const teal        = Color(0xFF00B4A6);
  static const tealLight   = Color(0xFF4DD0C4);
  static const orange      = Color(0xFFF97316);
  static const coral       = Color(0xFFFF5A5A);
  static const purple      = Color(0xFF9B59B6);
  static const blue        = Color(0xFF3B82F6);
  static const green       = Color(0xFF10B981);

  // Backgrounds
  static const scaffoldBg  = Color(0xFFF5F7FA);
  static const cardBg      = Colors.white;
  static const chipBg      = Color(0xFFF9FAFB);

  // Text
  static const textPrimary   = Color(0xFF1A1A2E);
  static const textSecondary = Color(0xFF6B7280);

  // Accents
  static const starColor   = Color(0xFFFBBF24);
  static const divider     = Color(0xFFE5E7EB);
}

class AppRadius {
  AppRadius._();
  static const sm   = 8.0;
  static const md   = 12.0;
  static const lg   = 16.0;
  static const xl   = 20.0;
  static const full = 999.0;
}

class AppSpacing {
  AppSpacing._();
  static const xs  = 4.0;
  static const sm  = 8.0;
  static const md  = 16.0;
  static const lg  = 24.0;
  static const xl  = 32.0;
}

/// Material 3 light theme wired to the brand palette.
ThemeData buildLightTheme() {
  return ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.teal,
    scaffoldBackgroundColor: AppColors.scaffoldBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardBg,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
    ),
  );
}


ThemeData buildDarkTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorSchemeSeed: AppColors.teal,
    scaffoldBackgroundColor: const Color(0xFF0F1117),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A1D23),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
  );
}