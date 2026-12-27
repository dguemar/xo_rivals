import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';
import 'package:xo_rivals/screens/screens.dart';

class HomeScreen extends StatefulWidget {
   
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool mostrarDificultad=false;
  String dificultad='medio';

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
                  onPressed: () {
                    mostrarDificultad=!mostrarDificultad;
                    setState(() {});
                  }, 
                  child: Row(
                    children: [
                      Icon(Icons.memory, size: 30,),
                      SizedBox(width: 10,),
                      Text('Contra la IA')
                    ],
                  ),
                  style: mostrarDificultad ? ElevatedButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.25)) : null,
                ),
              ),
              if(mostrarDificultad) ...[
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nivel de dificultad',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                          ),
                        ),
                        SizedBox(height: 5,),
                        Text(
                          'Elige la dificultad para comenzar a jugar',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white
                          ),
                        ),
                        SizedBox(height: 15,),
                        Container(
                          width: double.infinity,
                          child: SegmentedButton<String>(
                            emptySelectionAllowed: true,
                            segments: [
                              ButtonSegment<String>(
                                value: 'facil',
                                label: Text('Fácil')
                              ),
                              ButtonSegment<String>(
                                value: 'medio',
                                label: Text('Medio')
                              ),
                              ButtonSegment<String>(
                                value: 'dificil',
                                label: Text('Difícil')
                              ),
                            ], 
                            selected: <String>{dificultad},
                            onSelectionChanged: (Set<String> newSelection){
                              final String seleccionada = newSelection.isEmpty ? dificultad : newSelection.first;
  
                              Navigator.push(
                                context, 
                                MaterialPageRoute(
                                  builder: (context) => JugadoresScreen(
                                    contraIA: true, 
                                    dificultad: seleccionada,
                                  ),
                                ),
                              );

                              setState(() {
                                mostrarDificultad = false;
                                dificultad = 'medio';
                              });
                            },
                            style: SegmentedButton.styleFrom(
                              selectedBackgroundColor: Colors.white.withValues(alpha: 0.25),
                              selectedForegroundColor: Colors.white,
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white),
                            )
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ]
            ],
          )
        ),
      ),
    );
  }
}