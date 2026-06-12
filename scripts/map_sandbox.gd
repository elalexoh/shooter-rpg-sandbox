extends Node3D

@onready var settings_menu: Control = $CanvasLayer/SettingsMenu

func _unhandled_input(event: InputEvent) -> void:
	# Al presionar Escape (ui_cancel), abrir el menú de ajustes si está oculto
	if event.is_action_pressed("ui_cancel"):
		if not settings_menu.visible:
			settings_menu.open_menu()
			# Marcar el input como manejado para que otros nodos no lo procesen
			get_viewport().set_input_as_handled()
