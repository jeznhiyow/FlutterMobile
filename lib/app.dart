import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'features/navigation/main_screen.dart';

class RiskBoxApp extends StatelessWidget {
  const RiskBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: darkTheme,
      home: const MainScreen(),
    );
  }
}