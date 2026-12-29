import 'dart:math';

class IAJuego {
  static const List<List<int>> _combinacionesGanadoras = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  /// Calcula la casilla donde jugará la IA según la dificultad ('facil', 'medio', 'dificil')
  static int calcularMovimiento({
    required List<int?> tablero,
    required List<int> fichasJ1,
    required List<int> fichasJ2,
    required String dificultad,
  }) {
    final List<int> vacias = [];
    for (int i = 0; i < tablero.length; i++) {
      if (tablero[i] == null) {
        vacias.add(i);
      }
    }

    if (dificultad == 'dificil') {
      return _mejorMovimientoIA(tablero, fichasJ1, fichasJ2, vacias);
    } else if (dificultad == 'medio') {
      // Modo medio: 60% de probabilidad de jugar óptimo, 40% aleatorio
      if (Random().nextDouble() < 0.6) {
        return _mejorMovimientoIA(tablero, fichasJ1, fichasJ2, vacias);
      } else {
        return vacias[Random().nextInt(vacias.length)];
      }
    } else {
      return vacias[Random().nextInt(vacias.length)];
    }
  }

  /// Devuelve el mejor índice de casilla posible para la IA (Jugador 2)
  static int _mejorMovimientoIA(
    List<int?> tablero,
    List<int> fichasJ1,
    List<int> fichasJ2,
    List<int> vacias,
  ) {
    int mejorPuntuacion = -1000;
    int mejorMovimiento = vacias.first;
    const int maxProfundidad = 6;

    for (final mov in vacias) {
      List<int?> simTablero = List.from(tablero);
      List<int> simJ1 = List.from(fichasJ1);
      List<int> simJ2 = List.from(fichasJ2);

      if (simJ2.length == 3) {
        simTablero[simJ2[0]] = null;
        simJ2.removeAt(0);
      }
      simTablero[mov] = 2;
      simJ2.add(mov);

      int puntuacion = _minimax(
        simTablero,
        simJ1,
        simJ2,
        maxProfundidad - 1,
        false,
        -1000,
        1000,
      );

      if (puntuacion > mejorPuntuacion) {
        mejorPuntuacion = puntuacion;
        mejorMovimiento = mov;
      }
    }

    return mejorMovimiento;
  }

  /// Algoritmo Minimax con poda Alfa-Beta adaptado a la regla de las 3 fichas
  static int _minimax(
    List<int?> t,
    List<int> j1,
    List<int> j2,
    int profundidad,
    bool esTurnoIA,
    int alfa,
    int beta,
  ) {
    int ganador = _evaluarGanador(t);
    if (ganador == 2) return 100 + profundidad;
    if (ganador == 1) return -100 - profundidad;
    if (profundidad == 0) return 0;

    List<int> vacias = [];
    for (int i = 0; i < 9; i++) {
      if (t[i] == null) vacias.add(i);
    }

    if (esTurnoIA) {
      int maxEval = -1000;
      for (final mov in vacias) {
        List<int?> sigT = List.from(t);
        List<int> sigJ2 = List.from(j2);

        if (sigJ2.length == 3) {
          sigT[sigJ2[0]] = null;
          sigJ2.removeAt(0);
        }
        sigT[mov] = 2;
        sigJ2.add(mov);

        int eval = _minimax(sigT, List.from(j1), sigJ2, profundidad - 1, false, alfa, beta);
        maxEval = max(maxEval, eval);
        alfa = max(alfa, eval);
        if (beta <= alfa) break;
      }
      return maxEval;
    } else {
      int minEval = 1000;
      for (final mov in vacias) {
        List<int?> sigT = List.from(t);
        List<int> sigJ1 = List.from(j1);

        if (sigJ1.length == 3) {
          sigT[sigJ1[0]] = null;
          sigJ1.removeAt(0);
        }
        sigT[mov] = 1;
        sigJ1.add(mov);

        int eval = _minimax(sigT, sigJ1, List.from(j2), profundidad - 1, true, alfa, beta);
        minEval = min(minEval, eval);
        beta = min(beta, eval);
        if (beta <= alfa) break;
      }
      return minEval;
    }
  }

  /// Comprueba ganador en un tablero simulado sin afectar a la UI
  static int _evaluarGanador(List<int?> t) {
    for (final c in _combinacionesGanadoras) {
      if (t[c[0]] == 1 && t[c[1]] == 1 && t[c[2]] == 1) return 1;
      if (t[c[0]] == 2 && t[c[1]] == 2 && t[c[2]] == 2) return 2;
    }
    return 0;
  }
}