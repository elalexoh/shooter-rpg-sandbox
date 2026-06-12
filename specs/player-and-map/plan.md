# Plan de Implementación: Player Controller y Mapa de Pruebas

**Basado en**: spec.md  
**Fecha**: 2026-06-11  

## Stack y Herramientas
- **Motor**: Godot 4.6 (Forward Plus)
- **Lenguaje**: GDScript con tipado estático (`float`, `Vector3`, `void`, etc.)
- **Motor de Física**: Jolt Physics 3D (para colisiones y movimiento de CharacterBody3D)

## Arquitectura
Para garantizar la extensibilidad futura (especialmente la transición de Primera Persona a Tercera Persona):
1. **Separación de Cámara (CameraPivot)**: El nodo `Camera3D` estará contenido dentro de un nodo `Node3D` intermedio (`CameraPivot`). Esto desacopla la rotación de la cámara del cuerpo físico y permite cambiar la posición de la cámara fácilmente para un modo TPS en el futuro sin alterar la lógica de movimiento.
2. **Estructura de Escena**:
   - `Player` (CharacterBody3D)
     - `CollisionShape3D` (Cápsula física de colisión)
     - `CameraPivot` (Node3D para rotación de pitch y soporte TPS futuro)
       - `Camera3D` (Cámara en primera persona)
3. **Mapeo de Entradas**: Configuración nativa en `project.godot` para los controles WASD, salto y escape.

## Archivos a Crear
| Archivo | Propósito |
|---------|-----------|
| [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd) | Script GDScript tipado que controla el movimiento del jugador, gravedad de Jolt y la rotación de la cámara mediante el ratón. |
| `scenes/player.tscn` | Escena del jugador estructurada con el `CharacterBody3D`, colisionador, pivote y cámara. |
| `scenes/map_sandbox.tscn` | Escena del mapa de pruebas que incluye suelo (`StaticBody3D`), rampa y cajas rígidas/estáticas para probar la navegación y colisiones. |

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot) | Añadir la sección `[input]` con las acciones `move_forward` (W), `move_backward` (S), `move_left` (A), `move_right` (D), `jump` (Space), y `ui_cancel` (Escape) para liberar el ratón. |

## Interfaces / Tipos Nuevos
No se definen clases complejas o tipos personalizados (interfaces) de momento, pero usaremos los siguientes tipos estándar de Godot 4:
- `CharacterBody3D` para el cuerpo físico del jugador.
- `Vector3` para la velocidad y orientación.
- `@export var speed: float = 7.0` y `@export var jump_velocity: float = 4.5` para fácil calibración en el inspector de Godot.

## Decisiones de Diseño
- **Decisión: Cámara independiente en Node3D (`CameraPivot`)**: Permite la transición fluida a TPS en el futuro moviendo la posición local de `Camera3D` hacia atrás y configurando un raycast para colisiones de cámara.
- **Decisión: Captura de Ratón**: Capturar el ratón en la inicialización (`Input.MOUSE_MODE_CAPTURED`) para facilitar el control de cámara FPS, con liberación al pulsar la tecla Escape (`Input.MOUSE_MODE_VISIBLE`).
- **Decisión: Físicas**: Utilizar `is_on_floor()` nativo de Godot para reiniciar la velocidad de salto, el cual es soportado eficientemente por Jolt Physics.

## Estrategia de Testing
- **Test manual en escena dedicada**: Lanzar la escena `map_sandbox.tscn` y validar:
  - Movimiento WASD fluido.
  - Rotación correcta de cámara sin "gimbal lock" (bloqueo de rotación superior/inferior).
  - Colisión robusta contra paredes, rampas y cajas en el mapa de pruebas.
  - Comportamiento correcto de gravedad.

## Riesgos Técnicos
- **Sensibilidad del ratón**: Configurar una sensibilidad inicial cómoda que pueda ser ajustada. Se implementará una variable exportada `@export var mouse_sensitivity: float = 0.002`.
