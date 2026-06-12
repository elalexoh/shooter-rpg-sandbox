extends CollisionObject3D
class_name Interactable

## Mensaje descriptivo que aparece en el HUD al apuntar al objeto
@export var prompt_message: String = "Interactuar"

## Método virtual que debe ser sobreescrito por clases hijas
func interact(_player: CharacterBody3D) -> void:
	pass
