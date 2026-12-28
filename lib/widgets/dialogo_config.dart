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
                        onThemeChanged(seleccion);
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(AppTextos.get(idiomaSeleccionado, 'idioma')),
                  const SizedBox(height: 12),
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
                  child: const Text('Cerrar'),
                ),
              ],
            );
          },
        );
      },
    );
  }