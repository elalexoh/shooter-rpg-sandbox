# Plan de Implementación: Sistema de Interacción y Diálogos RPG

**Basado en**: spec.md  
**Fecha**: 2026-06-11

## Stack y Herramientas
- **Motor**: Godot Engine 4.6 (GDScript 2.0).
- **Físicas**: Jolt Physics 3D (para colisión con el RayCast3D).
- **Interfaz**: Nodos base de Control de Godot (`PanelContainer`, `Label`, `TextureRect`, `RichTextLabel`).
- **Animación**: API de `Tween` nativa de Godot para el efecto typewriter.

## Arquitectura
Para mantener la modularidad y cumplir los principios de la constitución, utilizaremos un patrón de desacoplamiento de interfaces:
1. **Componente Interactable**: Clase base `Interactable` (`class_name Interactable`) que expone el contrato de interacción. Esto permite que cualquier objeto 3D (un cartel, un NPC, un cofre, una puerta) pueda ser interactivo simplemente heredando de este nodo.
2. **Controlador del Jugador**: Encapsula el `RayCast3D` que comprueba si estamos mirando un `Interactable`. Si es así, notifica al HUD para mostrar el texto y escucha la entrada de acción.
3. **Manejador de Diálogos (DialogUI)**: Un Control en CanvasLayer del jugador que centraliza la presentación visual tanto de diálogos (con portrait y typewriter) como de tutoriales (cajas flotantes). Emite señales de inicio y fin para bloquear o liberar el movimiento del jugador.

## Archivos a Crear
| Archivo | Propósito |
|---------|-----------|
| [interactable.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/interactable.gd) | Clase base interactiva para objetos en el mundo. |
| [interactable_sign.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/interactable_sign.gd) | Script heredado para carteles interactivos que lanzan tutoriales. |
| [interactable_npc.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/interactable_npc.gd) | Script heredado para NPCs que lanzan secuencias de diálogos. |
| [dialog_ui.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/dialog_ui.gd) | Script controlador de la UI de diálogos y tutoriales. |

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot) | Añadir la acción de entrada `interact` (tecla E por defecto). |
| [settings_manager.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_manager.gd) | Integrar la acción `interact` en la persistencia del sistema de control. |
| [settings_menu.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_menu.gd) | Conectar el botón de rebind del interactable en el menú de pausa. |
| [settings_menu.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/settings_menu.tscn) | Agregar un botón de rebind de la tecla "Interactuar" a la UI. |
| [player.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/player.tscn) | Instanciar el `RayCast3D` de interacción, el `DialogUI` en `CanvasLayer`, y el label del prompt. |
| [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd) | Procesar la lógica del raycast de interacción y bloquear inputs/físicas al hablar. |
| [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn) | Instanciar un cartel tutorial y un NPC en el nivel de sandbox. |

## Interfaces / Tipos Nuevos
```gdscript
# Definición formal en interactable.gd
class_name Interactable
extends CollisionObject3D

@export var prompt_message: String = "Interactuar"

func interact(_player: CharacterBody3D) -> void:
    pass
```

## Decisiones de Diseño
- **Máscara de Colisión de Interacción**: Utilizaremos la capa de colisión número **3** para todos los objetos interactivos. El `InteractRayCast` del jugador solo apuntará a la capa 3 para evitar colisiones accidentales con el escenario.
- **Efecto de Autotipado (Typewriter)**: Utilizaremos un `Tween` interpolando la propiedad `visible_characters` de `RichTextLabel` desde `0` hasta el total del texto. Esto es más flexible y performante que concatenar strings en un temporizador.
- **Bloqueo del Jugador**: En lugar de pausar el árbol (`get_tree().paused = true`), cambiaremos una bandera de estado en el jugador (`is_interacting = true`) que inhabilita el movimiento XZ, el salto, la rotación de la cámara y la acción de disparar en `WeaponController`, permitiendo que la UI y las animaciones continúen ejecutándose en tiempo real.

## Estrategia de Testing
- **Pruebas de Integración y Flujo**:
  - Verificar que el prompt cambie según el objeto (ej: "Leer cartel" vs "Hablar con Instructor").
  - Comprobar que remapear la acción en ajustes funciona en caliente.
  - Asegurar la legibilidad de la tipografía retro simulada sobre fondo translúcido.

## Riesgos Técnicos
- **Colisión de Teclas en UI**: Asegurar que al pulsar `E` o `Aceptar` para avanzar diálogos, no se dispare de nuevo la interacción con el NPC ni se disparen armas. El `get_viewport().set_input_as_handled()` se usará estratégicamente.
