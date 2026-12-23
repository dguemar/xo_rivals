import 'package:flutter/material.dart';

import '../constantes/app_assets.dart';

class JugadoresScreen extends StatelessWidget {
   
  const JugadoresScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.setupDark), fit: BoxFit.cover)
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context), 
                      icon: Icon(Icons.arrow_back, size: 30,)
                    )
                  ],
                ),
                Image.asset(AppAssets.logo, height: 110,),
                Text(
                  'Configura los jugadores',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                )
              ],
            ),
          )
        ),
      ),
    );
  }
}