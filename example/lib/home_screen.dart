import 'package:flutter/material.dart';
import 'package:custom_ui_designer/custom_ui_designer.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UICustomizerProvider>().model;
    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Commerce Demo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const UICustomizerSettings()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: 8,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return Card(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_bag, size: 50),
                  const SizedBox(height: 10),
                  Text(
                    "Product ${index + 1}",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Buy Now"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      backgroundColor: model.backgroundColor,
    );
  }
}
