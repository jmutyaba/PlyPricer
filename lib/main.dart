import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const PlyPricerApp());
}

class PlyPricerApp extends StatelessWidget {
  const PlyPricerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlyPricer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2196F3),
          surface: Color(0xFF1C1C1E),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
