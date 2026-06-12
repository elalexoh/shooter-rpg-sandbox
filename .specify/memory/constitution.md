# Constitución del Proyecto: shooter-sandbox

## Identidad del Proyecto
- **Nombre**: shooter-sandbox
- **Descripción**: RPG Sandbox de disparos en primera persona (FPS) con estética retro de PlayStation 1 (PSX) y mecánicas modernas de looteo procedural, clases y crafting modular de armas.
- **Stack tecnológico principal**: Godot 4.6 (GDScript), Jolt Physics 3D, Forward Plus rendering.

## Principios de Arquitectura
- **Estructura Extensible de Cámara**: Diseñar el Player Controller con la cámara desacoplada o fácilmente conmutable para soportar transición entre Primera Persona (FPS) y Tercera Persona (TPS) en el futuro.
- **Modularidad de Armas**: Sistema de armas basado en componentes modulares independientes (ej: Receptor, Cañón, Mira, Culata, Cargador). Cada parte es un recurso o nodo que modifica las estadísticas base de la estructura del arma.
- **Arquitectura Basada en Datos (Data-Driven)**: Definición de partes de armas, rarezas, niveles de enemigos y estadísticas a través de `Resource` de Godot para facilitar el balanceo y la generación procedural.
- **Desacoplamiento de UI**: Interfaz de usuario (Inventario tipo lista, Crafting, Level Up) totalmente separada de la lógica de simulación física y combate.

## Estándares de Código
- **Tipado Estático Obligatorio**: Todo código en GDScript debe usar tipado estático (variables, retornos y argumentos de funciones) para evitar bugs en la manipulación de piezas de armas procedurales.
- **Estilo GDScript**: Seguir la guía de estilo oficial de Godot (tabs para indentación, snake_case para variables/funciones, PascalCase para clases).
- **Node Paths**: Utilizar `@export` y `%UniqueNodeNames` en lugar de `get_node()` rígidos.

## Estándares de Estética Retro (PSX)
- **Resolución**: Renderizado 3D a través de un `SubViewport` con resolución baja nativa (sugerido: 640x360 para mantener aspecto 16:9 moderno pero pixelado, o 320x240 para 4:3 clásico) con escalado de tipo "Viewport" para conservar bordes definidos.
- **Shaders Retro**: Uso de shaders 3D personalizados para emular:
  - **Vertex Jittering**: Simulación de la falta de precisión de coma flotante de la PSX.
  - **Affine Texture Mapping**: Distorsión de textura al no aplicar corrección de perspectiva.
  - **Nearest-Neighbor Filtering**: Texturas pixeladas sin suavizado (mipmaps deshabilitados).
- **Modelado Low-Poly**: Modelos 3D simples de pocos polígonos combinados con texturas pixel art de baja resolución (ej: 32x32 o 64x64 píxeles).

## Estándares de Jugabilidad y Combate
- **Feedback Inmediato (Juice)**: Efectos de sonido (SFX), destellos de cañón (muzzle flashes), eyección de casquillos y efectos de impacto (partículas retro) obligatorios.
- **Física de Jolt**: Movimiento del jugador guiado por físicas consistentes en `_physics_process`.
- **Loot & Rarezas**: Generación de armas aleatorias con rarezas (Común, Poco Común, Raro, Épico, Legendario) y modificadores de daño elemental (Fuego, Electricidad, Tóxico/Ácido).
- **Enemigos**: Controlados por una IA básica con nivel de escalado, barra de vida flotante e indicación de su clase (Corto, Medio, Largo alcance).

## Flujo de Trabajo (SDD - Spec-Driven Development)
1. **Especificar (`/speckit.specify`)**: Definir la feature detalladamente en `specs/<feature>/spec.md`.
2. **Planificar (`/speckit.plan`)**: Estructurar los cambios técnicos y la arquitectura en `plan.md`.
3. **Tareas (`/speckit.tasks`)**: Desglosar la implementación en `tasks.md`.
4. **Implementar (`/speckit.implement`)**: Codificar incrementalmente de forma limpia y tipada, probando constantemente en sandboxes dedicados.
