# Especificación: Player Controller y Mapa de Pruebas

**Estado**: Borrador  
**Fecha**: 2026-06-11  

## Problema / Motivación
Para poder probar el armamento modular, el looteo, los enemigos y el flujo RPG, es fundamental tener primero un entorno físico de pruebas (sandbox map) y un personaje jugable que pueda moverse e interactuar con la geometría del nivel utilizando físicas realistas.

## Objetivo
Implementar un mapa de pruebas (Sandbox) tridimensional básico y un Player Controller en primera persona funcional que interactúe correctamente con el entorno utilizando el motor de físicas Jolt.

## Usuarios Afectados
El jugador (para interactuar y testear las mecánicas de disparo y movimiento) y los desarrolladores (para probar armas, colisiones e IA de enemigos en el mapa).

## Requisitos Funcionales
- **RF-01: Mapa de Pruebas (Sandbox Map)**: Escena 3D que contenga un plano de suelo, rampas simples y obstáculos sólidos (cajas/bloques) para probar colisiones y desniveles.
- **RF-02: Cámara en Primera Persona**: Cámara 3D ubicada a la altura de los ojos del personaje que rote horizontal y verticalmente en base al movimiento del ratón, con captura automática del puntero en pantalla.
- **RF-03: Movimiento Físico**: Desplazamiento en 4 direcciones (WASD) adaptado a la orientación de la cámara y habilidad de salto (`CharacterBody3D`), gestionado bajo el motor de físicas Godot Jolt.
- **RF-04: Mapeo de Entradas (Input Map)**: Definición de controles estándar (`move_forward`, `move_backward`, `move_left`, `move_right`, `jump`, `ui_cancel` para liberar ratón).

## Requisitos No Funcionales
- **RNF-01: Rendimiento y Colisiones**: Movimiento suave sin tirones a través del motor de físicas Jolt 3D.
- **RNF-02: Arquitectura Desacoplada**: El controlador debe estructurarse de modo que la cámara sea un nodo secundario fácilmente modificable, permitiendo la adaptación a una perspectiva en tercera persona (TPS) en el futuro.
- **RNF-03: Robustez de Código**: Scripts escritos íntegramente en GDScript con tipado estático estricto.

## User Stories
- Como jugador, quiero moverme por el mapa usando WASD para poder desplazarme a cualquier punto del nivel.
- Como jugador, quiero rotar mi visión usando el ratón para orientarme en el espacio 3D.
- Como jugador, quiero poder saltar con la barra espaciadora para superar desniveles u obstáculos simples.
- Como jugador, quiero poder liberar el ratón con la tecla Escape para interactuar con el sistema operativo de forma sencilla.

## Criterios de Aceptación
- [ ] La escena del mapa de pruebas tiene colisionadores físicos funcionales para el suelo y los obstáculos.
- [ ] El personaje no atraviesa el suelo ni los bloques al moverse contra ellos.
- [ ] La rotación de la cámara está limitada verticalmente a 90 grados arriba/abajo para evitar giros imposibles.
- [ ] El movimiento WASD responde de manera fluida y coherente a la dirección en la que mira la cámara.
- [ ] Presionar la tecla Escape libera el ratón de la ventana del juego, y hacer clic de nuevo en la ventana lo captura de nuevo.

## Fuera de Alcance
- Modelo en tercera persona del personaje (malla visible del player).
- Mecánicas de armas, disparo o retroceso.
- Shaders de estética PSX (vertex jitter, resolución baja). Se estructurará el viewport pero los efectos estéticos se implementarán en la siguiente especificación.
- HUD/Interfaz de usuario compleja (vida, nivel).

## Dependencias / Riesgos
- Configuración correcta de Jolt Physics (ya establecida en el proyecto).
- Definición de los Inputs en el `project.godot` de forma correcta.
