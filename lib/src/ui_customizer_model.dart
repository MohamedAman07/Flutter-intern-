import 'package:flutter/material.dart';
class UICustomizerModel {
  final String fontFamily;
  final Color backgroundColor;
  final Color cardColor;
  final Color buttonColor;
  final Color textColor;
  final bool isDarkMode;
  final double borderRadius;
  const UICustomizerModel({
    required this.fontFamily,
    required this.backgroundColor,
    required this.cardColor,
    required this.buttonColor,

    required this.textColor,
    required this.isDarkMode,
    required this.borderRadius,
  });
  factory UICustomizerModel.initial() {
    return const UICustomizerModel(
      fontFamily: 'Roboto',
      backgroundColor: Colors.white,
      cardColor: Colors.white,
      buttonColor: Colors.blue,
      textColor: Colors.black,
      isDarkMode: false,
      borderRadius: 12,
    );
  }
  UICustomizerModel copyWith({
    String? fontFamily,
    Color? backgroundColor,
    Color? cardColor,
    Color? buttonColor,
    Color? textColor,
    bool? isDarkMode,
    double? borderRadius,
  }) {
    return UICustomizerModel(
      fontFamily: fontFamily ?? this.fontFamily,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      cardColor: cardColor ?? this.cardColor,
      buttonColor: buttonColor ?? this.buttonColor,
      textColor: textColor ?? this.textColor,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }
}