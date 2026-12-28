import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:xo_rivals/screens/screens.dart';
import 'package:xo_rivals/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  String _idioma = 'es';

  void _cambiarTema(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  void _cambiarIdioma(String nuevoIdioma) {
    setState(() {
      _idioma = nuevoIdioma;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XO Rivals',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: HomeScreen(themeMode: _themeMode,onThemeChanged: _cambiarTema, idioma: _idioma, onIdiomaChanged: _cambiarIdioma,),
    );
  }
}