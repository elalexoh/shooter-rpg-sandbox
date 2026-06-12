# Especificación: Dummies de Daño y Números Flotantes

**Estado**: Borrador  
**Fecha**: 2026-06-11

## Problema / Motivación
El jugador necesita una forma de probar el daño de las armas y recibir retroalimentación visual inmediata del impacto mediante números flotantes (estilo RPG) y objetivos con comportamiento dinámico.

## Objetivo
Implementar dos dummys de prueba (uno estático y otro en movimiento constante) que reciban impactos de bala y muestren números de daño flotantes en el espacio 3D que asciendan y se desvanezcan.

## Usuarios Afectados
El jugador de shooter-sandbox que desee calibrar y testear el sistema de disparos del juego.

## Requisitos Funcionales
- **RF-01 (Objetivo Dummy)**: Crear una entidad 3D destructible/interactuable que pueda registrar impactos de bala. Tendrá una salud máxima (ej. 100) y se curará automáticamente tras unos segundos sin recibir daño.
- **RF-02 (Dummy Estático)**: Un dummy situado permanentemente en una posición del mapa.
- **RF-03 (Dummy Móvil)**: Un dummy que patrulla de forma constante de izquierda a derecha (o entre dos puntos definidos) para probar la puntería en movimiento.
- **RF-04 (Integración del Disparo)**: Modificar el sistema de disparos en `WeaponController` para detectar si el raycast impacta en un dummy y restarle vida (ej. daño base de 15 a 25 puntos aleatorios por disparo).
- **RF-05 (Números de Daño Flotantes)**: Al impactar al dummy, instanciar un elemento visual de texto en la posición exacta del impacto que:
  - Muestre el número de daño infligido.
  - Flote verticalmente hacia arriba.
  - Se desvanezca gradualmente (fade out) y se auto-elimine tras aproximadamente 0.8 segundos.
  - Utilice un comportamiento de "billboard" (que siempre mire hacia la cámara del jugador).

## Requisitos No Funcionales
- **RNF-01 (Estética Retro)**: El número flotante debe usar un nodo nativo como `Label3D` configurado con billboard, sin filtros de suavizado en fuentes para alinearse a la estética PSX. Los dummies usarán mallas low-poly representativas.

## User Stories
- Como jugador, quiero disparar a un dummy y ver números flotando con el daño exacto que le hice para probar el impacto de mi arma.
- Como jugador, quiero tener un blanco móvil que me obligue a guiar el disparo y practicar el strafe-shooting.

## Criterios de Aceptación
- [ ] Hay dos dummies en el mapa sandbox (uno fijo y uno moviéndose en vaivén).
- [ ] Disparar a los dummies reduce su vida y genera partículas de chispas en el punto de impacto.
- [ ] En la posición de impacto se crea un texto 3D que asciende y desaparece en menos de un segundo.
- [ ] El número de daño infligido varía sutilmente por disparo.
- [ ] El texto de daño siempre mira al jugador independientemente del ángulo de cámara.

## Fuera de Alcance
- Inteligencia artificial hostil o ataques del dummy al jugador.
- Efectos de daño elemental complejos en este hito.
