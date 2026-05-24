import 'package:flutter/material.dart';
import 'screens/theme.dart';
import 'screens/main_layout.dart';

// main function to run my app
void main() {
  runApp(PremiumWellnessApp());
}

class PremiumWellnessApp extends StatelessWidget {
  const PremiumWellnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Premium Wellness',
      debugShowCheckedModeBanner: false, // hide the debug banner
      theme: AppTheme.lightTheme,
      initialRoute: '/main',
      routes: {
        '/main': (context) => MainLayout(),
      },
    );
  }
}
