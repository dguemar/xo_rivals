class AppTextos {
  static const Map<String, Map<String, String>> _valores = {
    'es': {
      // Home
      'selecciona_modo': 'Selecciona el modo de juego',
      'dos_jugadores': 'Dos jugadores',
      'contra_ia': 'Contra la IA',
      'nivel_dificultad': 'Nivel de dificultad',
      'elige_dificultad': 'Elige la dificultad para comenzar a jugar',
      'facil': 'Fácil',
      'medio': 'Medio',
      'dificil': 'Difícil',

      // Configuración
      'configuracion': 'Configuración',
      'tema_app': 'Tema',
      'claro': 'Claro',
      'oscuro': 'Oscuro',
      'idioma': 'Idioma',
      'cerrar': 'Cerrar',

      // Jugadores
      'configura_partida': 'Configura tu partida',
      'jugador_1': 'Jugador 1',
      'jugador_2': 'Jugador 2',
      'oponente_ia': 'Oponente IA',
      'nombre_j1': 'Nombre del Jugador 1',
      'nombre_j2': 'Nombre del Jugador 2',
      'introduce_nombre': 'Introduce un nombre',
      'ia_automatica': 'La IA jugará automáticamente',
      'elige_avatar': 'Elige tu avatar',
      'mapa': 'Mapa',
      'comenzar_juego': 'Comenzar juego',

      // Juego
      'turno_de': 'Turno de',
      'reiniciar_juego': 'Reiniciar juego',
      'volver_menu': 'Volver al menú',
      'tenemos_ganador': '¡Tenemos un ganador!',
      'ha_ganado_en': 'ha ganado en',
      'movimientos': 'movimientos',
      'jugar_de_nuevo': 'Jugar de nuevo',
    },
    'en': {
      // Home
      'selecciona_modo': 'Select game mode',
      'dos_jugadores': 'Two players',
      'contra_ia': 'Against AI',
      'nivel_dificultad': 'Difficulty level',
      'elige_dificultad': 'Choose a difficulty to start playing',
      'facil': 'Easy',
      'medio': 'Medium',
      'dificil': 'Hard',

      // Configuración
      'configuracion': 'Settings',
      'tema_app': 'App theme',
      'claro': 'Light',
      'oscuro': 'Dark',
      'idioma': 'Language',
      'cerrar': 'Close',

      // Jugadores
      'configura_partida': 'Set up your match',
      'jugador_1': 'Player 1',
      'jugador_2': 'Player 2',
      'oponente_ia': 'AI Opponent',
      'nombre_j1': 'Player 1 name',
      'nombre_j2': 'Player 2 name',
      'introduce_nombre': 'Enter a name',
      'ia_automatica': 'The AI will play automatically',
      'elige_avatar': 'Choose your avatar',
      'mapa': 'Map',
      'comenzar_juego': 'Start game',

      // Juego
      'turno_de': 'Turn of',
      'reiniciar_juego': 'Restart game',
      'volver_menu': 'Back to menu',
      'tenemos_ganador': 'We have a winner!',
      'ha_ganado_en': 'won in',
      'movimientos': 'moves',
      'jugar_de_nuevo': 'Play again',
    },
  };

  static String get(String idioma, String clave) {
    return _valores[idioma]?[clave] ?? clave;
  }
}