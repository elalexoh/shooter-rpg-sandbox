extends CharacterBody3D

@export_category("Físicas Boomer Shooter (Quake/Source)")
@export var max_ground_speed: float = 9.0
@export var ground_acceleration: float = 12.0
@export var ground_friction: float = 6.0

@export_category("Movimiento en el Aire (Bhop & Redirección)")
@export var max_air_speed: float = 1.5          # Límite de velocidad aérea en dirección frontal/lateral directa
@export var air_acceleration: float = 120.0       # Alta aceleración en aire (strafe-jumping)
@export var air_redirection_speed: float = 6.0    # Velocidad para redireccionar la inercia (ajustada para mayor suavidad)
@export var auto_bhop: bool = true              # Permite saltar continuamente manteniendo la tecla presionada

@export_category("Salto y Gravedad")
@export var jump_velocity: float = 7.0
@export var jump_gravity_multiplier: float = 1.0
@export var fall_gravity_multiplier: float = 1.8

@export_category("Estadísticas del Personaje")
@export var max_health: float = 100.0
@export var max_shield: float = 100.0

@export_category("Mecánicas Avanzadas de Movimiento")
@export var max_sprint_speed: float = 13.5
@export var max_crouch_speed: float = 4.5
@export var slide_boost: float = 1.5 # Impulso inicial de velocidad
@export var slide_friction: float = 1.6 # Fricción reducida en slide
@export var slide_duration: float = 1.0 # Duración máxima del slide
@export var slide_camera_tilt: float = 4.5 # Inclinación de cámara en grados Z

# Estadísticas en tiempo real
var health: float = 100.0
var shield: float = 50.0

# Obtener los settings de gravedad por defecto del proyecto.
var base_gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

# Evita que el roce del suelo absorba la inercia del salto en los primeros frames
var just_jumped: bool = false

# Estado de movimiento avanzado
var is_sprinting: bool = false
var is_crouching: bool = false
var is_sliding: bool = false
var slide_timer: float = 0.0
var slide_dir: Vector3 = Vector3.ZERO
var active_max_speed: float = 9.0

# Habilidad de rebote en la pared (Wall Bounce)
var can_wall_bounce: bool = false
var wall_bounce_timer: float = 0.0
var wall_bounce_grace_timer: float = 0.0
var is_interacting: bool = false

# Nodos de la cámara y pivote
@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/Camera3D
@onready var weapon_ui: CanvasLayer = $WeaponUI
@onready var collision_shape: CollisionShape3D = $CollisionShape3D
@onready var ceiling_raycast: RayCast3D = $CeilingRayCast
@onready var interact_raycast: RayCast3D = %InteractRayCast
@onready var interact_prompt: Label = %InteractPrompt
@onready var dialog_ui: DialogUI = %DialogUI
@onready var weapon_controller: Node3D = $CameraPivot/Camera3D/WeaponController

func _ready() -> void:
	health = max_health
	# Capturar el ratón en la ventana del juego por defecto
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if interact_prompt:
		interact_prompt.hide()
		
	if dialog_ui:
		dialog_ui.dialog_started.connect(_on_dialog_started)
		dialog_ui.dialog_ended.connect(_on_dialog_ended)

func _process(delta: float) -> void:
	# Ocultar la retícula si el ratón está visible o el juego está pausado
	if weapon_ui:
		weapon_ui.visible = (Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and not get_tree().paused)
		
	# Procesar cambios visuales de agacharse y deslizarse suavemente
	update_crouch_height(delta)

func _unhandled_input(event: InputEvent) -> void:
	if is_interacting:
		return
		
	# Iniciar interacción física si apuntamos a un objeto interactuable
	if event.is_action_pressed("interact"):
		if interact_raycast and interact_raycast.is_colliding():
			var collider: Object = interact_raycast.get_collider()
			if collider is Interactable:
				collider.interact(self)
				get_viewport().set_input_as_handled()
				return
				
	# Rotación de cámara con el movimiento del ratón
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var sensitivity: float = SettingsManager.mouse_sensitivity * 0.0007
		# Rotación horizontal (Eje Y) aplicada al cuerpo entero del jugador
		rotate_y(-event.relative.x * sensitivity)
		
		# Rotación vertical (Eje X) aplicada únicamente al pivote de la cámara
		camera_pivot.rotate_x(-event.relative.y * sensitivity)
		
		# Limitar la rotación vertical para evitar que la cámara gire por completo
		camera_pivot.rotation.x = clamp(camera_pivot.rotation.x, deg_to_rad(-89.0), deg_to_rad(89.0))
		
	# Liberar o capturar el ratón al presionar Escape o hacer click
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	if is_interacting:
		# Frenar al jugador de inmediato
		velocity.x = 0.0
		velocity.z = 0.0
		if not is_on_floor():
			var active_gravity: float = base_gravity * fall_gravity_multiplier
			velocity.y -= active_gravity * delta
		move_and_slide()
		if interact_prompt:
			interact_prompt.hide()
		return

	# Decrementar temporizador visual del rebote en pared
	if wall_bounce_timer > 0.0:
		wall_bounce_timer -= delta
		
	# Lógica de gracia/coyote-time para el wall bounce tras un deslizamiento
	if is_sliding:
		wall_bounce_grace_timer = 0.25
		can_wall_bounce = true
	else:
		if wall_bounce_grace_timer > 0.0:
			wall_bounce_grace_timer -= delta
			can_wall_bounce = true
		elif is_on_floor():
			can_wall_bounce = false

	# 1. Aplicar Gravedad Asimétrica
	if not is_on_floor():
		var active_gravity: float = base_gravity
		if velocity.y > 0.0:
			active_gravity *= jump_gravity_multiplier
		else:
			active_gravity *= fall_gravity_multiplier
		velocity.y -= active_gravity * delta
		# Si ya estamos en el aire, apagar la bandera de salto reciente
		just_jumped = false

	# 2. Entrada de Movimiento (wish_dir)
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var wish_dir: Vector3 = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	# 3. Detectar si el jugador quiere saltar
	var wants_to_jump: bool = false
	if auto_bhop:
		wants_to_jump = Input.is_action_pressed("jump")
	else:
		wants_to_jump = Input.is_action_just_pressed("jump")
		
	# Lógica especial de Rebote en Pared (Wall Bounce)
	# Requiere presionar el botón de saltar justamente cuando se está colisionando con una pared en el aire
	if not is_on_floor() and is_on_wall() and can_wall_bounce:
		if Input.is_action_just_pressed("jump"):
			perform_wall_bounce()
			wants_to_jump = false

	# 4. Manejar estados de Crouch, Sprint y Slide
	var wants_to_crouch: bool = Input.is_action_pressed("crouch")
	var wants_to_sprint: bool = Input.is_action_pressed("sprint")
	
	if not wants_to_crouch:
		if is_crouching or is_sliding:
			# Solo permitir levantarse si no hay techo colisionando
			if ceiling_raycast and not ceiling_raycast.is_colliding():
				is_crouching = false
				is_sliding = false
	else:
		if is_on_floor():
			if not is_crouching and not is_sliding:
				var vel_xz: Vector3 = Vector3(velocity.x, 0.0, velocity.z)
				# Iniciar slide si la velocidad actual supera la velocidad máxima de caminata (tiene inercia de sprint/bhop)
				if vel_xz.length() > max_ground_speed * 1.02:
					start_slide(wish_dir)
				else:
					is_crouching = true

	# 5. Movimiento según estado física de Godot
	if is_on_floor():
		if wants_to_jump:
			# Salto potenciado en slide (Slide Jump 1.2x vertical)
			var jump_mult: float = 1.2 if is_sliding else 1.0
			velocity.y = jump_velocity * jump_mult
			just_jumped = true
			is_sliding = false
			apply_air_movement(wish_dir, delta)
		else:
			# Evitar fricción terrestre al saltar
			if just_jumped and velocity.y > 0.0:
				apply_air_movement(wish_dir, delta)
			else:
				just_jumped = false
				if is_sliding:
					process_slide(delta)
				else:
					apply_friction(delta)
					
					# Calcular la velocidad máxima basada en el estado actual
					var target_speed_limit: float = max_ground_speed
					is_sprinting = false
					if is_crouching:
						target_speed_limit = max_crouch_speed
					elif wants_to_sprint and input_dir.y < -0.1: # Corriendo hacia adelante (W)
						target_speed_limit = max_sprint_speed
						is_sprinting = true
						
					# Transición gradual de velocidad máxima (aceleración/desaceleración)
					active_max_speed = lerp(active_max_speed, target_speed_limit, 5.0 * delta)
					
					accelerate(wish_dir, active_max_speed, ground_acceleration, delta)
	else:
		# Si saltamos en pleno slide conservamos inercia aérea reduciendo el frenado
		apply_air_movement(wish_dir, delta)

	move_and_slide()
	_process_interaction()

# Inicia la fuerza física y visual de deslizamiento (slide)
func start_slide(wish_dir: Vector3) -> void:
	is_sliding = true
	is_crouching = true
	slide_timer = slide_duration
	can_wall_bounce = true # Activar la elegibilidad de wall bounce
	wall_bounce_grace_timer = 0.25
	
	if wish_dir != Vector3.ZERO:
		slide_dir = wish_dir.normalized()
	else:
		slide_dir = -transform.basis.z.normalized()
		
	# Boost de velocidad de deslizamiento inicial
	var current_vel_xz: Vector3 = Vector3(velocity.x, 0.0, velocity.z)
	var base_speed: float = current_vel_xz.length()
	var final_slide_speed: float = max(base_speed * slide_boost, max_sprint_speed * 1.1)
	
	velocity.x = slide_dir.x * final_slide_speed
	velocity.z = slide_dir.z * final_slide_speed

# Controla la fricción y desaceleración del deslizamiento
func process_slide(delta: float) -> void:
	slide_timer -= delta
	
	var vel_xz: Vector3 = Vector3(velocity.x, 0.0, velocity.z)
	var current_speed: float = vel_xz.length()
	
	# Terminar el deslizamiento si el tiempo expira o bajamos del límite de velocidad de agachado
	if slide_timer <= 0.0 or current_speed < max_crouch_speed:
		is_sliding = false
		is_crouching = true # Permanecer agachado
		return
		
	# Fricción reducida al deslizarse
	var drop: float = current_speed * slide_friction * delta
	var new_speed: float = max(current_speed - drop, 0.0)
	
	velocity.x = (velocity.x / current_speed) * new_speed
	velocity.z = (velocity.z / current_speed) * new_speed

# Controla la altura física y posición de la cámara de forma fluida
func update_crouch_height(delta: float) -> void:
	if not collision_shape or not camera_pivot or not camera:
		return
		
	var shape: CapsuleShape3D = collision_shape.shape as CapsuleShape3D
	if not shape:
		return
		
	var target_height: float = 1.0 if is_crouching else 2.0
	shape.height = lerp(shape.height, target_height, 14.0 * delta)
	collision_shape.position.y = shape.height / 2.0
	
	var target_cam_y: float = 0.8 if is_crouching else 1.6
	camera_pivot.position.y = lerp(camera_pivot.position.y, target_cam_y, 14.0 * delta)
	
	# Inclinación lateral de la cámara (roll) durante el deslizamiento
	var target_tilt: float = 0.0
	if is_sliding:
		target_tilt = deg_to_rad(-slide_camera_tilt)
	camera.rotation.z = lerp(camera.rotation.z, target_tilt, 10.0 * delta)

# Control de movimiento aéreo (Quake strafe + Valorant redirection)
func apply_air_movement(wish_dir: Vector3, delta: float) -> void:
	var vel_xz: Vector3 = Vector3(velocity.x, 0.0, velocity.z)
	var current_speed: float = vel_xz.length()
	
	# Redireccionar el vector de inercia si el jugador presiona una dirección diferente en el aire
	if wish_dir != Vector3.ZERO and current_speed > 0.1:
		var target_vel: Vector3 = wish_dir * current_speed
		# Mezclamos la dirección de la velocidad actual con la deseada (wish_dir)
		var redirected_vel: Vector3 = vel_xz.lerp(target_vel, air_redirection_speed * delta)
		
		# Evitar la pérdida de velocidad drástica por la interpolación lineal entre vectores
		# (Recuperamos el 55% de la velocidad perdida en la interpolación lineal, aplicando un 45% de fricción/pérdida aérea para mayor peso físico)
		var ideal_speed: float = current_speed
		var lerp_loss: float = ideal_speed - redirected_vel.length()
		var final_speed: float = ideal_speed - (lerp_loss * 0.45)
		
		if redirected_vel.length() > 0.001:
			redirected_vel = redirected_vel.normalized() * final_speed
		velocity.x = redirected_vel.x
		velocity.z = redirected_vel.z
		
	# Aplicar la aceleración aérea de Quake
	accelerate(wish_dir, max_air_speed, air_acceleration, delta)

# Algoritmo de fricción terrestre de Quake
func apply_friction(delta: float) -> void:
	var vel_xz: Vector3 = Vector3(velocity.x, 0.0, velocity.z)
	var speed_current: float = vel_xz.length()
	
	if speed_current < 0.1:
		velocity.x = 0.0
		velocity.z = 0.0
		return
		
	# Calcular la pérdida de velocidad por fricción
	var drop: float = speed_current * ground_friction * delta
	var new_speed: float = max(speed_current - drop, 0.0)
	
	# Escalar velocidad horizontal
	velocity.x = (velocity.x / speed_current) * new_speed
	velocity.z = (velocity.z / speed_current) * new_speed

# Fórmula matemática de aceleración de vectores (Quake/Source Air Accelerate)
func accelerate(wish_dir: Vector3, wish_speed: float, accel: float, delta: float) -> void:
	if wish_dir == Vector3.ZERO:
		return
		
	# Proyectar la velocidad actual sobre la dirección deseada
	var current_speed_proj: float = Vector3(velocity.x, 0.0, velocity.z).dot(wish_dir)
	
	# Calcular cuánta velocidad adicional podemos añadir
	var add_speed: float = wish_speed - current_speed_proj
	
	if add_speed <= 0.0:
		return
		
	# Calcular la velocidad a añadir en este frame
	var accel_speed: float = accel * delta * wish_speed
	
	# Limitar para no exceder la velocidad máxima permitida en este vector
	if accel_speed > add_speed:
		accel_speed = add_speed
		
	# Aplicar el vector de aceleración al movimiento horizontal
	velocity.x += accel_speed * wish_dir.x
	velocity.z += accel_speed * wish_dir.z

# Ejecuta el rebote físico contra la pared conservando y potenciando el impulso
func perform_wall_bounce() -> void:
	var wall_normal: Vector3 = get_wall_normal()
	var normal_xz: Vector3 = Vector3(wall_normal.x, 0.0, wall_normal.z).normalized()
	
	var vel_xz: Vector3 = Vector3(velocity.x, 0.0, velocity.z)
	var incoming_speed: float = vel_xz.length()
	
	# Reflejar la dirección de velocidad horizontal sobre la normal de la pared
	var bounce_dir: Vector3 = vel_xz.reflect(normal_xz).normalized()
	
	# Asegurarse de que el rebote siempre empuje hacia afuera de la pared
	if bounce_dir == Vector3.ZERO or bounce_dir.dot(normal_xz) < 0.2:
		bounce_dir = (normal_xz + bounce_dir * 0.5).normalized()
		
	# Aumentar la velocidad del rebote (1.15x velocidad entrante o mínimo 1.2x velocidad de sprint)
	var bounce_speed: float = max(incoming_speed * 1.15, max_sprint_speed * 1.2)
	
	velocity.x = bounce_dir.x * bounce_speed
	velocity.z = bounce_dir.z * bounce_speed
	velocity.y = jump_velocity * 1.15 # Impulso de salto vertical de 1.15x
	
	# Consumir el bounce
	can_wall_bounce = false
	wall_bounce_timer = 0.6
	
	# Reproducir el sonido procedural de rebote
	play_synth_sound(AudioSynth.generate_bounce_sound())

# Instancia un AudioStreamPlayer temporal para reproducir SFX dinámicos
func play_synth_sound(stream: AudioStreamWAV) -> void:
	var audio_player: AudioStreamPlayer = AudioStreamPlayer.new()
	audio_player.stream = stream
	add_child(audio_player)
	audio_player.play()
	audio_player.finished.connect(audio_player.queue_free)

func _process_interaction() -> void:
	if not interact_raycast or not interact_prompt:
		return
		
	if interact_raycast.is_colliding():
		var collider: Object = interact_raycast.get_collider()
		if collider is Interactable:
			var bind_key_name: String = "E"
			if SettingsManager:
				var val: int = SettingsManager.keybindings.get("interact", KEY_E)
				if val >= 1 and val < 32:
					bind_key_name = "Click " + str(val)
				else:
					bind_key_name = OS.get_keycode_string(val)
			
			interact_prompt.text = "[%s] %s" % [bind_key_name, collider.prompt_message]
			interact_prompt.show()
			return
			
	interact_prompt.hide()

func _on_dialog_started() -> void:
	is_interacting = true
	if weapon_controller:
		weapon_controller.is_active = false

func _on_dialog_ended() -> void:
	is_interacting = false
	if weapon_controller:
		weapon_controller.is_active = true
