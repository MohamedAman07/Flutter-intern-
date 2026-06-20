// example/lib/main.dart
//
// Runnable demo app that exercises the custom_ui_designer package.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:custom_ui_designer/custom_ui_designer.dart';



void main() => runApp(const MaterialApp(
    home: HyperMartHome(),
    debugShowCheckedModeBanner: false,
));


class HyperMartApp extends StatelessWidget {
  const HyperMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (_, themeProvider, __) {
          return MaterialApp(
            title: 'HyperMart',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.mode,
            theme: buildLightTheme(),
            darkTheme: buildDarkTheme(),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}