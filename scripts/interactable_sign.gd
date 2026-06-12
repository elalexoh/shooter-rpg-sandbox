extends Interactable
class_name InteractableSign

@export var tutorial_title: String = "TUTORIAL DE MOVIMIENTO"
@export_multiline var tutorial_text: String = "Para hacer Bunny Hop continuo (Auto-Bhop), mantén presionada la tecla de salto."

func interact(player: CharacterBody3D) -> void:
	if player.dialog_ui:
		player.dialog_ui.start_tutorial(tutorial_title, tutorial_text)
