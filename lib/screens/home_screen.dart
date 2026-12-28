import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';
import 'package:xo_rivals/screens/screens.dart';

class HomeScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
   
  const HomeScreen({Key? key, required this.themeMode, required this.onThemeChanged}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool mostrarDificultad=false;
  String dificultad='medio';

  void mostrarAjustes() {
    showDialog(
      context: context,
      builder: (context) {
        // Variable local para que el SegmentedButton se actualice dentro del diálogo, por eso se usa StatefulBuilder
        ThemeMode seleccion = widget.themeMode;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Configuración'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tema'),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.light,
                          label: Text('Claro'),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.dark,
                          label: Text('Oscuro'),
                        ),
                      ],
                      selected: <ThemeMode>{seleccion},
                      onSelectionChanged: (Set<ThemeMode> newSelection) {
                        setDialogState(() {
                          seleccion = newSelection.first;
                        });
                        // Llamamos a la función que nos pasó main.dart
                        widget.onThemeChanged(seleccion);
                      },
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cerrar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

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
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () => mostrarAjustes(), 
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
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Theme.of(context).dividerColor, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nivel de dificultad',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5,),
                        Text(
                          'Elige la dificultad para comenzar a jugar',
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