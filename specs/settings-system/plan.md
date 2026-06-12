# Plan de Implementación: Sistema de Configuración y Persistencia

**Basado en**: spec.md  
**Fecha**: 2026-06-11  

## Stack y Herramientas
- **Motor**: Godot 4.6 (Forward Plus)
- **Lenguaje**: GDScript con tipado estático
- **Persistencia**: Clase nativa `ConfigFile` de Godot (`user://settings.cfg`)

## Arquitectura
1. **Autoload/Singleton (`SettingsManager`)**:
   - Encargado de almacenar en memoria el estado global de la configuración: `mouse_sensitivity` y un diccionario de mapeo de acciones a teclas.
   - Maneja la lectura/escritura física en `user://settings.cfg`.
   - Modifica dinámicamente el `InputMap` del motor al cargar o remapear teclas.
2. **Settings UI (`SettingsMenu`)**:
   - Una interfaz construida sobre un nodo `Control` (CanvasLayer para superposición).
   - Administra la captura de la siguiente tecla presionada en modo de remapeo y actualiza los botones correspondientes.
3. **Controlador del Jugador (`PlayerController`)**:
   - Modificado para sincronizar su sensibilidad local con la del `SettingsManager` en tiempo real.

## Archivos a Crear
| Archivo | Propósito |
|---------|-----------|
| [settings_manager.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_manager.gd) | Script singleton (Autoload) para persistir sensibilidad y controles, aplicando los cambios al `InputMap`. |
| [settings_menu.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/settings_menu.gd) | Script de la UI que maneja los sliders de sensibilidad, remapeos de teclas, escucha de teclado y persistencia al guardar. |
| `scenes/settings_menu.tscn` | Escena de la interfaz de configuración (Slider, botones de remapeo, botón guardar). |

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| [project.godot](file:///f:/www/Deeply/godot/shooter-sandbox/project.godot) | Registrar `SettingsManager` como un Autoload al inicio del juego. |
| [player_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/player_controller.gd) | Leer e integrar la sensibilidad del ratón desde el `SettingsManager`. |
| `scenes/map_sandbox.tscn` | Instanciar el `SettingsMenu` oculto y permitir pausar el juego para mostrarlo presionando Escape. |

## Interfaces / Estructura de Datos
En `settings_manager.gd`:
```gdscript
var mouse_sensitivity: float = 0.002
var keybindings: Dictionary = {
	"move_forward": KEY_W,
	"move_backward": KEY_S,
	"move_left": KEY_A,
	"move_right": KEY_D,
	"jump": KEY_SPACE
}
```

## Decisiones de Diseño
- **Uso de ConfigFile**: `ConfigFile` es preferible a JSON en Godot para configuraciones locales por su facilidad para manejar secciones, tipos nativos de Godot (como keycodes) y por ser inmune a pequeños errores de formato de archivos de texto manuales.
- **Pausa del Juego**: Al abrir el menú de ajustes en el sandbox, se pausará la escena del juego (`get_tree().paused = true`), excepto el propio menú de ajustes, para que el jugador pueda reconfigurar controles sin ser perturbado.
- **Flujo de Remapeo**: Al pulsar un botón de control en la UI, el script entra en un estado "escuchando entrada" en `_unhandled_input`, guarda la primera tecla física presionada, actualiza el `InputMap` y vuelve a estado normal.

## Estrategia de Testing
- **Test de Guardado**: Modificar controles y sensibilidad en el menú de ajustes, presionar guardar, cerrar la ejecución del juego y validar que el archivo `user://settings.cfg` exista con los datos esperados.
- **Test de Carga**: Iniciar la escena nuevamente y verificar que las teclas modificadas y la sensibilidad cargadas funcionen de forma idéntica en el gameplay.

## Riesgos Técnicos
- **Teclas Reservadas**: Impedir que el jugador asigne la tecla Escape (`KEY_ESCAPE`) ya que se reserva para pausar/liberar cursor y evitar que se bloquee a sí mismo.
