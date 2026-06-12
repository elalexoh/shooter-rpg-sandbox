extends Control

@export var player: CharacterBody3D

@onready var hp_bar: ProgressBar = %HPBar
@onready var hp_label: Label = %HPLabel
@onready var shield_bar: ProgressBar = %ShieldBar
@onready var shield_label: Label = %ShieldLabel
@onready var ammo_label: Label = %AmmoLabel
@onready var state_label: Label = %StateLabel

var weapon_controller: Node3D

func _ready() -> void:
	# Evitar que este control de pantalla completa absorba los clicks y movimiento del ratón
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	if player:
		weapon_controller = player.find_child("WeaponController")

func _process(_delta: float) -> void:
	if not player:
		return
		
	# Actualizar Salud
	if hp_bar:
		hp_bar.value = player.health
		hp_bar.max_value = player.max_health
	if hp_label:
		hp_label.text = "HP: %d" % int(player.health)
		
	# Actualizar Escudo
	if shield_bar:
		shield_bar.value = player.shield
		shield_bar.max_value = player.max_shield
	if shield_label:
		shield_label.text = "ESCUDO: %d" % int(player.shield)
		
	# Actualizar Munición
	if ammo_label:
		if weapon_controller:
			if weapon_controller.is_reloading:
				ammo_label.text = "MUN: RECARGANDO..."
			else:
				ammo_label.text = "MUN: %d / %d" % [weapon_controller.current_ammo, weapon_controller.reserve_ammo]
		else:
			ammo_label.text = "MUN: -- / --"
			
	# Actualizar Estado de Movimiento
	if state_label:
		var state_text: String = "QUIETO"
		
		# Determinar estado
		if player.wall_bounce_timer > 0.0:
			state_text = "REBOTE EN PARED"
		elif not player.is_on_floor():
			state_text = "EN EL AIRE"
		elif player.is_sliding:
			state_text = "DESLIZANDOSE (SLIDE)"
		elif player.is_crouching:
			state_text = "AGACHADO"
		elif player.is_sprinting:
			state_text = "CORRIENDO (SPRINT)"
		elif player.velocity.length() > 0.1:
			state_text = "CAMINANDO"
			
		state_label.text = "ESTADO: " + state_text
