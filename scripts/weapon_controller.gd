extends Node3D

@export_category("Configuración del Arma")
@export var fire_rate: float = 0.15 # Cooldown en segundos entre disparos (aprox. 400 RPM)
@export var recoil_amount: float = 0.08 # Desplazamiento hacia atrás en Z
@export var recoil_recovery_speed: float = 12.0

@export_category("Sistema de Munición")
@export var max_ammo: int = 30
@export var reserve_ammo: int = 90
@export var reload_duration: float = 1.3

@export_category("Referencias de Nodos")
@export var raycast: RayCast3D
@export var weapon_mesh: Node3D
@export var impact_effect_scene: PackedScene = preload("res://scenes/impact_effect.tscn")

var cooldown_timer: float = 0.0
var default_weapon_pos: Vector3 = Vector3.ZERO
var audio_player: AudioStreamPlayer
var reload_audio: AudioStreamPlayer

var current_ammo: int = 30
var is_reloading: bool = false
var reload_timer: float = 0.0

# Bandera para habilitar/deshabilitar el disparo (por ejemplo, durante la pausa)
var is_active: bool = true

func _ready() -> void:
	current_ammo = max_ammo
	
	# Guardar la posición inicial del modelo del arma para el retroceso
	if weapon_mesh:
		default_weapon_pos = weapon_mesh.position
		
	# Configurar el reproductor de sonido de disparo procedural
	audio_player = AudioStreamPlayer.new()
	audio_player.stream = AudioSynth.generate_shoot_sound()
	audio_player.volume_db = -5.0
	audio_player.bus = &"Master"
	add_child(audio_player)
	
	# Configurar el reproductor de sonido de recarga procedural
	reload_audio = AudioStreamPlayer.new()
	reload_audio.stream = AudioSynth.generate_reload_sound()
	reload_audio.volume_db = -2.0
	reload_audio.bus = &"Master"
	add_child(reload_audio)

func _process(delta: float) -> void:
	# Reducir temporizador de disparo
	if cooldown_timer > 0.0:
		cooldown_timer -= delta
		
	# Manejar proceso de recarga
	if is_reloading:
		reload_timer -= delta
		# Animación simple de recarga: bajar el arma en Y
		if weapon_mesh:
			weapon_mesh.position.y = lerp(weapon_mesh.position.y, default_weapon_pos.y - 0.25, 10.0 * delta)
		
		if reload_timer <= 0.0:
			complete_reload()
	else:
		# Recuperar retroceso visual y posición original gradualmente
		if weapon_mesh:
			weapon_mesh.position = weapon_mesh.position.lerp(default_weapon_pos, recoil_recovery_speed * delta)
		
	# Procesar disparo si se presiona el botón, no está en cooldown, tiene balas y no está recargando
	if is_active and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if Input.is_action_pressed("shoot") and cooldown_timer <= 0.0 and not is_reloading:
			if current_ammo > 0:
				shoot()
			else:
				start_reload()

func shoot() -> void:
	cooldown_timer = fire_rate
	current_ammo -= 1
	
	# Reproducir sonido
	if audio_player:
		audio_player.play()
		
	# Aplicar retroceso visual (mover hacia atrás en el eje Z local)
	if weapon_mesh:
		weapon_mesh.position.z = default_weapon_pos.z + recoil_amount
		
	# Verificar impacto de la bala
	if raycast and raycast.is_colliding():
		var point: Vector3 = raycast.get_collision_point()
		var normal: Vector3 = raycast.get_collision_normal()
		var collider: Object = raycast.get_collider()
		
		if collider and collider.has_method("take_damage"):
			var damage: int = randi_range(15, 25)
			collider.take_damage(damage, point)
		
		# Instanciar el efecto de impacto
		if impact_effect_scene:
			var effect: Node3D = impact_effect_scene.instantiate() as Node3D
			
			# Añadir como hijo del colisionador para que el impacto se mueva con él (ej: dummies)
			if collider:
				collider.add_child(effect)
			else:
				get_tree().current_scene.add_child(effect)
				
			effect.global_position = point
			
			# Alinear el eje Z del efecto con la normal de la colisión usando transformaciones globales
			var up_dir: Vector3 = Vector3.UP
			if abs(normal.dot(Vector3.UP)) > 0.99:
				up_dir = Vector3.FORWARD
			effect.global_transform.basis = Basis.looking_at(-normal, up_dir)
			
	# Si nos quedamos sin balas al disparar, iniciar recarga
	if current_ammo <= 0:
		start_reload()

func start_reload() -> void:
	if is_reloading or (reserve_ammo <= 0 and current_ammo == 0):
		# Auto-recarga de reserva si nos quedamos totalmente sin balas en el sandbox
		if reserve_ammo <= 0 and current_ammo == 0:
			reserve_ammo = 90
		else:
			return
			
	is_reloading = true
	reload_timer = reload_duration
	if reload_audio:
		reload_audio.play()

func complete_reload() -> void:
	is_reloading = false
	var needed: int = max_ammo - current_ammo
	var to_load: int = min(needed, reserve_ammo)
	current_ammo += to_load
	reserve_ammo -= to_load
