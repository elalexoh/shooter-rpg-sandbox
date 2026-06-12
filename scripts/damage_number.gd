extends Label3D
class_name DamageNumber

func _ready() -> void:
	# Configurar estilo visual retro PSX y billboard
	billboard = BaseMaterial3D.BILLBOARD_ENABLED
	no_depth_test = true
	pixel_size = 0.0055 # Ajuste para que se vea un poco más grande
	texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	
	# Color amarillo/naranja retro llamativo con contorno negro
	modulate = Color(1.0, 0.85, 0.0, 1.0)
	outline_modulate = Color(0.0, 0.0, 0.0, 1.0)
	outline_size = 4
	
	# Posición inicial aleatoria sutil para que no se superpongan exactamente
	position += Vector3(randf_range(-0.15, 0.15), randf_range(-0.1, 0.1), randf_range(-0.15, 0.15))
	
	# Crear animación de flotado y desvanecimiento (Tween)
	var tween: Tween = create_tween().set_parallel(true)
	
	# Flotar hacia arriba en Y local/global
	var target_y: float = position.y + 0.8
	tween.tween_property(self, "position:y", target_y, 0.75).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	# Desvanecer la opacidad
	tween.tween_property(self, "modulate:a", 0.0, 0.75).set_trans(Tween.TRANS_LINEAR)
	
	# Auto-eliminarse al finalizar
	tween.chain().tween_callback(queue_free)
