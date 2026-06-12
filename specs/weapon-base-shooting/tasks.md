# Tareas: Mecánicas de Combate Base y Disparo (Weapon Base Shooting)

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [x] Completado

---

## Fase 1: Infraestructura y Configuración

- [x] **TASK-01**: Configurar acción `shoot` en la entrada del proyecto.
  - Archivos: [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot), [settings_manager.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_manager.gd)
  - Criterio: La acción `shoot` está mapeada a `MOUSE_BUTTON_LEFT` en `project.godot`, se incluye en el diccionario de keybindings de `SettingsManager` y se guarda/carga correctamente de la configuración persistente.
  - Dependencias: ninguna

- [x] **TASK-02**: Implementar el sintetizador de audio procedural.
  - Archivo: `scripts/audio_synth.gd`
  - Criterio: Creación de un script estático que genera proceduralmente un buffer `AudioStreamWAV` para el sonido de disparo (ruido marrón/blanco amortiguado con caída rápida) y el sonido de impacto (clic agudo con caída).
  - Dependencias: ninguna

---

## Fase 2: Lógica de Combate y Efectos

- [x] **TASK-03**: Crear la escena del efecto de impacto.
  - Archivos: `scenes/impact_effect.tscn`, `scripts/impact_effect.gd`
  - Criterio: La escena contiene un `CPUParticles3D` (chispas amarillas cortas), un `AudioStreamPlayer3D` para el sonido de impacto, y un `Decal` (marca redonda gris oscura). Al instanciarse, reproduce el sonido, emite las partículas y se auto-elimina de la escena (usando `queue_free()`) tras expirar el temporizador.
  - Dependencias: TASK-02

- [x] **TASK-04**: Crear el script del controlador del arma.
  - Archivo: `scripts/weapon_controller.gd`
  - Criterio: Script que hereda de `Node3D`. Gestiona la cadencia de disparo (cooldown), lee la acción de entrada `shoot`, activa un RayCast3D, y si impacta en una superficie, instancia la escena `impact_effect.tscn` en la posición del impacto orientada con la normal de la colisión. Aplica un retroceso visual sutil a la posición del arma.
  - Dependencias: TASK-01, TASK-03

---

## Fase 3: Integración del Jugador y Menú

- [x] **TASK-05**: Integrar el arma y la UI de la retícula en el Jugador.
  - Archivo: [player.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/player.tscn)
  - Criterio: Añadir un `RayCast3D` a la cámara. Añadir un `MeshInstance3D` simple (un bloque/cilindro low-poly representando el arma) como hijo de la cámara, configurándolo abajo a la derecha de la vista. Añadir el nodo `WeaponController` y la escena/nodo de UI para el Crosshair (retícula estática verde/blanca en el centro de la pantalla).
  - Dependencias: TASK-04

- [x] **TASK-06**: Coordinar el comportamiento del menú de ajustes y pausa.
  - Archivos: [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd), [settings_menu.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_menu.gd)
  - Criterio: Desactivar la entrada de disparo de `WeaponController` y ocultar la retícula de UI cuando el juego esté pausado o el cursor esté visible. Permitir la re-asignación de la acción `shoot` en la interfaz del menú de ajustes.
  - Dependencias: TASK-05

---

## Fase 4: Pruebas y Verificación

- [x] **TASK-07**: Verificación interactiva del combate en el mapa sandbox.
  - Archivos: Ninguno (Prueba interactiva)
  - Criterio: Ejecutar el juego, comprobar que la retícula está centrada, disparar contra las paredes de Kenney Grid y ver las partículas, calcomanías y escuchar los efectos de sonido sintetizados. Validar que la retícula desaparece en pausa y que la configuración de la tecla de disparo persiste al reiniciarse.
  - Dependencias: TASK-06

---

## Resumen
- Total tareas: 7
- Estimación: 2 sesiones de trabajo (Completado en 1 sesión)
