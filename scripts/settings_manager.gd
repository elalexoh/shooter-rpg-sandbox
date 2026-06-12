extends Node

const SAVE_PATH: String = "user://settings.cfg"

# Valores por defecto
var mouse_sensitivity: float = 3.0
var keybindings: Dictionary = {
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

func _ready() -> void:
	# Cargar configuraciones al iniciar
	load_settings()

# Guardar la configuración actual en un archivo .cfg
func save_settings() -> void:
	var config: ConfigFile = ConfigFile.new()
	
	# Guardar sensibilidad
	config.set_value("Controls", "mouse_sensitivity", mouse_sensitivity)
	
	# Guardar mapeo de teclas
	for action in keybindings:
		config.set_value("Keybindings", action, keybindings[action])
		
	var err: Error = config.save(SAVE_PATH)
	if err != OK:
		push_error("Error al guardar la configuración: " + error_string(err))

# Cargar configuración desde el archivo, o crear uno por defecto si no existe
func load_settings() -> void:
	var config: ConfigFile = ConfigFile.new()
	var err: Error = config.load(SAVE_PATH)
	
	# Si no existe, guardar los valores por defecto iniciales
	if err == ERR_FILE_NOT_FOUND:
		save_settings()
		apply_input_map()
		return
	elif err != OK:
		push_error("Error al cargar la configuración: " + error_string(err))
		apply_input_map()
		return
		
	# Cargar sensibilidad
	mouse_sensitivity = config.get_value("Controls", "mouse_sensitivity", mouse_sensitivity)
	if mouse_sensitivity < 1.0 or mouse_sensitivity > 10.0:
		mouse_sensitivity = 3.0
	
	# Cargar mapeo de teclas
	for action in keybindings.keys():
		if config.has_section_key("Keybindings", action):
			keybindings[action] = config.get_value("Keybindings", action)
			
	apply_input_map()

# Actualizar en memoria, guardar en disco y aplicar al InputMap
func update_keybinding(action: String, new_key: int) -> void:
	if keybindings.has(action):
		keybindings[action] = new_key
		save_settings()
		apply_input_map()

# Reconfigurar el InputMap del motor con las teclas de SettingsManager
func apply_input_map() -> void:
	for action in keybindings:
		# Si la acción ya existe en el InputMap, borrar sus teclas anteriores
		if InputMap.has_action(action):
			InputMap.action_erase_events(action)
		else:
			InputMap.add_action(action)
			
		var value: int = keybindings[action]
		if value >= 1 and value < 32:
			var event: InputEventMouseButton = InputEventMouseButton.new()
			event.button_index = value as MouseButton
			InputMap.action_add_event(action, event)
		else:
			var event: InputEventKey = InputEventKey.new()
			event.physical_keycode = value as Key
			InputMap.action_add_event(action, event)
