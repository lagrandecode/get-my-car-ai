import 'package:flutter/material.dart';

void main() {
  runApp(const GetMyCarApp());
}

class GetMyCarApp extends StatelessWidget {
  const GetMyCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Get My Car AI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get My Car AI'),
      ),
      body: const Center(
        child: Text('Vehicle Intelligence Platform'),
      ),
    );
  }
}
