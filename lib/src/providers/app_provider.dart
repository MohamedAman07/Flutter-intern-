// lib/src/providers/app_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';



class ThemeProvider extends ChangeNotifier {
  static const _key = 'theme_mode';
  ThemeMode _mode = ThemeMode.light;

  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  ThemeProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved == 'dark') {
      _mode = ThemeMode.dark;
      notifyListeners();
    }
  }

  Future<void> toggle() async {
    _mode = isDark ? ThemeMode.light : ThemeMode.dark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, isDark ? 'dark' : 'light');
    notifyListeners();
  }
}

/// Tracks cart quantities and total item count.
class CartProvider extends ChangeNotifier {
  final Map<String, int> _quantities = {};

  int get totalItems => _quantities.values.fold(0, (a, b) => a + b);

  int quantityOf(String id) => _quantities[id] ?? 0;

  void increment(ProductItem product) {
    _quantities[product.id] = (_quantities[product.id] ?? 0) + 1;
    product.quantity = _quantities[product.id]!;
    notifyListeners();
  }

  void decrement(ProductItem product) {
    final current = _quantities[product.id] ?? 0;
    if (current > 0) {
      _quantities[product.id] = current - 1;
      product.quantity = _quantities[product.id]!;
      notifyListeners();
    }
  }
}