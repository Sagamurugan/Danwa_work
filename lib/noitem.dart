import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NoItemsPage(),
    );
  }
}

class NoItemsPage extends StatelessWidget {
  const NoItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Items"),
      ),
      body: const Center(
        child: NoItemsAnimationWidget(),
      ),
    );
  }
}

class NoItemsAnimationWidget extends StatelessWidget {
  const NoItemsAnimationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: 300,
      child: Lottie.network(
        'sandbox:/mnt/data/No Data Animation.json',
        fit: BoxFit.contain,
      ),
    );
  }
}
