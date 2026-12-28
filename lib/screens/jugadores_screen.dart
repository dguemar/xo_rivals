import 'package:flutter/material.dart';
import '../constantes/app_assets.dart';
import 'package:xo_rivals/screens/screens.dart';


class JugadoresScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
  final String idioma;
  final ValueChanged<String> onIdiomaChanged;
  final bool contraIA;
  final String dificultad;
  
   
  const JugadoresScreen({Key? key, required this.themeMode, required this.onThemeChanged, required this.idioma, required this.onIdiomaChanged, this.contraIA=false, this.dificultad='medio'}) : super(key: key);

  @override
  State<JugadoresScreen> createState() => _JugadoresScreenState();
}

class _JugadoresScreenState extends State<JugadoresScreen> {
  final formKey=GlobalKey<FormState>();
  
  final Map<String,String> formValues={
      'nombreJ1':"",
      'avatarJ1':AppAssets.avatarPirata,
      'nombreJ2':"",
      'avatarJ2':AppAssets.avatarRobot,
      'figMapa':AppAssets.figMapBarco,
      'mapaFondo':AppAssets.mapBarco
    };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(widget.themeMode== ThemeMode.dark ? AppAssets.setupDark : AppAssets.setupLight), 
          fit: BoxFit.cover
        )
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context), 
                      icon: Icon(Icons.arrow_back, size: 30,)
                    ),
                    Image.asset(AppAssets.logo, height: 60,),
                    SizedBox(width: 40,)
                  ],
                ),
                //Image.asset(AppAssets.logo, height: 110,),
                Text(
                  'Configura tu partida',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15,),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      //-------------------------------------------------------------------------------------------------------------------
                      //Tarjeta Jugador 1
                      //-------------------------------------------------------------------------------------------------------------------
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Theme.of(context).dividerColor, width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Jugador 1',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10,),
                            TextFormField(
                              decoration: InputDecoration(
                                hintText: 'Nombre del Jugador 1'
                              ),
                              onChanged: (value) => formValues['nombreJ1'] = value,
                              validator: (value) {
                                if(value!.isEmpty){
                                  return 'Introduce un nombre';
                                }
                              },
                            ),
                            SizedBox(height: 10,),
                            Text(
                              'Elige tu avatar',
                              style: TextStyle(fontSize: 14),
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                for(final a in AppAssets.avatares)
                                  Opacity(
                                    opacity: a==formValues['avatarJ2'] ? 0.3:1.0,
                                    child: CircleAvatar(
                                      backgroundImage: AssetImage(a),
                                      radius: a==formValues['avatarJ1'] ? 35:30,
                                      backgroundColor: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          if(a==formValues['avatarJ2']){
                                            null;
                                          }else{
                                            formValues['avatarJ1']=a;
                                            setState(() {
                                              
                                            });
                                          }
                                        },
                                      ),
                                    ),
                                  )
                              ],
                            )
                          ],
                        ),
                      ),

                      SizedBox(height: 15,),

                      //-------------------------------------------------------------------------------------------------------------------
                      //Tarjeta Jugador 2
                      //-------------------------------------------------------------------------------------------------------------------
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Theme.of(context).dividerColor, width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.contraIA ? 'Oponente IA' : 'Jugador 2',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10,),
                            if(widget.contraIA)
                              Text('La IA jugará automáticamente')
                            else
                              TextFormField(
                                decoration: InputDecoration(
                                  hintText: 'Nombre del Jugador 2'
                                ),
                                onChanged: (value) => formValues['nombreJ2'] = value,
                                validator: (value) {
                                  if(value!.isEmpty){
                                    return 'Introduce un nombre';
                                  }
                                },
                              ),
                            SizedBox(height: 10,),
                            Text(
                              'Elige tu avatar',
                              style: TextStyle(fontSize: 14),
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                for(final a in AppAssets.avatares)
                                  Opacity(
                                    opacity: a==formValues['avatarJ1'] ? 0.3:1.0,
                                    child: CircleAvatar(
                                      backgroundImage: AssetImage(a),
                                      radius: a==formValues['avatarJ2'] ? 35:30,
                                      backgroundColor: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          if(a==formValues['avatarJ1']){
                                            null;
                                          }else{
                                            formValues['avatarJ2']=a;
                                            setState(() {});
                                          }
                                        },
                                      ),
                                    ),
                                  )
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 15,),
                      //-------------------------------------------------------------------------------------------------------------------
                      //Tarjeta Mapas
                      //-------------------------------------------------------------------------------------------------------------------
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Theme.of(context).dividerColor, width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mapa',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                for (int i = 0; i < AppAssets.figMapas.length; i++)
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        formValues['figMapa'] = AppAssets.figMapas[i];
                                        formValues['mapaFondo'] = AppAssets.mapas[i];
                                      });
                                    },
                                    child: Image.asset(
                                      AppAssets.figMapas[i], 
                                      height: AppAssets.figMapas[i] == formValues['figMapa'] ? 70:60,
                                    ),
                                  ),
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: TextButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => JuegoScreen(
                                themeMode: widget.themeMode, 
                                onThemeChanged: widget.onThemeChanged,
                                idioma: widget.idioma, 
                                onIdiomaChanged: widget.onIdiomaChanged,
                                nombreJ1: formValues['nombreJ1']!, 
                                avatarJ1: formValues['avatarJ1']!, 
                                nombreJ2: widget.contraIA ? 'IA' : formValues['nombreJ2']!, 
                                avatarJ2: formValues['avatarJ2']!, 
                                mapaFondo: formValues['mapaFondo']!,
                                contraIA: widget.contraIA,
                                dificultad: widget.dificultad,
                              ),));
                            }
                          },
                          child: const Text('Comenzar juego'),
                        ),
                      ),
                    ],
                  )
                )
              ],
            ),
          )
        ),
      ),
    );
  }
}