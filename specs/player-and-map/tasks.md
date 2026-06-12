# Tareas: Player Controller y Mapa de Pruebas

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [ ] Pendiente

---

## Fase 1: Preparación y Configuración

- [x] **TASK-01**: Configurar Inputs en `project.godot`
  - Archivo: [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot)
  - Criterio: Mapear las acciones `move_forward` (W), `move_backward` (S), `move_left` (A), `move_right` (D), `jump` (Space), y `ui_cancel` (Escape) en la sección de `[input]`.
  - Dependencias: ninguna

---

## Fase 2: Lógica de Control (GDScript)

- [x] **TASK-02**: Crear el Script del Player Controller
  - Archivo: [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd)
  - Criterio: Script con tipado estático completo que controle el movimiento WASD utilizando la cámara de pivote, aplique gravedad en la dirección física de Jolt, controle saltos y gestione la captura/liberación del cursor del ratón.
  - Dependencias: TASK-01

---

## Fase 3: Construcción de Escenas (Godot Scenes)

- [x] **TASK-03**: Crear Escena del Jugador (Player Scene)
  - Archivo: `scenes/player.tscn`
  - Criterio: Escena con nodo raíz `CharacterBody3D`, un nodo `CollisionShape3D` (cápsula), un nodo `Node3D` (`CameraPivot`) y un nodo `Camera3D` adjunto al pivote. El script `player_controller.gd` debe estar asignado al nodo raíz.
  - Dependencias: TASK-02

- [x] **TASK-04**: Crear Escena del Mapa de Pruebas (Sandbox Map)
  - Archivo: `scenes/map_sandbox.tscn`
  - Criterio: Escena de prueba que contenga un nodo raíz `Node3D`, un suelo estático (`StaticBody3D` con colisionador y malla visible), algunas cajas/obstáculos y rampas simples para probar el movimiento del jugador. La escena del jugador (`player.tscn`) debe estar instanciada en el mapa.
  - Dependencias: TASK-03

---

## Fase 4: Pruebas y Verificación

- [x] **TASK-05**: Verificación Manual del Movimiento y Colisiones
  - Archivo: `scenes/map_sandbox.tscn`
  - Criterio: Ejecución exitosa de la escena, pudiendo mover al personaje, saltar obstáculos, subir rampas, mirar libremente con el ratón y liberar el cursor con Escape.
  - Dependencias: TASK-04

---

## Resumen
- Total tareas: 5
- Estimación: 1 sesión de trabajo (Completada)
