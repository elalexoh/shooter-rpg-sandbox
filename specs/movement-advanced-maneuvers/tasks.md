# Tareas: Maniobras Aéreas Avanzadas

Desglose de tareas para la implementación de la redirección aérea sin fricción y el rebote en la pared.

- [ ] **TASK-01**: Implementar síntesis del sonido retro de rebote en `audio_synth.gd`.
  - Crear `generate_bounce_sound() -> AudioStreamWAV`.
- [ ] **TASK-02**: Añadir variables de estado y la preservación de velocidad en el aire en `player_controller.gd`.
  - Declarar `can_wall_bounce` y `wall_bounce_timer`.
  - Modificar `apply_air_movement` para normalizar y conservar el tamaño de `current_speed`.
- [ ] **TASK-03**: Implementar detección y disparo del Wall Bounce en `player_controller.gd`.
  - Agregar la lógica de detección en `_physics_process`: `not is_on_floor() and is_on_wall() and can_wall_bounce` con tecla `jump`.
  - Definir `perform_wall_bounce()` aplicando la reflexión física, el impulso vertical, y consumiendo el flag.
  - Implementar la función de reproducción de audio dinámico `play_synth_sound()`.
- [ ] **TASK-04**: Actualizar el HUD en `player_hud.gd` para mostrar el estado `"REBOTE EN PARED"`.
  - Integrar el chequeo de `wall_bounce_timer` en el etiquetado de estados.
- [ ] **TASK-05**: Verificación interactiva en la escena de sandbox.
  - Comprobar la trayectoria y la inercia del b-hop redireccionado y el salto de rebote contra las paredes del segundo piso.
