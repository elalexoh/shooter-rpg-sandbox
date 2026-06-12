extends Control

# Nodos de la UI
@onready var sensitivity_slider: HSlider = %SensitivitySlider
@onready var sensitivity_value_label: Label = %SensitivityValueLabel

@onready var btn_forward: Button = %BtnForward
@onready var btn_backward: Button = %BtnBackward
@onready var btn_left: Button = %BtnLeft
@onready var btn_right: Button = %BtnRight
@onready var btn_jump: Button = %BtnJump
@onready var btn_shoot: Button = %BtnShoot
@onready var btn_sprint: Button = %BtnSprint
@onready var btn_crouch: Button = %BtnCrouch
@onready var btn_interact: Button = %BtnInteract

@onready var btn_save: Button = %BtnSave
@onready var btn_reset: Button = %BtnReset
@onready var btn_close: Button = %BtnClose
@onready var btn_exit: Button = %BtnExit

# Estado del remapeo
var active_rebind_action: String = ""

func _ready() -> void:
	# Ocultar el menú al inicio y desactivar pausa por defecto para este nodo
	process_mode = PROCESS_MODE_WHEN_PAUSED
	hide()
	
	# Conectar señales
	sensitivity_slider.value_changed.connect(_on_sensitivity_changed)
	btn_forward.pressed.connect(func(): _start_rebinding("move_forward", btn_forward))
	btn_backward.pressed.connect(func(): _start_rebinding("move_backward", btn_backward))
	btn_left.pressed.connect(func(): _start_rebinding("move_left", btn_left))
	btn_right.pressed.connect(func(): _start_rebinding("move_right", btn_right))
	btn_jump.pressed.connect(func(): _start_rebinding("jump", btn_jump))
	btn_shoot.pressed.connect(func(): _start_rebinding("shoot", btn_shoot))
	btn_sprint.pressed.connect(func(): _start_rebinding("sprint", btn_sprint))
	btn_crouch.pressed.connect(func(): _start_rebinding("crouch", btn_crouch))
	btn_interact.pressed.connect(func(): _start_rebinding("interact", btn_interact))
	
	btn_save.pressed.connect(_on_save_pressed)
	btn_reset.pressed.connect(_on_reset_pressed)
	btn_close.pressed.connect(_on_close_pressed)
	btn_exit.pressed.connect(_on_exit_pressed)
	
	# Inicializar la UI con los valores actuales del SettingsManager
	update_ui_values()

# Obtiene la representación en texto del mapeo (soporta mouse y teclado)
func get_binding_name(value: int) -> String:
	if value >= 1 and value < 32:
		match value:
			MOUSE_BUTTON_LEFT: return "Click Izq."
			MOUSE_BUTTON_RIGHT: return "Click Der."
			MOUSE_BUTTON_MIDDLE: return "Click Central"
			_: return "Mouse " + str(value)
	return OS.get_keycode_string(value)

# Actualizar el contenido visual del menú con los datos en memoria
func update_ui_values() -> void:
	# Sensibilidad
	sensitivity_slider.value = SettingsManager.mouse_sensitivity
	sensitivity_value_label.text = "%.1f" % SettingsManager.mouse_sensitivity
	
	# Botones de teclas
	btn_forward.text = get_binding_name(SettingsManager.keybindings["move_forward"])
	btn_backward.text = get_binding_name(SettingsManager.keybindings["move_backward"])
	btn_left.text = get_binding_name(SettingsManager.keybindings["move_left"])
	btn_right.text = get_binding_name(SettingsManager.keybindings["move_right"])
	btn_jump.text = get_binding_name(SettingsManager.keybindings["jump"])
	btn_shoot.text = get_binding_name(SettingsManager.keybindings["shoot"])
	btn_sprint.text = get_binding_name(SettingsManager.keybindings["sprint"])
	btn_crouch.text = get_binding_name(SettingsManager.keybindings["crouch"])
	btn_interact.text = get_binding_name(SettingsManager.keybindings["interact"])

# Iniciar la escucha del remapeo de una acción
func _start_rebinding(action: String, button: Button) -> void:
	active_rebind_action = action
	button.text = "[ Presiona una tecla o click ]"
	
	# Desactivar temporalmente los botones de remapeo para evitar conflicto
	set_buttons_enabled(false)

func _unhandled_input(event: InputEvent) -> void:
	if active_rebind_action != "":
		# Solo registrar cuando la tecla o click es presionado
		if event.is_pressed():
			if event is InputEventKey:
				var key: int = event.physical_keycode
				
				# No permitir remapear la tecla Escape ya que se usa para pausar/cancelar
				if key == KEY_ESCAPE:
					active_rebind_action = ""
					update_ui_values()
					set_buttons_enabled(true)
					get_viewport().set_input_as_handled()
					return
					
				# Actualizar la tecla en el manager
				SettingsManager.update_keybinding(active_rebind_action, key)
				active_rebind_action = ""
				
				# Habilitar e inicializar la UI de nuevo
				update_ui_values()
				set_buttons_enabled(true)
				get_viewport().set_input_as_handled()
			
			elif event is InputEventMouseButton:
				var button: int = event.button_index
				# Actualizar el click de mouse en el manager
				SettingsManager.update_keybinding(active_rebind_action, button)
				active_rebind_action = ""
				
				# Habilitar e inicializar la UI de nuevo
				update_ui_values()
				set_buttons_enabled(true)
				get_viewport().set_input_as_handled()
	else:
		if event.is_action_pressed("ui_cancel") and visible:
			_on_close_pressed()
			get_viewport().set_input_as_handled()

func set_buttons_enabled(enabled: bool) -> void:
	btn_forward.disabled = !enabled
	btn_backward.disabled = !enabled
	btn_left.disabled = !enabled
	btn_right.disabled = !enabled
	btn_jump.disabled = !enabled
	btn_shoot.disabled = !enabled
	btn_sprint.disabled = !enabled
	btn_crouch.disabled = !enabled
	btn_interact.disabled = !enabled
	btn_reset.disabled = !enabled
	btn_save.disabled = !enabled
	btn_close.disabled = !enabled
	btn_exit.disabled = !enabled

# Eventos de UI
func _on_sensitivity_changed(value: float) -> void:
	SettingsManager.mouse_sensitivity = value
	sensitivity_value_label.text = "%.1f" % value

func _on_save_pressed() -> void:
	SettingsManager.save_settings()
	close_menu()

func _on_reset_pressed() -> void:
	# Restablecer valores por defecto del SettingsManager
	SettingsManager.mouse_sensitivity = 3.0
	SettingsManager.keybindings = {
		"move_forward": KEY_W,
		"move_backward": KEY_S,
		"move_left": KEY_A,
		"move_right": KEY_D,
		"jump": KEY_SPACE,
		"shoot": MOUSE_BUTTON_LEFT,
		"sprint": KEY_SHIFT,
		"crouch": KEY_C,
		"interact": KEY_E
	}
	SettingsManager.save_settings()
	SettingsManager.apply_input_map()
	update_ui_values()

func _on_close_pressed() -> void:
	SettingsManager.load_settings()
	SettingsManager.apply_input_map()
	close_menu()

func _on_exit_pressed() -> void:
	get_tree().quit()

# Abrir y cerrar el menú controlando la pausa
func open_menu() -> void:
	show()
	update_ui_values()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true

func close_menu() -> void:
	hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().paused = false
