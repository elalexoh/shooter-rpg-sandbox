# Plan de Implementación: Maniobras Aéreas Avanzadas

**Basado en**: spec.md  
**Fecha**: 2026-06-12

## Stack y Herramientas
- Godot 4.6 (GDScript tipado estáticamente).
- Motor de físicas 3D integrado (Jolt).

## Arquitectura
Los cambios se integrarán directamente dentro del `PlayerController` (`player_controller.gd`) para mantener la simulación física centralizada y evitar la sobrecarga de comunicación entre nodos. Se añadirá soporte de SFX procedurales en `AudioSynth` y actualización de UI en `PlayerHUD`.

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd) | Añadir lógica de rebote (`perform_wall_bounce`), seguimiento de estados de rebote, y corregir la pérdida de velocidad en `apply_air_movement` manteniendo la magnitud del vector. |
| [audio_synth.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/audio_synth.gd) | Añadir síntesis procedural `generate_bounce_sound() -> AudioStreamWAV` con una frecuencia tonal ascendente lo-fi. |
| [player_hud.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_hud.gd) | Agregar la lectura del temporizador de rebote para mostrar `"REBOTE EN PARED"` en el `StateLabel`. |

## Interfaces / Tipos Nuevos
No se requieren tipos nuevos complejos; se implementan variables internas tipadas en `player_controller.gd`:
```gdscript
var can_wall_bounce: bool = false
var wall_bounce_timer: float = 0.0
```

## Decisiones de Diseño
- **Redirección Aérea con pérdida controlada**:
  - Modificar `apply_air_movement` para calcular la pérdida de velocidad de la interpolación lineal clásica y recuperar la mayor parte (ej: el 75%), dejando una pérdida menor y controlada para conservar el dinamismo físico sin perder la aceleración de golpe.
- **Detección de pared nativa**: Utilizaremos `is_on_wall()` y `get_wall_normal()` de `CharacterBody3D`, que son actualizados por `move_and_slide()`. Esto evita tener que lanzar múltiples raycasts de detección manual, aprovechando las físicas eficientes de Jolt.

## Estrategia de Testing
- Verificación visual y física en la escena de sandbox probando la fluidez de saltar, girar la cámara y realizar el rebote con éxito en muros planos de 8 metros de altura.

## Riesgos Técnicos
- **Atravesamiento de paredes**: Al dar un impulso potente hacia afuera de la pared, la física podría forzar al jugador a incrustarse en esquinas o salientes. Se soluciona asegurando que el vector de salida apunte siempre en dirección de la normal de la pared (alejándose de ella).
