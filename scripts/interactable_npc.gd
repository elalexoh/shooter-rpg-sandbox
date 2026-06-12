extends Interactable
class_name InteractableNPC

@export var npc_name: String = "Instructor Kael"
@export var dialog_lines: Array[String] = [
	"¡Hola, recluta!",
	"Bienvenido al mapa de pruebas del shooter-sandbox.",
	"Aquí podrás practicar tu movimiento básico y avanzado.",
	"Usa los carteles del nivel para aprender a saltar y rebotar por las paredes."
]
@export var portrait_color: Color = Color(0.2, 0.5, 0.8, 1.0)

func interact(player: CharacterBody3D) -> void:
	if player.dialog_ui:
		player.dialog_ui.start_dialog(npc_name, dialog_lines, portrait_color)
