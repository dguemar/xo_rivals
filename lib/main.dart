import 'package:flutter/material.dart';
import 'package:xo_rivals/screens/screens.dart';
import 'package:xo_rivals/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XO Rivals',
      home: HomeScreen(),
      theme: AppTheme.darkTheme,
    );
  }
}