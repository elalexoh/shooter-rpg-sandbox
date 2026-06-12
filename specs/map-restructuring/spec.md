# Especificación: Reestructuración de Mapa en 5 Habitaciones

**Estado**: Borrador  
**Fecha**: 2026-06-11

## Problema / Motivación
El mapa actual mezcla todas las mecánicas en una sola área abierta. Para un desarrollo modular y limpio, se necesita estructurar el sandbox de pruebas dividiéndolo en sectores especializados.

## Objetivo
Reorganizar `map_sandbox.tscn` en un diseño simétrico con 5 habitaciones en total:
- **1 Sala Central (Lobby/Spawn)**: El jugador aparece aquí. Conecta con las otras 4 habitaciones a través de puertas de acceso.
- **Habitación Norte (Entrenamiento de Movimiento)**: Contiene la escalera física, la rampa y la plataforma del segundo piso.
- **Habitación Este (Pruebas de Combate/Dummys)**: Contiene los dos dummies de daño (estático y móvil).
- **Habitación Sur (Objetos Interactuables)**: Contiene al NPC Instructor Kael y los carteles interactivos de tutorial.
- **Habitación Oeste (Vacía / Pruebas de Entorno)**: Sala vacía reservada para futuras pruebas y objetos del entorno.

## Usuarios Afectados
El desarrollador y jugador del shooter-sandbox, quienes contarán con un entorno de pruebas ordenado y segmentado.

## Requisitos Funcionales
- **RF-01 (Estructura de Paredes y Puertas)**: Dividir el mapa de 60m x 60m mediante paredes divisorias internas. Cada una de las 4 habitaciones externas tendrá una pared que la separe de la sala central y una abertura (puerta de acceso de aprox. 3m de ancho) para que el jugador pueda entrar.
- **RF-02 (Sala Central / Lobby)**: Un espacio cuadrado centrado en (0,0) de aprox. 12m x 12m. Aquí aparecerá el jugador y desde aquí elegirá a qué sala ir.
- **RF-03 (Sectores Especializados)**:
  - **Norte**: Reubicar la escalera, los escalones visuales, la rampa invisible `StairsRamp` y la plataforma elevada de entrenamiento de movimiento.
  - **Este**: Ubicar el Dummy Estático y el Dummy Móvil en un espacio idóneo para disparar a mediana/larga distancia.
  - **Sur**: Ubicar al NPC Instructor Kael y el cartel de tutorial.
  - **Oeste**: Dejar la sala vacía por ahora (o con bloques de entorno simples).
- **RF-04 (Consistencia de Colisión y Navegación)**: Asegurar que todas las nuevas paredes internas utilicen colisión (`use_collision = true`) mediante nodos CSG de Godot para que el jugador no pueda atravesarlas.

## Requisitos No Funcionales
- **RNF-01 (Estética PSX / Prototipado)**: Las nuevas paredes internas usarán el shader de cuadrícula triplanar para mantener la escala visual (Gris para paredes normales y suelos, Naranja para obstáculos o bordes).

## User Stories
- Como jugador, quiero iniciar en un punto central para decidir qué mecánica probar (movimiento, disparo o interacción) yendo a la habitación correspondiente.
- Como jugador, quiero que cada sala esté claramente delimitada para que las mecánicas no se interfieran mutuamente.

## Criterios de Aceptación
- [ ] El mapa está dividido físicamente en 1 sala central y 4 salas perimetrales (Norte, Este, Sur, Oeste).
- [ ] Hay paredes físicas colisionables dividiendo todas las salas.
- [ ] Cada sala perimetral tiene un acceso abierto (puerta) desde la sala central.
- [ ] El jugador aparece en el centro exacto.
- [ ] Las escaleras y plataformas están reubicadas en la sala Norte.
- [ ] Los dummies están en la sala Este.
- [ ] El NPC y el cartel están en la sala Sur.
- [ ] La sala Oeste está vacía.

## Fuera de Alcance
- Puertas mecánicas animadas o sistemas de llaves/desbloqueo.
