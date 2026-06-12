extends Control

func _ready() -> void:
	# Asegurar que el control ocupe toda la pantalla para poder calcular el centro
	set_anchors_preset(Control.PRESET_FULL_RECT)
	# Ignorar clicks del ratón para no bloquear la interactividad de la UI
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw() -> void:
	var center: Vector2 = size / 2.0
	var color: Color = Color(0.0, 1.0, 0.0, 0.8) # Verde brillante clásico retro
	
	# Dibujar cruz pixel-perfect
	# Línea horizontal (12px de ancho, 2px de alto)
	draw_rect(Rect2(center.x - 6, center.y - 1, 12, 2), color)
	# Línea vertical (2px de ancho, 12px de alto)
	draw_rect(Rect2(center.x - 1, center.y - 6, 2, 12), color)
