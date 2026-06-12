# Especificación: Sistema de Interacción y Diálogos RPG

**Estado**: Borrador  
**Fecha**: 2026-06-11

## Problema / Motivación
El jugador necesita aprender las complejas mecánicas de movimiento (bhop, slide-jump, wall bounce) mediante explicaciones in-game y tener interacciones narrativas clásicas que den vida al sandbox.

## Objetivo
Implementar un sistema de interacción en primera persona que permita leer carteles de tutorial interactivos y conversar con NPCs a través de un panel de diálogos estilo RPG clásico con interfaz retro (PSX).

## Usuarios Afectados
El jugador de shooter-sandbox que desee conocer las mecánicas básicas y avanzadas mediante tutoriales in-game o interactuar con personajes del mapa.

## Requisitos Funcionales
- **RF-01 (Mapeo de Input)**: Configurar la acción de entrada `interact` (tecla E por defecto) en el mapa de inputs, permitiendo su persistencia y rebind en el menú de pausa.
- **RF-02 (Detección de Objetos)**: Incorporar un raycast de detección de interacción en la cámara del jugador de hasta 3.5 metros para colisionar con interactuables.
- **RF-03 (HUD Prompt)**: Mostrar una etiqueta visual en el centro del HUD ("E: [Acción]") cuando el raycast apunte a un objeto interactuable.
- **RF-04 (Cartel de Tutorial)**: Crear un cartel 3D interactivo que al pulsar `interact` abra un panel centrado de tutorial (Título y Contenido largo), bloqueando el movimiento del jugador.
- **RF-05 (NPC RPG Dialog)**: Crear un NPC interactivo que al activarse despliegue una caja inferior con un Portrait (caja de retrato), el nombre del emisor y diálogo con efecto de máquina de escribir letra por letra (autotipado).
- **RF-06 (Control de Flujo de Diálogo)**: Al pulsar `interact` durante el autotipado del diálogo del NPC, se debe mostrar todo el texto de la línea actual de inmediato (skip typing). Si el texto ya está completo, avanzar a la siguiente línea de diálogo o cerrar si es la última.
- **RF-07 (Bloqueo de Estado)**: Pausar/desactivar la capacidad de disparar y moverse mientras se esté en una interfaz de diálogo o tutorial activa.

## Requisitos No Funcionales
- **RNF-01 (Estética Retro PSX)**: Las ventanas de diálogo y tutorial deben emular el estilo visual de la consola PlayStation 1 (paneles oscuros translúcidos, bordes planos blancos y fuentes nítidas sin filtros).

## User Stories
- Como jugador, quiero poder interactuar con objetos del mapa para aprender mecánicas complejas como el Wall Bounce sin salir de la escena de juego.
- Como jugador, quiero hablar con NPCs y poder saltar/avanzar el texto de diálogo de manera fluida usando la misma tecla de interacción.

## Criterios de Aceptación
- [ ] La acción `interact` está configurada, se guarda/carga de la configuración y es remapeable en los controles.
- [ ] El apuntador detecta correctamente carteles e indica el prompt en pantalla.
- [ ] Al presionar interactuar en un cartel, se despliega el menú de tutorial bloqueando el movimiento y se cierra presionando la tecla de interacción o aceptar.
- [ ] Al hablar con el NPC se inicia el diálogo inferior con el texto autotipándose; presionar interactuar completa la línea, y presionarlo otra vez avanza a la siguiente o sale.
- [ ] El ratón permanece capturado y no se puede disparar ni mover el personaje durante el diálogo o tutorial.

## Fuera de Alcance
- Ramificaciones de diálogo complejas o árboles de decisión.
- Actores con animaciones complejas (se usarán mallas de prototipado retro 3D).

## Dependencias / Riesgos
- Ninguna. La lógica de diálogo se implementará nativamente en GDScript.
