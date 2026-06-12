# Especificación: Mecánicas de Combate Base y Disparo (Weapon Base Shooting)

**Estado**: Borrador  
**Fecha**: 2026-06-11

## Problema / Motivación
El proyecto actualmente cuenta con un controlador de jugador con físicas avanzadas de movimiento (tipo Quake/Valorant) y un menú de ajustes funcional, pero carece de interactividad de combate. Para avanzar hacia un shooter sandbox completo, necesitamos las mecánicas fundamentales de disparo, apuntado visual y feedback de impacto de proyectiles.

## Objetivo
Implementar el sistema básico de disparo y renderizado de armas en primera persona con feedback audiovisual inmediato (juice) de estilo retro PSX, utilizando RayCast3D o proyectiles físicos para detectar impactos.

## Usuarios Afectados
El jugador principal en la perspectiva de primera persona (FPS).

## Requisitos Funcionales
- **RF-01: Renderizado del Arma en Primera Persona (FP Weapon)**:
  - Mostrar un modelo básico o bloque 3D (mesh simple de prueba) alineado en la mano derecha/pantalla del jugador en primera persona.
  - El arma debe moverse solidaria con la cámara del jugador (dentro del pivot de la cámara).
- **RF-02: Retícula de Apuntado (Crosshair)**:
  - Dibujar una retícula estática (punto, cruz o círculo simple de estilo retro) exactamente en el centro de la pantalla.
  - La retícula debe permanecer visible en todo momento de juego, y ocultarse cuando el menú de pausa esté activo o el ratón esté liberado.
- **RF-03: Acción de Disparo (Shooting Mechanic)**:
  - Al hacer click izquierdo (`shoot`), realizar una comprobación de impacto (RayCast3D desde la cámara hacia adelante).
  - Limitar la cadencia de fuego (cooldown/rate of fire).
- **RF-04: Feedback de Impacto y Efectos (Juice)**:
  - Generar partículas de impacto en el punto de colisión (chispas retro o partículas sencillas).
  - Reproducir un sonido de disparo básico y un sonido de impacto básico.
  - Instanciar un decal temporal o marca de bala (bullet hole) en las superficies impactadas.

## Requisitos No Funcionales
- **RNF-01: Estilo Visual Retro (PSX)**:
  - Los modelos, efectos de partículas y sprites de la UI deben seguir la resolución y estilo retro definido en la constitución (Nearest-Neighbor, texturas de baja resolución, shaders retro si aplica).
- **RNF-02: Tipado Estático**:
  - Todo script en GDScript creado o modificado debe utilizar tipado estático estricto.

## User Stories
- Como jugador, quiero ver un arma en mis manos y una retícula en pantalla para poder apuntar de manera intuitiva.
- Como jugador, quiero presionar el botón de disparo y ver/escuchar una respuesta inmediata (sonido de disparo, chispas de impacto, marcas en la pared) para sentir la contundencia de las armas.

## Criterios de Aceptación
- [ ] El modelo 3D del arma se renderiza correctamente en primera persona y sigue los movimientos de la cámara.
- [ ] Se muestra una retícula en el centro de la pantalla durante el juego (ocultándose al pausar o liberar ratón).
- [ ] Al presionar el botón de disparo, se detecta la colisión mediante RayCast3D, instanciando partículas y sonido en el punto de impacto.
- [ ] El disparo respeta una cadencia de fuego para no disparar infinitamente por segundo.

## Fuera de Alcance
- Sistema modular/procedural de armas (se implementará en hitos futuros).
- Múltiples tipos de armas o sistema de inventario de armas (solo habrá un arma básica de prueba).
- Recarga de munición y límites de cargador (munición infinita por ahora).
- Daño a enemigos (no hay enemigos funcionales aún).

## Dependencias / Riesgos
- Configuración de inputs en Godot (asegurar que la acción `shoot` esté mapeada al click izquierdo del ratón).
