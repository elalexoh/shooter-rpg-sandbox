# Especificación: Maniobras Aéreas Avanzadas (Redirección en Aire y Rebote en Pared)

**Estado**: Borrador  
**Fecha**: 2026-06-12

## Problema / Motivación
Para crear un shooter de movimiento rápido (movement shooter) y con un alto nivel de habilidad (high skill ceiling), el jugador necesita opciones de movilidad dinámicas en el aire. El comportamiento actual de redirección aérea causa una pérdida notable de velocidad horizontal por la interpolación lineal clásica. Además, al salir de un deslizamiento (slide-jump), no hay opciones de encadenar movimiento usando el entorno (como rebotar en las paredes).

## Objetivo
Implementar dos mecánicas clave de movimiento avanzado:
1. **Redirección aérea sin fricción**: Conservar la magnitud total de la velocidad horizontal del jugador cuando gire la vista y presione teclas de dirección en el aire.
2. **Rebote en Pared (Wall Bounce)**: Permitir que un jugador en el aire después de deslizarse rebote contra una pared, obteniendo un impulso de velocidad horizontal reflejada y un salto vertical.

## Usuarios Afectados
El jugador principal en el mapa sandbox.

## Requisitos Funcionales
- **RF-01**: Preservación de velocidad horizontal en el aire al cambiar de dirección (strafe/redirección sin pérdida por interpolación).
- **RF-02**: Detección de paredes cercanas en el aire para el rebote.
- **RF-03**: Rebote voluntario pulsando la tecla de salto (`jump`) cuando se cumplan las condiciones (estar en el aire, tener impulso de slide, y colisionar con una pared).
- **RF-04**: Impulso del rebote basado en la reflexión física de la velocidad entrante potenciada.
- **RF-05**: Feedback de audio (sonido retro PSX de impulso) y visual en la interfaz (HUD mostrando el estado `"REBOTE EN PARED"` temporalmente).

## Requisitos No Funcionales
- **RNF-01**: Rendimiento de colisión eficiente usando el sistema físico Jolt y los métodos nativos de `CharacterBody3D`.
- **RNF-02**: Consistencia en la escala y velocidad de rebote sin causar vibraciones ni atravesar paredes.

## User Stories
- **Como** jugador habilidoso, **quiero** reorientar mi movimiento en el aire y rebotar en las paredes **para** realizar maniobras evasivas avanzadas y alcanzar zonas altas del mapa combinando mi slide.

## Criterios de Aceptación
- [ ] Al saltar tras un slide y girar la cámara sosteniendo W, la velocidad horizontal experimenta una pérdida muy leve y controlada (mucho menor al 30% que ocurría antes por interpolación pura).
- [ ] Si colisiono contra una pared en el aire tras un slide, pulsar `Space` ejecuta un salto potente en dirección opuesta/reflejada a la pared.
- [ ] Solo se puede hacer un rebote en pared por cada salto en slide (se consume al ejecutarse y se resetea al tocar el suelo).
- [ ] El estado del HUD cambia brevemente a `ESTADO: REBOTE EN PARED` al realizar la maniobra.
- [ ] Se reproduce un SFX de rebote retro.

## Fuera de Alcance
- Escalar paredes o correr continuamente por la pared (Wall Run). Esto es estrictamente un rebote de un solo impacto.

## Dependencias / Riesgos
- Depende de las colisiones precisas del motor de físicas Jolt 3D.
