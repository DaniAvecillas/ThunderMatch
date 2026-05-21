import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ThunderMatchApp());
}

class ThunderMatchApp extends StatelessWidget {
  const ThunderMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ThunderMatch - Sports Edition',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
