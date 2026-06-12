# Plan de Implementación: Mecánicas de Combate Base y Disparo (Weapon Base Shooting)

**Basado en**: spec.md  
**Fecha**: 2026-06-11

## Stack y Herramientas
- **Motor**: Godot Engine 4.6 (Forward Plus).
- **Lenguaje**: GDScript con tipado estático obligatorio.
- **Nodos**: `RayCast3D` para hitscan, `MeshInstance3D` para modelo del arma, `CPUParticles3D` (compatible con todas las plataformas y fácil de configurar para estética retro/pixel) para chispas de impacto, `Decal` para marcas de bala, `AudioStreamPlayer3D` con buffers de sonido generados por código (`AudioStreamWAV`).

## Arquitectura
- **Desacoplamiento y Jerarquía**:
  - Colocaremos un nodo `WeaponController` bajo el nodo `Camera3D` del jugador. Este nodo gestionará la cadencia de fuego, el retroceso visual básico y la emisión del RayCast.
  - Para la retícula, añadiremos un nodo `WeaponUI` como `CanvasLayer` en la escena `player.tscn`.
  - Los efectos de impacto (partículas, marcas de bala, sonido) se encapsularán en una escena independiente `impact_effect.tscn` que se instanciará dinámicamente en el espacio global del mundo para evitar que se muevan con el jugador o desaparezcan antes de terminar de reproducirse.
- **Sonido Sintetizado**: Dado que no disponemos de archivos de audio externos, implementaremos un helper de generación de audio procedural para construir los sonidos de disparo e impacto en tiempo de ejecución.

## Archivos a Crear
| Archivo | Propósito |
|---------|-----------|
| `scripts/weapon_controller.gd` | Controlador del arma: gestiona cooldowns, animación simple de disparo (retroceso visual), e instanciación del efecto de impacto tras colisiones detectadas con el `RayCast3D`. |
| `scripts/impact_effect.gd` | Lógica del efecto de impacto: inicia las partículas, reproduce el audio generado y elimina automáticamente el nodo de la escena cuando el sonido y las partículas terminan. |
| `scenes/impact_effect.tscn` | Escena del impacto: contiene un `CPUParticles3D`, un `AudioStreamPlayer3D` y un `Decal` temporal de marca de bala. |
| `scripts/audio_synth.gd` | Utilidad estática para generar proceduralmente efectos de sonido básicos (disparo, impacto) y retornar un `AudioStreamWAV` listo para ser reproducido. |

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| `scenes/player.tscn` | Agregar la jerarquía visual del arma (`MeshInstance3D`), el `RayCast3D` de disparo en la cámara y el `CanvasLayer` con la retícula central. |
| `scripts/player_controller.gd` | Coordinar la visibilidad de la retícula y pausar el arma cuando el menú de ajustes esté abierto. |
| `project.godot` | Registrar la acción de entrada por defecto `shoot` mapeada a `MOUSE_BUTTON_LEFT`. |
| `scripts/settings_manager.gd` | Añadir la acción `shoot` al diccionario de keybindings por defecto para permitir su persistencia. |
| `scripts/settings_menu.gd` | Agregar el botón correspondiente en la UI del menú de ajustes para permitir remapear la acción de disparo. |

## Interfaces / Tipos Nuevos
No se requieren interfaces complejas de programación orientada a objetos (OOP) por el momento. Toda comunicación se realizará mediante llamadas directas tipadas y señales de Godot.

## Decisiones de Diseño
- **Uso de CPUParticles3D en lugar de GPUParticles3D**: Garantiza compatibilidad retro y excelente rendimiento para efectos simples sin depender de la carga de shaders de partículas avanzados.
- **Generación de SFX en código**: Evita la necesidad de descargar archivos `.wav` de terceros y permite que el proyecto se ejecute de forma 100% autónoma.
- **Uso de Decals**: Godot 4 posee nodos `Decal` altamente optimizados que proyectan texturas en superficies 3D de forma automática, sin requerir cálculos complejos de orientación de planos para marcas de bala.

## Estrategia de Testing
- **Pruebas de Integración Manuales**:
  1. Ejecutar el proyecto y verificar que el bloque del arma se renderiza abajo y a la derecha de la cámara.
  2. Confirmar que la retícula de disparo está perfectamente en el centro de la pantalla.
  3. Probar que al presionar Escape se pausa el juego, se libera el cursor y la retícula se oculta.
  4. Disparar contra las paredes de la cuadrícula de Kenney y comprobar que se generan partículas amarillas, un sonido de impacto y una marca de bala en la superficie.
  5. Remapear la tecla de disparo en el menú de ajustes y verificar que el cambio se guarde y funcione correctamente.

## Riesgos Técnicos
- **Decals en superficies transparentes o dinámicas**: Por ahora las superficies son estáticas (bloques de prototipado), por lo que no hay riesgos de clipping.
- **Cadencia de fotogramas**: La resolución pixelada del proyecto (640x360) mantiene el renderizado sumamente ligero, por lo que el uso de decals no impactará el rendimiento.
