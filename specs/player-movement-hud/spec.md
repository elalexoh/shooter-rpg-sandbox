# Especificación: HUD de Combate y Mecánicas Avanzadas de Movimiento (Player Movement HUD)

**Estado**: Borrador  
**Fecha**: 2026-06-11

## Problema / Motivación
Para lograr la experiencia completa de un shooter ágil y moderno con estética retro, el jugador necesita retroalimentación de su estado vital (salud, escudo, munición) en pantalla a través de un HUD, además de opciones de movilidad extendidas como sprintar, agacharse, deslizarse (slide) y realizar saltos potenciados (slide-jump), inspirados en mecánicas modernas integradas sobre físicas de movimiento rápido.

## Objetivo
Implementar un HUD visual retro en pantalla que muestre la vida, escudo y munición restante, e integrar mecánicas avanzadas de movimiento al controlador del personaje (sprint, agacharse, deslizamiento físico y salto de deslizamiento) con deformación de colisión y ajustes de cámara.

## Usuarios Afectados
El jugador principal en primera persona.

## Requisitos Funcionales
- **RF-01: Interfaz de HUD en Pantalla**:
  - Diseñar e integrar un panel visual retro en el CanvasLayer del jugador.
  - Indicadores numéricos y de barras simples para Salud (base 100), Escudo (base 100) y Munición (Cargador / Total).
  - La munición en el HUD debe actualizarse en tiempo real al disparar.
- **RF-02: Sprintar (Sprint)**:
  - Al presionar o mantener presionada la tecla Shift (`sprint`), aumentar la velocidad del jugador en tierra (`max_sprint_speed`).
  - El sprint solo debe ser posible si el jugador se desplaza hacia adelante.
- **RF-03: Agacharse (Crouch)**:
  - Al presionar o mantener Ctrl (`crouch`), reducir el tamaño de la colisión del jugador (de `height = 2.0` a `height = 1.0`).
  - Mover suavemente la cámara hacia abajo para reflejar la perspectiva baja.
  - Impedir levantarse si hay un obstáculo arriba (comprobación de espacio libre con RayCast o ShapeCast).
- **RF-04: Deslizamiento (Slide)**:
  - Al agacharse mientras se corre (sprint) en el suelo, iniciar un deslizamiento físico por inercia.
  - Aumentar la velocidad inicial de deslizamiento bruscamente, decayendo gradualmente con una fricción menor a la terrestre por un tiempo determinado o hasta perder la inercia.
  - Reducir temporalmente el pivote de la cámara y aplicar una ligera inclinación de cámara (roll/tilt lateral) para añadir dinamismo visual.
- **RF-05: Salto de Deslizamiento (Slide Jump)**:
  - Si el jugador salta en pleno estado de deslizamiento, aplicar un impulso vertical superior (1.2x sobre la fuerza de salto base) y proyectar la velocidad horizontal residual acumulada en el aire.

## Requisitos No Funcionales
- **RNF-01: Tipado Estático**: GDScript estrictamente tipado.
- **RNF-02: Estética Coherente**: El HUD de la interfaz y las animaciones/inclinaciones de cámara deben respetar el estilo visual PSX (Nearest-Neighbor, paleta de color limitada).

## User Stories
- Como jugador, quiero ver de forma clara mi vida, escudo y balas en el HUD para poder planificar mis movimientos de combate.
- Como jugador, quiero poder correr, agacharme y deslizarme fluidamente por el escenario para esquivar ataques y moverme a gran velocidad.
- Como jugador, quiero saltar desde un deslizamiento para alcanzar zonas más elevadas o conservar inercia aérea.

## Criterios de Aceptación
- [ ] El HUD en pantalla refleja la Salud (HP), el Escudo (Armor) y la Munición (Cargador / Reserva) de forma correcta y dinámica.
- [ ] Al disparar el arma, la munición restante en el HUD disminuye en 1 por disparo. Si el cargador se vacía, se realiza un cooldown de recarga simulado y se vuelve a llenar.
- [ ] El jugador puede sprintar con Shift incrementando su velocidad máxima de desplazamiento en tierra.
- [ ] El jugador se agacha reduciendo su colisión y la cámara desciende a su altura baja correspondiente.
- [ ] Al agacharse mientras corre, el jugador se desliza aplicando fuerza inercial temporal y tilt visual de cámara.
- [ ] Al saltar durante el deslizamiento, el salto es más alto (1.2x) y mantiene inercia horizontal en el aire.

## Fuera de Alcance
- Sistema de caída de daño por impacto a gran velocidad.
- Modificación del inventario o mecánicas de escudos consumibles (pociones, celdas de escudo).
- Animaciones complejas en 3D del cuerpo (los cambios son mecánicos/cámara).
