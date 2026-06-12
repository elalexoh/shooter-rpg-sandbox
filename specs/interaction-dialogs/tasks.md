# Tareas: Sistema de Interacción y Diálogos RPG

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [ ] Pendiente

---

## Fase 1: Configuración de Entradas y Menú de Ajustes

- [ ] **TASK-01**: Configurar acción de entrada `interact` en el proyecto y SettingsManager.
  - Archivos: [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot), [settings_manager.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_manager.gd)
  - Criterio: Mapear la acción `interact` a la tecla `E` por defecto, añadir `"interact": KEY_E` a los keybindings del SettingsManager y asegurar que se guarde/cargue del archivo `.cfg`.
  - Dependencias: ninguna

- [ ] **TASK-02**: Añadir soporte de rebind para interactuar en el menú de pausa.
  - Archivos: [settings_menu.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/settings_menu.tscn), [settings_menu.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_menu.gd)
  - Criterio: Agregar el botón `BtnInteract` en el menú de ajustes de controles, conectarlo a la acción `interact` para remapeo interactivo y verificar que se actualice correctamente su etiqueta.
  - Dependencias: TASK-01

---

## Fase 2: Estructura Base de Interacción en el Jugador

- [ ] **TASK-03**: Crear clase base `Interactable` y configurar raycast de interacción.
  - Archivo: [interactable.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/interactable.gd) (Nuevo), [player.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/player.tscn) (Modificar)
  - Criterio: Crear script de clase base `Interactable` en la capa de colisión 3. Añadir en `player.tscn` un `InteractRayCast` de 3.5m en la cámara apuntando a la capa 3.
  - Dependencias: ninguna

- [ ] **TASK-04**: Detección y activación de interacción en `player_controller.gd`.
  - Archivo: [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd)
  - Criterio: Modificar el controlador del jugador para realizar la detección en `_physics_process`. Si detecta un objeto `Interactable`, actualizar el HUD con un prompt `"E: [Mensaje]"`. Al presionar la tecla `interact`, bloquear el movimiento, bloquear disparos en `WeaponController` y llamar a `interact()` en el objeto.
  - Dependencias: TASK-02, TASK-03

---

## Fase 3: Interfaz de Diálogo y Tutoriales (UI)

- [ ] **TASK-05**: Crear componente `DialogUI` con soporte de Typewriter y Tutorial.
  - Archivos: [dialog_ui.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/dialog_ui.gd) (Nuevo), [player.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/player.tscn) (Modificar)
  - Criterio: Diseñar en la interfaz del jugador (`WeaponUI`) las sub-ventanas `DialogPanel` (inferior, con retrato, nombre, RichTextLabel de diálogo y flecha de continuar) y `TutorialPanel` (central, con título y texto amplio). Implementar el efecto typewriter mediante Tween. Emitir señales de apertura y cierre para bloquear/liberar al jugador.
  - Dependencias: TASK-04

---

## Fase 4: Objetos Interactuables e Integración en Sandbox

- [ ] **TASK-06**: Crear scripts y escenas de Cartel y NPC Interactuables.
  - Archivos: `scripts/interactable_sign.gd` (Nuevo), `scripts/interactable_npc.gd` (Nuevo), `scenes/interactable_sign.tscn` (Nuevo), `scenes/interactable_npc.tscn` (Nuevo)
  - Criterio: `Sign` abre el panel de tutorial al ser interactuado. `NPC` abre la conversación pasándole la lista de diálogos, nombre y retrato simulado.
  - Dependencias: TASK-05

- [ ] **TASK-07**: Instanciar y verificar interactuables en mapa de sandbox.
  - Archivos: [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn) (Modificar), prueba interactiva
  - Criterio: Colocar un cartel explicativo del salto al lado de la escalera y un NPC cerca del inicio. Ejecutar el juego, interactuar con ambos y comprobar que se bloquea el control, se muestran los textos correctos (animados en el NPC), y que remapear la tecla en la UI actualiza el prompt y la tecla de activación.
  - Dependencias: TASK-06

---

## Resumen
- Total tareas: 7
- Estimación: 2 sesiones de trabajo
