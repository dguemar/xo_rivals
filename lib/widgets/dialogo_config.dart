import 'package:flutter/material.dart';
import 'package:xo_rivals/constantes/constantes.dart';

void mostrarDialogoConfig(BuildContext context, {required ThemeMode themeMode, required ValueChanged<ThemeMode> onThemeChanged, required String idioma, required ValueChanged<String> onIdiomaChanged}) {
    // Variable local para que el SegmentedButton se actualice dentro del diálogo, por eso se usa StatefulBuilder
        ThemeMode seleccion = themeMode;
        String idiomaSeleccionado = idioma;
    
    showDialog(
      context: context,
      builder: (context) {

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(AppTextos.get(idiomaSeleccionado, 'configuracion')),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppTextos.get(idiomaSeleccionado, 'tema_app')),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.light,
                          label: Text(AppTextos.get(idiomaSeleccionado, 'claro')),
                        ),

                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.dark,
                          label: Text(AppTextos.get(idiomaSeleccionado, 'oscuro')),
                        ),
                      ],
                      selected: <ThemeMode>{seleccion},
                      onSelectionChanged: (Set<ThemeMode> newSelection) {
                        setDialogState(() {
                          seleccion = newSelection.first;
                        });
                        // Llamamos a la función que nos pasó main.dart
                        onThemeChanged(seleccion);
                      },
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(AppTextos.get(idiomaSeleccionado, 'idioma')),

                  SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      segments: const [
                        ButtonSegment<String>(
                          value: 'es',
                          label: Text('Español'),
                        ),
                        
                        ButtonSegment<String>(
                          value: 'en',
                          label: Text('English'),
                        ),
                      ],
                      selected: <String>{idiomaSeleccionado},
                      onSelectionChanged: (Set<String> newSelection) {
                        setDialogState(() {
                          idiomaSeleccionado = newSelection.first;
                        });
                        onIdiomaChanged(idiomaSeleccionado);
                      },
                      )
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(AppTextos.get(idiomaSeleccionado, 'cerrar')),
                ),
              ],
            );
          },
        );
      },
    );
  }