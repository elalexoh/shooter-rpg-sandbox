# Plan de Implementación: Dummies de Daño y Números Flotantes

**Basado en**: spec.md  
**Fecha**: 2026-06-11

## Stack y Herramientas
- **Motor**: Godot 4.6.
- **Visuales**: Nodo `Label3D` nativo de Godot. Ofrece soporte integrado para renderizado de texto 3D, configuración de Billboard (que siempre mire a la cámara) y tipografía retro de alta legibilidad.
- **Físicas y Colisiones**: `StaticBody3D` (dummy estático) y `CharacterBody3D` (dummy móvil) en la capa de físicas de colisión de disparo (capa 1/entornos).
- **Animaciones**: `Tween` para el ascenso y desvanecimiento del número de daño.

## Arquitectura
1. **Componente de Números Flotantes (DamageNumber)**:
   - Creamos un nodo `Label3D` instanciable por código.
   - En su script `damage_number.gd`, iniciará un `Tween` que:
     - Asciende la posición local en Y del nodo.
     - Interpola la opacidad (`modulate.a`) de 1.0 a 0.0.
     - Al terminar la animación, llama a `queue_free()` para liberar memoria.
2. **Entidad Dummy de Daño (DamageDummy)**:
   - Script `damage_dummy.gd` que gestiona `health` y expone la función `take_damage(amount: float, hit_position: Vector3)`.
   - Genera el `DamageNumber` en `hit_position`.
   - Inicia un temporizador para curarse automáticamente tras 3 segundos de inactividad.
3. **Movimiento del Dummy Móvil**:
   - Agregamos un script `moving_dummy.gd` (o lo implementamos en la misma clase con un booleano `@export var is_moving`) que oscila la posición X local del dummy usando una velocidad constante y rebotando al alcanzar un límite de distancia establecido.
4. **Integración con WeaponController**:
   - En [weapon_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/weapon_controller.gd), si el RayCast3D colisiona con un objeto que tiene el método `take_damage`, calcula un daño de disparo aleatorio (ej. entre 15 y 25) y ejecuta dicho método.

## Archivos a Crear
| Archivo | Propósito |
|---------|-----------|
| [damage_number.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/damage_number.gd) | Script del texto flotante que realiza la animación y auto-eliminación. |
| [damage_dummy.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/damage_dummy.gd) | Script que gestiona la vida del dummy, la curación automática y el instanciado del número flotante. |
| [damage_dummy.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/damage_dummy.tscn) | Escena del dummy de daño estático/móvil (con mallas low-poly y colisionador). |

## Archivos a Modificar
| Archivo | Cambio |
|---------|--------|
| [weapon_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/weapon_controller.gd) | Modificar la función `shoot()` para comprobar si el collider tiene el método `take_damage` y llamarlo aplicando daño dinámico. |
| [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn) | Instanciar dos escenas de `damage_dummy.tscn` en el mapa: uno fijo y otro con la opción de movimiento activa. |

## Interfaces / Tipos Nuevos
```gdscript
# En damage_dummy.gd
class_name DamageDummy
extends CharacterBody3D

func take_damage(amount: float, hit_position: Vector3) -> void:
    pass
```

## Decisiones de Diseño
- **Configuración de Label3D**:
  - `billboard = SpatialMaterial.BILLBOARD_ENABLED` (siempre mirando al jugador).
  - `no_depth_test = true` (opcional, para que los números siempre sean legibles e impresos encima del modelo del dummy).
  - `pixel_size = 0.005` (tamaño de renderizado de píxeles consistente y nítido).
  - `texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST` (estética retro PSX sin suavizados borrosos).
- **Movimiento de Vaivén**:
  - Utilizaremos un script simple de oscilación horizontal en base al delta de físicas. Esto nos evita depender de animaciones o componentes pesados del motor, conservando la inercia física del dummy ante colisiones si fuera necesario.

## Estrategia de Testing
- **Prueba Interactiva en Sandbox**:
  - Disparar al dummy estático: Validar que el número flotante aparece y asciende.
  - Disparar al dummy en movimiento: Validar que el número flotante aparece en el punto exacto de colisión en el espacio 3D (y no se queda pegado al dummy en movimiento; debe flotar libremente en las coordenadas globales).
  - Comprobar que los números flotantes siempre miran hacia el jugador al rotar la cámara.
