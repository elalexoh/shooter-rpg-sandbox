# Tareas: HUD de Combate y Mecánicas de Movimiento Avanzadas

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [x] Completado

---

## Fase 1: Entradas y Configuración

- [x] **TASK-01**: Configurar acciones `sprint` y `crouch` en la entrada del proyecto.
  - Archivos: [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot), [settings_manager.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_manager.gd)
  - Criterio: Mapear `sprint` a `KEY_SHIFT` and `crouch` a `KEY_CTRL` en `project.godot`. Incluirlos por defecto en el diccionario de keybindings de `SettingsManager` para que persistan en disco.
  - Dependencias: ninguna

- [x] **TASK-02**: Añadir soporte de rebind para Sprint y Agachado en la UI de ajustes.
  - Archivos: [settings_menu.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/settings_menu.tscn), [settings_menu.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_menu.gd)
  - Criterio: Agregar botones para "Sprintar" y "Agacharse" al GridContainer del menú de ajustes, enlazarlos a sus rebinds correspondientes y verificar que el texto del botón se actualice correctamente en la UI.
  - Dependencias: TASK-01

---

## Fase 2: Mecánicas de Munición en el Arma

- [x] **TASK-03**: Implementar el sistema de cargador y recarga automática.
  - Archivo: [weapon_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/weapon_controller.gd)
  - Criterio: Añadir variables para `current_ammo`, `max_ammo` (30) y `is_reloading`. Disminuir la munición por disparo, impedir disparar si `is_reloading` es verdadero y simular recarga automática (duración: 1.5s) al llegar a 0 restableciendo el cargador.
  - Dependencias: ninguna

---

## Fase 3: Movimiento Avanzado de Jugador

- [x] **TASK-04**: Implementar Sprintar y Agacharse.
  - Archivo: [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd)
  - Criterio: Añadir lógica para `sprint` (aumentando la velocidad máxima a `13.5` cuando se corre adelante) y `crouch` (cambiando la altura del colisionador de `2.0` a `1.0` y el offset del colisionador de `1.0` a `0.5`, bajando la cámara a `Y = 0.8` de forma suave y reduciendo la velocidad a la mitad).
  - Dependencias: TASK-01

- [x] **TASK-05**: Implementar Deslizamiento (Slide) y Salto Potenciado (Slide Jump).
  - Archivo: [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd)
  - Criterio: Al presionar `crouch` mientras se corre, aplicar un impulso físico inicial en la dirección del movimiento, apagar la fricción y reducir la velocidad paulatinamente. Inclinar la cámara (roll lateral en eje Z) durante el slide. Si se presiona saltar en el slide, cancelar el slide e incrementar el salto en `1.2x`.
  - Dependencias: TASK-04

---

## Fase 4: HUD de Combate

- [x] **TASK-06**: Diseñar el HUD en la interfaz del jugador.
  - Archivos: [player.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/player.tscn), `scripts/player_hud.gd`
  - Criterio: Añadir un `CeilingRayCast` superior de 1.5m para verificar si hay obstáculos sobre el jugador antes de levantarse. Diseñar bajo `WeaponUI` dos contenedores para la salud/escudo (HP y Armor ProgressBar) y munición (Label de balas). Crear `player_hud.gd` para sincronizar y actualizar en tiempo real el HUD con las variables del jugador y del arma.
  - Dependencias: TASK-03, TASK-05

---

## Fase 5: Pruebas y Cierre

- [x] **TASK-07**: Verificación interactiva del HUD y mecánicas de movimiento avanzadas.
  - Archivos: Ninguno (Prueba interactiva)
  - Criterio: Confirmar visualmente las barras en el HUD. Verificar el sprint, la transición suave al agacharse, el slide inercial con inclinación de cámara, el slide-jump más alto y que no es posible levantarse si el jugador está bajo un bloque del escenario de Kenney Grid.
  - Dependencias: TASK-06

---

## Resumen
- Total tareas: 7
- Estimación: 2 sesiones de trabajo (Completado en 1 sesión)
