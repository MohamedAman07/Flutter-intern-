import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_screen.dart';
import 'package:custom_ui_designer/custom_ui_designer.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = UICustomizerProvider();
  await provider.initialize();
  runApp(
    ChangeNotifierProvider.value(

      value: provider,
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<UICustomizerProvider>(
      builder: (context, provider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter UI Customizer',
          theme: UICustomizerTheme.buildTheme(
            provider.model,
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}