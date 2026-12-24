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

class _JuegoScreenState extends State<JuegoScreen> {
  late final jugadorPrueba=widget.nombreJ1;
  @override
  Widget build(BuildContext context) {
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
                      backgroundImage: AssetImage(widget.avatarJ1),
                    ),
                    SizedBox(width: 10,),
                    Text(
                      'Turno de $jugadorPrueba',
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
                      heroTag: 'casilla_$index', //No entiendo muy bien su funcionamiento pero evita que pete al entrar
                      onPressed: () => {},
                      backgroundColor: Colors.black.withValues(alpha: 0.50),
                      shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: Colors.white70,
                        width: 1.5,
                      ),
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
                        onPressed: () => {}, 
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