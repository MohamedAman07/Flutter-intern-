import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ui_customizer_model.dart';
class UICustomizerProvider extends ChangeNotifier {
  UICustomizerModel _model = UICustomizerModel.initial();
  UICustomizerModel get model => _model;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _model = UICustomizerModel(
      fontFamily: prefs.getString('fontFamily') ?? 'Roboto',
      backgroundColor:
      Color(prefs.getInt('backgroundColor') ??

          Colors.white.value),
      cardColor:
      Color(prefs.getInt('cardColor') ?? Colors.white.value),
      buttonColor:
      Color(prefs.getInt('buttonColor') ?? Colors.blue.value),
      textColor:
      Color(prefs.getInt('textColor') ?? Colors.black.value),
      isDarkMode: prefs.getBool('isDarkMode') ?? false,
      borderRadius: prefs.getDouble('borderRadius') ?? 12,
    );
    notifyListeners();
  }
  Future<void> setFontFamily(String value) async {
    _model = _model.copyWith(fontFamily: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fontFamily', value);
    notifyListeners();
  }
  Future<void> setBackgroundColor(Color color) async {
    _model = _model.copyWith(backgroundColor: color);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('backgroundColor', color.value);
    notifyListeners();
  }
  Future<void> setCardColor(Color color) async {
    _model = _model.copyWith(cardColor: color);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('cardColor', color.value);
    notifyListeners();
  }
  Future<void> setButtonColor(Color color) async {
    _model = _model.copyWith(buttonColor: color);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('buttonColor', color.value);
    notifyListeners();
  }
  Future<void> setTextColor(Color color) async {
    _model = _model.copyWith(textColor: color);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('textColor', color.value);
    notifyListeners();
  }
  Future<void> setDarkMode(bool value) async {
    _model = _model.copyWith(isDarkMode: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    notifyListeners();
  }
  Future<void> setBorderRadius(double value) async {
    _model = _model.copyWith(borderRadius: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('borderRadius', value);
    notifyListeners();
  }
  Future<void> reset() async {
    _model = UICustomizerModel.initial();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}