import 'dart:math';

import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';

class JuegoScreen extends StatefulWidget {
  final String nombreJ1;
  final String avatarJ1;
  final String nombreJ2;
  final String avatarJ2;
  final String mapaFondo;
  final bool contraIA;
  final String dificultad;
   
  const JuegoScreen({Key? key, required this.nombreJ1, required this.avatarJ1, required this.nombreJ2, required this.avatarJ2, required this.mapaFondo, required this.contraIA, required this.dificultad}) : super(key: key);

  @override
  State<JuegoScreen> createState() => _JuegoScreenState();
}

class _JuegoScreenState extends State<JuegoScreen> with SingleTickerProviderStateMixin{
  List<int?> tablero=[null, null, null, null, null, null, null, null, null,];
  final List<List<int>> combinacionesGanadoras= [[0,1,2], [3,4,5], [6,7,8], [0,3,6], [1,4,7], [2,5,8], [0,4,8], [2,4,6]];
  List<int> casillasGanadoras=[];
  bool turno=true;
  List<int> fichasJ1=[];
  List<int> fichasJ2=[];
  int intentosJ1=0;
  int intentosJ2=0;

  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

  void turnoIA() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      // Si saliste de la pantalla o ya hay ganador, no hacemos nada
      if (!mounted || casillasGanadoras.isNotEmpty) return;

      // Guardamos los índices de las casillas vacías
      List<int> vacias = [];
      for (int i = 0; i < tablero.length; i++) {
        if (tablero[i] == null) {
          vacias.add(i);
        }
      }

      if (vacias.isEmpty) return;

      // Elegimos una casilla aleatoria (Nivel Fácil)
      final int index = vacias[Random().nextInt(vacias.length)];

      if (fichasJ2.length == 3) {
        tablero[fichasJ2[0]] = null;
        fichasJ2.removeAt(0);
      }
      tablero[index] = 2;
      fichasJ2.add(index);
      intentosJ2++;

      compruebaGanador();
      if (casillasGanadoras.isEmpty) {
        turno = true; // Le devolvemos el turno al Jugador 1
      }
      setState(() {});
    });
  }

  @override
  void initState() {
    super.initState();
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true); // Va de opaco a transparente y vuelve en bucle

    // Va suavemente de opaco (1.0) a semitransparente (0.35)
    _blinkAnimation = Tween<double>(begin: 1.0, end: 0.20).animate(
      CurvedAnimation(
        parent: _blinkController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _blinkController.dispose();
    super.dispose();
  }

  bool parpadea(int index) {
    if(casillasGanadoras.isNotEmpty) return false;
    if(turno && fichasJ1.length == 3 && fichasJ1[0] == index) return true;
    if(!turno && fichasJ2.length == 3 && fichasJ2[0] == index) return true;
    return false;
  }

  void compruebaGanador(){
    int ganador=0;
    for (final c in combinacionesGanadoras){
      if(tablero[c[0]]==1 && tablero[c[1]]==1 && tablero[c[2]]==1){
        ganador=1;
      }else if (tablero[c[0]]==2 && tablero[c[1]]==2 && tablero[c[2]]==2){
        ganador=2;
      }

      if (ganador!=0){
        casillasGanadoras=c;
        final String nombre=ganador==1 ? widget.nombreJ1 : widget.nombreJ2;
        final String avatar=ganador==1 ? widget.avatarJ1 : widget.avatarJ2;
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) {
            mostrarGanador(nombre, avatar);
          }
        });
        break;
      }
    }
  }

  void mostrarGanador(String nombre, String avatar){
    int intentos;
    if(nombre==widget.nombreJ1){
      intentos=intentosJ1;
    }else{
      intentos=intentosJ2;
    }
    showDialog(
      context: context, 
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      builder: (context) {
        return AlertDialog(
          alignment: Alignment.bottomCenter,
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Colors.white, width: 1.5),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          contentPadding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
          actionsPadding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(avatar, height: 100,),
              Text('¡Tenemos un ganador!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 25)),
              Text('$nombre ha ganado en $intentos movimientos', style: TextStyle(color: Colors.white,))
            ],
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      tablero= [null, null, null, null, null, null, null, null, null];
                      turno=true;
                      casillasGanadoras=[];
                      fichasJ1=[];
                      fichasJ2=[];
                      intentosJ1=0;
                      intentosJ2=0;
                      setState(() {});
                    }, 
                    child: Text('Jugar de nuevo')
                  ),
                ),
                SizedBox(width: 10,),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      Navigator.pop(context);
                    }, 
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 44),
                    ),
                    child: Text('Volver al menú')
                  ),
                )
              ],
            ),
            
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    String jugadorActual=turno ? widget.nombreJ1 : widget.nombreJ2;
    String avatarActual=turno ? widget.avatarJ1 : widget.avatarJ2;
    
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(widget.mapaFondo), fit: BoxFit.cover)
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
              Image.asset(AppAssets.logo, height: 100,),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.70),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.transparent,
                      backgroundImage: AssetImage(avatarActual),
                    ),
                    SizedBox(width: 10,),
                    Text(
                      'Turno de $jugadorActual',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 10,),
              //-------------------------------------------------------------------------------------------------------------------
              //Tablero
              //-------------------------------------------------------------------------------------------------------------------
              AspectRatio( //Obliga a que todo lo que tenga dentro mantenga la misma proporción
                aspectRatio: 1, //El ancho es igual que el alto, guarda proporción 1:1 en cualquier tamaño de pantalla.
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(), // Evita que el tablero haga scroll
                  padding: EdgeInsets.all(5),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, //3 columnas por fila
                    crossAxisSpacing: 5,
                    mainAxisSpacing:5,
                  ),
                  itemCount: 9, //Se van a crear 9 casillas
                  itemBuilder: (context, index) {
                    return FloatingActionButton(
                      heroTag: 'casilla_$index',
                      onPressed: () {
                        // Si es contra la IA y no es tu turno, ignoramos el toque
                        if (widget.contraIA && !turno) return;

                        if (tablero[index]==null && casillasGanadoras.isEmpty){
                          if(turno){
                            if(fichasJ1.length==3){
                              tablero[fichasJ1[0]]=null;
                              fichasJ1.removeAt(0);
                            }
                            tablero[index]=1;
                            fichasJ1.add(index);
                            intentosJ1++;
                          }else{
                            if(fichasJ2.length==3){
                              tablero[fichasJ2[0]]=null;
                              fichasJ2.removeAt(0);
                            }
                            tablero[index]=2;
                            fichasJ2.add(index);
                            intentosJ2++;
                          }
                          compruebaGanador();
                          if (casillasGanadoras.isEmpty){
                            turno=!turno;
                            // Si toca IA y nadie ha ganado aún, la llamamos
                            if (widget.contraIA && !turno) {
                              turnoIA();
                            }
                          }
                          
                          setState(() {});
                        }
                      },
                      backgroundColor: casillasGanadoras.contains(index)
                          ? Colors.green.withValues(alpha: 0.70)
                          : Colors.black.withValues(alpha: 0.50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: casillasGanadoras.contains(index)
                          ? BorderSide(color: Colors.white, width: 2.5,)
                          : BorderSide(color: Colors.white70, width: 1.5,)
                      ),
                      child: tablero[index]==null 
                        ? null 
                        : Padding(
                          padding: const EdgeInsets.all(10),
                          child: parpadea(index) 
                            ? FadeTransition(
                                opacity: _blinkAnimation,
                                child: Image.asset(tablero[index]==1 ? widget.avatarJ1 : widget.avatarJ2,),
                              )
                            : Image.asset(tablero[index]==1 ? widget.avatarJ1 : widget.avatarJ2),
                        ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  spacing: 15,
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed:() {
                          tablero= [null, null, null, null, null, null, null, null, null];
                          turno=true;
                          casillasGanadoras=[];
                          fichasJ1=[];
                          fichasJ2=[];
                          intentosJ1=0;
                          intentosJ2=0;
                          setState(() {});
                        },
                        child: Text('Reiniciar juego')
                      )
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context), 
                        child: Text('Volver al menú'),
                        style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
                      )
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}