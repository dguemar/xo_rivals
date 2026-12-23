import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';
import 'package:xo_rivals/screens/jugadores_screen.dart';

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
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () => {}, 
                    icon: Icon(Icons.settings, size: 40,)
                  ),
                  SizedBox(width: 5,)
                ],
              ),
              SizedBox(height: 30,),
              Image.asset(AppAssets.logo, height: 200,),
              SizedBox(height: 30,),
              Text(
                'Selecciona el modo de juego',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => JugadoresScreen())), 
                  child: Row(
                    children: [
                      Icon(Icons.sports_esports, size: 30,),
                      SizedBox(width: 10,),
                      Text('Dos jugadores')
                    ],
                  ),
                ),
              ),
              SizedBox(height: 14,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ElevatedButton(
                  onPressed: () => {}, 
                  child: Row(
                    children: [
                      Icon(Icons.memory, size: 30,),
                      SizedBox(width: 10,),
                      Text('Contra la IA')
                    ],
                  ),
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}