extends CharacterBody3D
class_name DamageDummy

@export_category("Estadísticas")
@export var max_health: float = 100.0
@export var regen_delay: float = 3.0 # Segundos de espera antes de regenerarse

@export_category("Movimiento de Patrullaje")
@export var is_moving: bool = false
@export var movement_range: float = 6.0 # Rango de oscilación total
@export var movement_speed: float = 2.5 # Frecuencia de oscilación

var health: float = 100.0
var regen_timer: float = 0.0
var start_x: float = 0.0

func _ready() -> void:
	health = max_health
	start_x = global_position.x

func _physics_process(delta: float) -> void:
	# Manejar regeneración automática de salud
	if regen_timer > 0.0:
		regen_timer -= delta
	else:
		if health < max_health:
			health = min(health + max_health * 0.3 * delta, max_health) # Cura 30% por segundo
			
	# Manejar movimiento de vaivén sinusoidal en X si está habilitado
	if is_moving:
		# Calcular nueva posición en base al tiempo transcurrido
		var time_elapsed: float = float(Time.get_ticks_msec()) * 0.001
		var offset_x: float = sin(time_elapsed * movement_speed) * (movement_range * 0.5)
		global_position.x = start_x + offset_x

## Método llamado al recibir un disparo
func take_damage(amount: float, hit_position: Vector3) -> void:
	health = max(health - amount, 0.0)
	regen_timer = regen_delay
	
	# Instanciar el número flotante de daño
	var damage_label: Label3D = Label3D.new()
	damage_label.text = str(int(amount))
	damage_label.set_script(preload("res://scripts/damage_number.gd"))
	
	# Añadir al mapa en lugar de al dummy, para que flote independientemente de la posición del dummy
	get_tree().current_scene.add_child(damage_label)
	damage_label.global_position = hit_position
