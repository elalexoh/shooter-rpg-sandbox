# Tareas: Sistema de Configuración y Persistencia

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [ ] Pendiente

---

## Fase 1: Core de Persistencia

- [x] **TASK-01**: Crear el Autoload `SettingsManager`
  - Archivo: [settings_manager.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_manager.gd)
  - Criterio: Script singleton que cargue/guarde sensibilidad y mapeos en `user://settings.cfg`, y actualice el `InputMap` de Godot.
  - Dependencias: ninguna

- [x] **TASK-02**: Registrar `SettingsManager` en `project.godot`
  - Archivo: [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot)
  - Criterio: Añadir el autoload para que esté disponible globalmente como `SettingsManager` al iniciar.
  - Dependencias: TASK-01

---

## Fase 2: Integración con Jugador

- [x] **TASK-03**: Modificar `player_controller.gd` para usar `SettingsManager`
  - Archivo: [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd)
  - Criterio: Reemplazar el uso de la variable estática local de sensibilidad por la lectura dinámica de `SettingsManager.mouse_sensitivity`.
  - Dependencias: TASK-02

---

## Fase 3: Interfaz de Usuario (UI)

- [x] **TASK-04**: Crear la Escena y Lógica de `SettingsMenu`
  - Archivo: `scenes/settings_menu.tscn` y [settings_menu.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_menu.gd)
  - Criterio: Interfaz con control de sensibilidad, remapeo de teclas interactivo con escucha de teclado, guardado de cambios y opción de restauración de valores por defecto.
  - Dependencias: TASK-03

---

## Fase 4: Integración de Escenas y Testeo

- [x] **TASK-05**: Integrar Menu de Ajustes en `map_sandbox.tscn`
  - Archivo: `scenes/map_sandbox.tscn`
  - Criterio: Superponer el menú en el mapa, configurando la pausa del árbol de juego presionando Escape/Menu de modo que se muestre el menú de opciones y se capture/libere el cursor apropiadamente.
  - Dependencias: TASK-04

- [x] **TASK-06**: Validación de Persistencia e Input Remap
  - Archivo: `scenes/map_sandbox.tscn`
  - Criterio: Verificar que las configuraciones de controles y sensibilidad se guarden, persistan al reiniciar y se apliquen correctamente en juego.
  - Dependencias: TASK-05

---

## Resumen
- Total tareas: 6
- Estimación: 1 sesión de trabajo (Completada)
