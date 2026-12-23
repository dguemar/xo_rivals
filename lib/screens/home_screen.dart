import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';

class HomeScreen extends StatelessWidget {
   
  const HomeScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.homeDark), fit: BoxFit.cover)
        ),
      ),
    );
  }
}