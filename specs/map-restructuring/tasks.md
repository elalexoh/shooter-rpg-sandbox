# Tareas: Reestructuración de Mapa en 5 Habitaciones

**Plan base**: plan.md  
**Fecha**: 2026-06-11  
**Estado general**: [ ] Pendiente

---

## Fase 1: Geometría de Paredes Divisorias

- [ ] **TASK-01**: Crear las 8 paredes internas divisoras en `map_sandbox.tscn`.
  - Archivo: [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn)
  - Criterio: Añadir 8 nodos `CSGBox3D` como hijos de `CSGCombiner3D`. Configurar sus posiciones, tamaños y asignarles `ShaderMaterial_Floor` para que tengan la textura gris de cuadrícula triplanar. Asegurar que tengan activada la colisión.
  - Dependencias: ninguna

---

## Fase 2: Reubicación de Entidades y Estructuras

- [ ] **TASK-02**: Reubicar la escalera de entrenamiento en la Habitación Norte.
  - Archivo: [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn)
  - Criterio: Cambiar la posición de la plataforma `PlatformSecondFloor` a `(0, 3.5, -20.0)` y tamaño a `(20, 1, 12)`. Mover la rampa invisible `StairsRamp` a `(-6, 2, -21.0)`. Desplazar todos los escalones `Step1` a `Step16` restándoles exactamente **-22.0 metros** en su eje Z.
  - Dependencias: TASK-01

- [ ] **TASK-03**: Reubicar los Dummies de Daño en la Habitación Este.
  - Archivo: [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn)
  - Criterio: Modificar las posiciones de `StaticDummy` a `(22.0, 0.0, -3.0)` y `MovingDummy` a `(22.0, 0.0, 3.0)`.
  - Dependencias: TASK-01

- [ ] **TASK-04**: Reubicar NPC y Cartel de Tutorial en la Habitación Sur.
  - Archivo: [map_sandbox.tscn](file:///f:/www/Deeply/godot/shooter-sandbox/scenes/map_sandbox.tscn)
  - Criterio: Modificar la posición de `InteractableNPC` a `(0.0, 0.0, 18.0)` y `InteractableSign` a `(-3.0, 0.0, 14.0)`.
  - Dependencias: TASK-01

---

## Fase 3: Pruebas y Cierre

- [ ] **TASK-05**: Verificación manual e interactiva del entorno.
  - Archivos: Ninguno (Prueba interactiva)
  - Criterio: Iniciar el juego, validar la visualización de la sala central y de las 4 puertas de acceso perimetrales. Entrar a cada habitación, subir las escaleras, disparar a los dummies, interactuar con el NPC/Cartel y comprobar que no hay colisiones o físicas rotas.
  - Dependencias: TASK-02, TASK-03, TASK-04

---

## Resumen
- Total tareas: 5
- Estimación: 1 sesión de trabajo
