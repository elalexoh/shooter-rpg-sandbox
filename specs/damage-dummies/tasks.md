# Tareas: Dummies de Daño y Números Flotantes

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [ ] Pendiente

---

## Fase 1: Números de Daño Flotantes 3D

- [ ] **TASK-01**: Crear el script `damage_number.gd` para la animación del texto 3D.
  - Archivo: [damage_number.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/damage_number.gd) (Nuevo)
  - Criterio: Crear un script que herede de `Label3D`. En su `_ready()`, iniciar un `Tween` que desplace el nodo hacia arriba en Y (ej. +1.0 metro) e interpole `modulate.a` (opacidad) a `0.0` durante 0.8s. Al finalizar, llamar a `queue_free()`. Asegurar la configuración de Billboard para mirar a la cámara y filtro Nearest.
  - Dependencias: ninguna

---

## Fase 2: Integración de Combate (Armas)

- [ ] **TASK-02**: Modificar `weapon_controller.gd` para infligir daño.
  - Archivo: [weapon_controller.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/weapon_controller.gd)
  - Criterio: En la función `shoot()`, si el raycast colisiona con un objeto que responda al método `take_damage`, calcular un daño aleatorio (ej. entero aleatorio entre 15 y 25) y llamar al método pasándole el daño y la posición de colisión global.
  - Dependencias: ninguna

---

## Fase 3: Lógica y Escena del Dummy de Daño

- [ ] **TASK-03**: Crear el script `damage_dummy.gd` de gestión de salud y movimiento.
  - Archivo: [damage_dummy.gd](file:///f:/www/Deeply/godot/shooter-sandbox/scripts/damage_dummy.gd) (Nuevo)
  - Criterio: Script que herede de `CharacterBody3D` o `StaticBody3D`. Contiene variables `health` (100) y `@export var is_moving: bool = false`. Expone la función `take_damage(amount: float, hit_position: Vector3)`. Genera el `DamageNumber` en la posición del impacto. Implementa curación automática tras 3s de inactividad de daño. Si `is_moving` es verdadero, procesa movimiento de patrullaje oscilatorio lateral en `_physics_process()`.
  - Dependencias: TASK-01

- [ ] **TASK-04**: Diseñar la escena `damage_dummy.tscn`.
  - Archivo: `scenes/damage_dummy.tscn` (Nuevo)
  - Criterio: Escena con un cuerpo de colisión (`CharacterBody3D` o `StaticBody3D`), un colisionador `CollisionShape3D` y una representación visual low-poly de prototipado retro (ej. un cilindro de madera o metal con colores llamativos). Asignar el script `damage_dummy.gd` a la raíz.
  - Dependencias: TASK-03

---

## Fase 4: Integración y Verificación

- [ ] **TASK-05**: Instanciar dummies en el sandbox y verificar funcionamiento.
  - Archivos: [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn) (Modificar), prueba interactiva
  - Criterio: Instanciar dos dummies en el mapa: uno fijo y otro con la bandera `is_moving = true`. Ejecutar el juego, disparar a ambos, comprobar la aparición de chispas en el punto de impacto, ver que los números flotan y se desvanecen mirando a la cámara, y verificar que el dummy móvil patrulla de izquierda a derecha.
  - Dependencias: TASK-02, TASK-04

---

## Resumen
- Total tareas: 5
- Estimación: 1 sesión de trabajo
