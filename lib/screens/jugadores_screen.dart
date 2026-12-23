import 'package:flutter/material.dart';

import '../constantes/app_assets.dart';

class JugadoresScreen extends StatefulWidget {
   
  const JugadoresScreen({Key? key}) : super(key: key);

  @override
  State<JugadoresScreen> createState() => _JugadoresScreenState();
}

class _JugadoresScreenState extends State<JugadoresScreen> {
  final formKey=GlobalKey<FormState>();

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
                ),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.40),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Jugador 1',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            TextFormField(
                              decoration: InputDecoration(
                                hintText: 'Nombre del Jugador 1'
                              ),
                              validator: (value) {
                                if(value!.isEmpty){
                                  return 'Introduce un nombre';
                                }
                              },
                            ),
                            Text(
                              'Elige tu avatar',
                              style: TextStyle(fontSize: 14, color: Colors.white70),
                            ),
                            Row(
                              children: [
                                
                              ],
                            )
                          ],
                        ),
                      )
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