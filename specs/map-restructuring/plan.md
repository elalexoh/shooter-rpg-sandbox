# Plan de Implementación: Reestructuración de Mapa en 5 Habitaciones

**Basado en**: spec.md  
**Fecha**: 2026-06-11

## Stack y Herramientas
- **Motor**: Godot Engine 4.6.
- **Físicas y Colisiones**: CSG (Constructive Solid Geometry) de Godot con `use_collision = true`.
- **Materiales**: Shader triplanar de cuadrícula retro (`prototype_grid.gdshader`).

## Arquitectura
El mapa de 60m x 60m se dividirá de forma simétrica utilizando paneles de pared CSGBox3D. 
- Crearemos una **Sala Central** de $14\text{m} \times 14\text{m}$ (delimitada por $X \in [-7, 7]$ y $Z \in [-7, 7]$).
- Las cuatro paredes principales se extenderán hasta los bordes del mapa ($30\text{m}$ y $-30\text{m}$).
- Cada pared de separación tendrá una abertura de puerta de $4\text{m}$ de ancho en el centro para permitir el tránsito del jugador.
- Reubicaremos todos los elementos interactivos, enemigos y estructuras físicas en sus respectivas habitaciones perimetrales.

## Archivos a Crear
Ninguno.

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn) | Restructurar la geometría del nivel añadiendo las paredes divisorias y reubicando las entidades. |

## Interfaces / Tipos Nuevos
Ninguno.

## Decisiones de Diseño
### Geometría de las Paredes Divisorias (dentro de CSGCombiner3D)
Para formar la cruz y las aberturas usaremos:
- **Paredes Norte (Z = -7)**:
  - Izquierda: `Position: (-18.5, 4.0, -7.0)`, `Size: (23, 8, 1)`
  - Derecha: `Position: (18.5, 4.0, -7.0)`, `Size: (23, 8, 1)`
  - Abertura (Luz de Puada): libre de $X = -7$ a $X = 7$ (donde está el Lobby).
- **Paredes Sur (Z = 7)**:
  - Izquierda: `Position: (-18.5, 4.0, 7.0)`, `Size: (23, 8, 1)`
  - Derecha: `Position: (18.5, 4.0, 7.0)`, `Size: (23, 8, 1)`
- **Paredes Oeste (X = -7)**:
  - Superior: `Position: (-7.0, 4.0, -18.5)`, `Size: (1, 8, 23)`
  - Inferior: `Position: (-7.0, 4.0, 18.5)`, `Size: (1, 8, 23)`
- **Paredes Este (X = 7)**:
  - Superior: `Position: (7.0, 4.0, -18.5)`, `Size: (1, 8, 23)`
  - Inferior: `Position: (7.0, 4.0, 18.5)`, `Size: (1, 8, 23)`

### Reubicación de Entidades
1. **Jugador**: `Position: (0.0, 0.1, 0.0)` (Centro del Lobby).
2. **Habitación Norte (Entrenamiento)**:
   - Plataforma elevada: `Position: (0.0, 3.5, -20.0)`, `Size: (20, 1, 12)`
   - Rampa invisible: `Position: (-6.0, 2.0, -21.0)`
   - Peldaños (Steps 1 al 16): Desplazados en Z restando **-22.0 metros** a sus coordenadas originales.
3. **Habitación Este (Dummys)**:
   - StaticDummy: `Position: (22.0, 0.0, -3.0)`
   - MovingDummy: `Position: (22.0, 0.0, 3.0)` (Rango de oscilación en X: de 18 a 26).
4. **Habitación Sur (Interactuables)**:
   - NPC Instructor Kael: `Position: (0.0, 0.0, 18.0)`
   - InteractableSign (Cartel): `Position: (-3.0, 0.0, 14.0)`
5. **Habitación Oeste (Vacía)**:
   - Sin entidades.

## Estrategia de Testing
- **Manual**:
  - Iniciar el juego en el Lobby.
  - Verificar que el jugador colisiona correctamente con las nuevas paredes internas.
  - Entrar a la Habitación Norte y comprobar que la escalera física, escalones y plataformas funcionan exactamente igual.
  - Entrar a la Habitación Este y verificar que los dummys reciben daño y muestran números flotantes.
  - Entrar a la Habitación Sur y comprobar los diálogos con el NPC y el cartel.
