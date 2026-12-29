# XO Rivals
> **Olvida los empates. Aquí se lucha hasta el final**
> ¿Crees que dominas el tres en raya? Prueba a ganar cuando tu mejor jugada esté a punto de desaparecer. Reta a un amigo o atrévete con la IA en modo Difícil… si te atreves.

## Descripción

Aplicación de **tres en raya semi-infinito** desarrollada en **Flutter**.

Cada jugador puede tener un máximo de **3 fichas en el tablero** al mismo tiempo: al colocar la 4.ª ficha, la más antigua desaparece automáticamente. Para avisar al jugador antes de mover, su ficha más antigua parpadea suavemente.

## Características

- **Mecánica semi-infinita:** Sin empates eternos; cada jugador gestiona un máximo de 3 fichas en el tablero.
- **Aviso visual:** Animación de parpadeo suave (`FadeTransition`) para indicar qué ficha desaparecerá en el próximo turno.
- **Dos modos de juego:**
  - **Dos jugadores** (en el mismo dispositivo).
  - **Contra la IA** con 3 niveles de dificultad:
    - **Fácil:** movimientos aleatorios.
    - **Medio:** 60 % movimientos óptimos / 40 % aleatorios.
    - **Difícil:** algoritmo **Minimax con poda Alfa-Beta** adaptado a la regla de 3 fichas (profundidad 6).
- **Personalización:**
  - 5 avatares para elegir (sin repetir entre jugadores).
  - 5 mapas/fondos diferentes para el tablero.
- **Tema claro y oscuro:** Cambio dinámico desde los ajustes (`Icons.settings`) en el menú y durante la partida.
- **Multiidioma:** Soporte para **Español** e **Inglés**.
- **Orientación bloqueada** en vertical para una mejor experiencia de juego.

## 📁 Estructura del proyecto

```text
lib/
├── constantes/
│   ├── app_assets.dart      # Rutas de fondos, logo, avatares y mapas
│   ├── app_textos.dart      # Diccionario de traducciones (ES/EN)
│   └── constantes.dart
├── screens/
│   ├── home_screen.dart     # Menú principal y selector de dificultad
│   ├── jugadores_screen.dart# Configuración de nombres, avatares y mapa
│   ├── juego_screen.dart    # Tablero 3x3, turnos y animaciones
│   └── screens.dart
├── theme/
│   └── app_theme.dart       # Temas claro y oscuro centralizados
├── utilidades/
│   ├── ia_juego.dart        # Lógica de la IA (Minimax con poda Alfa-Beta)
│   └── utilidades.dart
├── widgets/
│   ├── dialogo_config.dart # Diálogo compartido de configuración (tema e idioma)
│   └── widgets.dart
└── main.dart