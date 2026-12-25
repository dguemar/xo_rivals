import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';

class JuegoScreen extends StatefulWidget {
  final String nombreJ1;
  final String avatarJ1;
  final String nombreJ2;
  final String avatarJ2;
  final String mapaFondo;
   
  const JuegoScreen({Key? key, required this.nombreJ1, required this.avatarJ1, required this.nombreJ2, required this.avatarJ2, required this.mapaFondo}) : super(key: key);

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

  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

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
        break;
      }
    }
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
                        if (tablero[index]==null && casillasGanadoras.isEmpty){
                          if(turno){
                            if(fichasJ1.length==3){
                              tablero[fichasJ1[0]]=null;
                              fichasJ1.removeAt(0);
                            }
                            tablero[index]=1;
                            fichasJ1.add(index);
                          }else{
                            if(fichasJ2.length==3){
                              tablero[fichasJ2[0]]=null;
                              fichasJ2.removeAt(0);
                            }
                            tablero[index]=2;
                            fichasJ2.add(index);
                          }
                          compruebaGanador();
                          turno=!turno;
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