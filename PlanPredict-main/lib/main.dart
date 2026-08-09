import 'package:flutter/material.dart';
import 'screens/main_wrapper.dart';

void main() {
  runApp(const PlantDocApp());
}

class PlantDocApp extends StatelessWidget {
  const PlantDocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlantDoc Vision',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const MainWrapper(),
    );
  }
}