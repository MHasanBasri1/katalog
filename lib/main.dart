import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PlugPro⚡',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDF7F3),
        primaryColor: const Color(0xFFFF9B44),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF9B44)),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}
