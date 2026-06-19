import 'package:flutter/material.dart';
import 'ui_customizer_model.dart';

class UICustomizerTheme {
  static ThemeData buildTheme(UICustomizerModel model) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: model.buttonColor,
      brightness: model.isDarkMode ? Brightness.dark : Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: model.isDarkMode ? Brightness.dark : Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: model.backgroundColor,
      fontFamily: model.fontFamily,
      cardTheme: CardThemeData(
        color: model.cardColor,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(model.borderRadius),
        ),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: model.buttonColor,
        foregroundColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: model.buttonColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(model.borderRadius),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(model.borderRadius),
        ),
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: model.textColor),
        bodyMedium: TextStyle(color: model.textColor),
        titleLarge: TextStyle(
          color: model.textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
