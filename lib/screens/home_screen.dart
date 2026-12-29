import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';
import 'package:xo_rivals/screens/screens.dart';
import 'package:xo_rivals/widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
  final String idioma;
  final ValueChanged<String> onIdiomaChanged;
   
  const HomeScreen({Key? key, required this.themeMode, required this.onThemeChanged, required this.idioma, required this.onIdiomaChanged}) : super(key: key);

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
          image: DecorationImage(
            image: AssetImage(widget.themeMode==ThemeMode.dark ? AppAssets.homeDark : AppAssets.homeLight), 
            fit: BoxFit.cover
          )
        ),
        child: SafeArea(
          child: Column(
            children: [
              // -----------------------------------------------------------------------------------------------------------------------------------
              // Cabecera y Botón de ajustes
              // -----------------------------------------------------------------------------------------------------------------------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () => mostrarDialogoConfig(context, themeMode: widget.themeMode, onThemeChanged: widget.onThemeChanged, idioma: widget.idioma, onIdiomaChanged: widget.onIdiomaChanged), 
                    icon: Icon(Icons.settings, size: 40,)
                  ),
                  SizedBox(width: 5,)
                ],
              ),

              SizedBox(height: 30,),

              Image.asset(AppAssets.logo, height: 200,),

              SizedBox(height: 30,),

              Text(
                AppTextos.get(widget.idioma, 'selecciona_modo'),
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20,),

              // -----------------------------------------------------------------------------------------------------------------------------------
              // Botón 2 Jugadores
              // -----------------------------------------------------------------------------------------------------------------------------------

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => JugadoresScreen(themeMode: widget.themeMode, onThemeChanged: widget.onThemeChanged, idioma: widget.idioma, onIdiomaChanged: widget.onIdiomaChanged))), 
                  child: Row(
                    children: [
                      Icon(Icons.sports_esports, size: 30,),
                      SizedBox(width: 10,),
                      Text(AppTextos.get(widget.idioma, 'dos_jugadores'))
                    ],
                  ),
                ),
              ),

              SizedBox(height: 14,),

              // -----------------------------------------------------------------------------------------------------------------------------------
              // Botón Contra la IA
              // -----------------------------------------------------------------------------------------------------------------------------------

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
                      Text(AppTextos.get(widget.idioma, 'contra_ia'))
                    ],
                  ),
                  style: mostrarDificultad ? ElevatedButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.25)) : null,
                ),
              ),

              // -----------------------------------------------------------------------------------------------------------------------------------
              // Selector de dificultad (visible al pulsar "Contra la IA")
              // -----------------------------------------------------------------------------------------------------------------------------------

              if(mostrarDificultad) ...[
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Theme.of(context).dividerColor, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTextos.get(widget.idioma, 'nivel_dificultad'),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5,),

                        Text(
                          AppTextos.get(widget.idioma, 'elige_dificultad'),
                          style: TextStyle(
                            fontSize: 13,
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
                                label: Text(AppTextos.get(widget.idioma, 'facil'))
                              ),
                              ButtonSegment<String>(
                                value: 'medio',
                                label: Text(AppTextos.get(widget.idioma, 'medio'),)
                              ),
                              ButtonSegment<String>(
                                value: 'dificil',
                                label: Text(AppTextos.get(widget.idioma, 'dificil'))
                              ),
                            ], 
                            selected: <String>{dificultad},
                            onSelectionChanged: (Set<String> newSelection){
                              final String seleccionada = newSelection.isEmpty ? dificultad : newSelection.first;
  
                              Navigator.push(
                                context, 
                                MaterialPageRoute(
                                  builder: (context) => JugadoresScreen(
                                    themeMode: widget.themeMode, 
                                    onThemeChanged: widget.onThemeChanged,
                                    idioma: widget.idioma, 
                                    onIdiomaChanged: widget.onIdiomaChanged,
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