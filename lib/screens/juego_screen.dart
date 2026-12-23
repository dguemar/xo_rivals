import 'package:flutter/material.dart';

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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FloatingActionButton(
          onPressed: () {
            print(widget.nombreJ1);
            print(widget.avatarJ1);
            print(widget.nombreJ2);
            print(widget.avatarJ2);
            print(widget.mapaFondo);
          },
        
        ),
      )
    );
  }
}