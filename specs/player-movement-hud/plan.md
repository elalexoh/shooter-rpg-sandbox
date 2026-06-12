# Plan de Implementación: HUD de Combate y Mecánicas Avanzadas de Movimiento

**Basado en**: spec.md  
**Fecha**: 2026-06-11

## Stack y Herramientas
- **Motor**: Godot Engine 4.6 (Forward Plus).
- **Lenguaje**: GDScript con tipado estático obligatorio.
- **Nodos**: `RayCast3D` (detección de techo), `CanvasLayer` + `Control` (HUD con ProgressBar y Label), `Tween` de Godot para transiciones suaves de cámara y encogimiento.

## Arquitectura
- **Estado del Jugador (Model)**:
  - Mantendremos las estadísticas de Salud y Escudo en `player_controller.gd`.
  - La munición estará almacenada en el nodo `WeaponController` para conservar la modularidad del arma.
- **Máquina de Estados de Movimiento**:
  - Integraremos estados adicionales en `player_controller.gd`: `STANDARD` (caminar), `SPRINTING`, `CROUCHING` y `SLIDING`.
  - La lógica física de fricción y aceleración se adaptará dinámicamente según el estado actual del jugador.
- **HUD Reactivo**:
  - Crearemos un nodo/script `player_hud.gd` acoplado al CanvasLayer del jugador. Este script consultará las variables de estado del jugador y del controlador del arma en su `_process` (o mediante señales de actualización) para actualizar el HUD en pantalla.

## Archivos a Crear
| Archivo | Propósito |
|---------|-----------|
| `scripts/player_hud.gd` | Controlador del HUD: actualiza dinámicamente las barras de vida/escudo y el contador de munición. |

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| `scenes/player.tscn` | Añadir el HUD al `WeaponUI` (CanvasLayer), el `RayCast3D` superior (`CeilingRayCast`) para evitar levantarse si hay un techo bajo, y configurar colisiones. |
| `scripts/player_controller.gd` | Añadir variables de estadísticas (HP, escudo), soporte para sprintar, agacharse, lógica física de deslizamiento por inercia (slide), y salto potenciado (slide-jump). |
| `scripts/weapon_controller.gd` | Añadir el sistema de cargador/munición: restar munición por disparo, retrasar el disparo si se está recargando, y simular la recarga cuando el cargador llega a 0. |
| `project.godot` | Agregar las nuevas entradas `sprint` (Shift) y `crouch` (Ctrl). |
| `scripts/settings_manager.gd` | Añadir `sprint` y `crouch` a las variables de configuración del proyecto. |
| `scripts/settings_menu.gd` y `.tscn` | Añadir botones en la UI de ajustes para remapear Sprint y Agachado. |

## Interfaces / Tipos Nuevos
No se requieren interfaces complejas. Se añadirán propiedades y métodos de control de estado en `player_controller.gd` y `weapon_controller.gd`:
```gdscript
# En player_controller.gd
var health: float = 100.0
var max_health: float = 100.0
var shield: float = 50.0
var max_shield: float = 100.0

var is_sprinting: bool = false
var is_crouching: bool = false
var is_sliding: bool = false
var slide_timer: float = 0.0
var slide_dir: Vector3 = Vector3.ZERO
```

```gdscript
# En weapon_controller.gd
var max_ammo: int = 30
var current_ammo: int = 30
var reserve_ammo: int = 90
var is_reloading: bool = false
```

## Decisiones de Diseño
- **Reducción Física del CapsuleShape3D**: En lugar de escalar el nodo jugador por completo (lo cual deforma el arma y la cámara de forma inapropiada), modificaremos el `height` del `CapsuleShape3D` del `CollisionShape3D` y ajustaremos el Y offset de su transform para mantener la base del cuerpo pegada al suelo.
- **Inercia y Fricción en Slide**: Durante el deslizamiento, apagaremos la fricción estándar y aplicaremos una inercia alta que decae con el tiempo (`slide_timer`). Al saltar, cancelaremos el slide y transferiremos el vector horizontal de inercia directamente al estado aéreo, aplicando un multiplicador vertical al salto de `1.2x`.
- **Efecto de Inclinación de Cámara (Tilt)**: Al deslizarse, modificaremos el eje Z de la cámara (`camera.rotation.z`) simulando la inclinación del cuerpo.

## Estrategia de Testing
- **Pruebas de Movimiento**:
  1. Verificar que al correr (`Shift` + `W`) el personaje se desplaza un 50% más rápido.
  2. Presionar `Ctrl` estando parado y verificar que la cámara baja y el jugador se mueve lento.
  3. Presionar `Ctrl` al sprintar y verificar que el jugador se desliza rápidamente y la cámara se inclina, deteniéndose gradualmente al perder velocidad.
  4. Presionar `Espacio` en medio de un deslizamiento y verificar que el salto resultante es un 20% más alto y vuela más lejos.
  5. Intentar agacharse debajo de un bloque y soltar `Ctrl`. Comprobar que el jugador no puede pararse hasta salir del bloque bajo.
- **Pruebas del HUD**:
  1. Verificar que al disparar se descuentan balas en la esquina inferior derecha.
  2. Cuando las balas lleguen a 0, esperar el tiempo de recarga simulado y verificar que el cargador vuelve a estar completo.

## Riesgos Técnicos
- **Clipping o atascos en colisión**: Si el jugador cambia de tamaño rápidamente, podría quedarse atascado en geometrías si no se implementa correctamente el RayCast superior de seguridad antes de permitir volver a pararse. El cálculo del offset de la colisión debe ser preciso.
