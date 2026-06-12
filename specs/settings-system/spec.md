# Especificación: Sistema de Configuración y Persistencia

**Estado**: Borrador  
**Fecha**: 2026-06-11  

## Problema / Motivación
Los jugadores tienen diferentes preferencias de control y hardware. Para ofrecer una experiencia de juego moderna y accesible, es crucial permitir la re-configuración de botones (key rebinding) y el ajuste de la sensibilidad del ratón desde el juego, asegurando que estas preferencias se guarden localmente y se carguen automáticamente al iniciar.

## Objetivo
Implementar un sistema de persistencia de configuraciones (Settings Manager) y una interfaz de usuario básica dentro del juego que permita ajustar la sensibilidad del ratón, remapear las teclas de movimiento y salto, y guardar/cargar estos ajustes en el disco local (`user://settings.cfg`).

## Usuarios Afectados
El jugador (para personalizar su experiencia) y los desarrolladores (para garantizar que los controles del jugador siempre lean la configuración activa).

## Requisitos Funcionales
- **RF-01: Administrador de Configuración (Settings Manager)**: Singleton global (`SettingsManager`) encargado de:
  - Guardar y cargar la sensibilidad del ratón y el mapeo de teclas en un archivo de configuración (`user://settings.cfg`).
  - Aplicar las configuraciones cargadas al inicio del juego (modificando `InputMap` y la sensibilidad del Player).
- **RF-02: Remapeo de Teclas (Key Rebinding)**: Lógica para registrar un nuevo evento de teclado para una acción de entrada (`move_forward`, `move_backward`, `move_left`, `move_right`, `jump`) y reemplazar el evento anterior.
- **RF-03: Menú de Ajustes In-Game**: Interfaz gráfica accesible desde el juego (presionando Escape o un botón) que contenga:
  - Un deslizador (Slider) para ajustar la sensibilidad del ratón.
  - Botones para cada acción de movimiento que, al ser presionados, esperen a que el usuario presione una nueva tecla para remapear la acción.
  - Un botón de "Guardar y Salir" o guardado automático.

## Requisitos No Funcionales
- **RNF-01: Persistencia Eficiente**: Guardar las configuraciones en el almacenamiento seguro de usuario de Godot (`user://settings.cfg`) usando la clase nativa `ConfigFile`.
- **RNF-02: Scripts Robustos**: Código GDScript estructurado y completamente tipado de forma estática.
- **RNF-03: UI Limpia y Modular**: Interfaz de configuración creada como una escena independiente (`scenes/settings_menu.tscn`) fácil de instanciar o superponer en el mapa de pruebas.

## User Stories
- Como jugador, quiero poder cambiar la tecla para saltar a otra de mi preferencia si el Espacio no me resulta cómodo.
- Como jugador, quiero ajustar la sensibilidad de mi ratón para apuntar con precisión según mi hardware.
- Como jugador, quiero que mis controles personalizados se mantengan guardados cuando cierre y vuelva a abrir el juego.

## Criterios de Aceptación
- [ ] Al cambiar la sensibilidad del ratón en la UI, el cambio se aplica inmediatamente al movimiento de la cámara del jugador.
- [ ] Al hacer clic en un botón de remapeo de acción, el botón entra en estado "Esperando tecla..." y registra la siguiente tecla física presionada.
- [ ] Al cerrar y abrir el juego, los controles y la sensibilidad personalizados se cargan automáticamente desde `user://settings.cfg`.
- [ ] La interfaz de usuario permite restaurar los valores por defecto.

## Fuera de Alcance
- Menú principal del juego (el menú de ajustes se superpondrá directamente en el mapa sandbox mediante una tecla de pausa).
- Configuración de gráficos o sonido (solo controles y sensibilidad por ahora).

## Dependencias / Riesgos
- Modificación del script `player_controller.gd` para leer la sensibilidad dinámica desde el `SettingsManager` en lugar de usar solo una variable estática exportada.
