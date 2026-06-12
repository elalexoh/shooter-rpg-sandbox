extends Control
class_name DialogUI

signal dialog_started
signal dialog_ended

# Controles de Diálogo RPG
@export var dialog_panel: PanelContainer
@export var dialog_text: RichTextLabel
@export var npc_name_label: Label
@export var portrait_rect: ColorRect # Usaremos un color de fondo para simular un portrait lo-fi
@export var arrow_label: Label

# Controles de Tutorial
@export var tutorial_panel: PanelContainer
@export var tutorial_title_label: Label
@export var tutorial_text_label: Label

var _dialog_lines: Array[String] = []
var _current_line_idx: int = 0
var _is_typing: bool = false
var _typing_tween: Tween
var _active_mode: String = "" # "dialog" o "tutorial"

func _ready() -> void:
	# Ocultar paneles al inicio
	if dialog_panel:
		dialog_panel.hide()
	if tutorial_panel:
		tutorial_panel.hide()
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
		
	# Permitir salir/cancelar el diálogo o tutorial con Escape (ui_cancel)
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		if _active_mode == "dialog":
			_end_dialog()
		elif _active_mode == "tutorial":
			close_tutorial()
		return
		
	# Confirmación de avance usando la tecla de interactuar o enter
	if event.is_action_pressed("interact") or event.is_action_pressed("ui_accept"):
		get_viewport().set_input_as_handled()
		if _active_mode == "dialog":
			if _is_typing:
				# Si está escribiendo, completar la línea inmediatamente
				_skip_typing()
			else:
				# Si ya terminó de escribir, avanzar a la siguiente línea
				_advance_dialog()
		elif _active_mode == "tutorial":
			close_tutorial()

## Inicia una conversación RPG
func start_dialog(npc_name: String, lines: Array[String], portrait_color: Color) -> void:
	_active_mode = "dialog"
	_dialog_lines = lines
	_current_line_idx = 0
	
	if npc_name_label:
		npc_name_label.text = npc_name
	if portrait_rect:
		portrait_rect.color = portrait_color
		
	show()
	if dialog_panel:
		dialog_panel.show()
	if tutorial_panel:
		tutorial_panel.hide()
		
	dialog_started.emit()
	_show_line(_current_line_idx)

## Inicia una pantalla de tutorial
func start_tutorial(title: String, text: String) -> void:
	_active_mode = "tutorial"
	
	if tutorial_title_label:
		tutorial_title_label.text = title
	if tutorial_text_label:
		tutorial_text_label.text = text
		
	show()
	if dialog_panel:
		dialog_panel.hide()
	if tutorial_panel:
		tutorial_panel.show()
		
	dialog_started.emit()

func close_tutorial() -> void:
	if tutorial_panel:
		tutorial_panel.hide()
	hide()
	dialog_ended.emit()

func _show_line(idx: int) -> void:
	if idx >= _dialog_lines.size():
		_end_dialog()
		return
		
	var line_text: String = _dialog_lines[idx]
	if arrow_label:
		if idx == _dialog_lines.size() - 1:
			arrow_label.text = "[E: Cerrar]"
		else:
			arrow_label.text = "[Esc: Salir] [E: Siguiente]"
			
	if dialog_text:
		dialog_text.text = line_text
		dialog_text.visible_characters = 0
		
		# Animación typewriter usando un Tween
		_is_typing = true
		if _typing_tween:
			_typing_tween.kill()
		_typing_tween = create_tween()
		
		# Calcular duración basada en la cantidad de caracteres
		var duration: float = float(line_text.length()) * 0.03
		_typing_tween.tween_property(dialog_text, "visible_characters", line_text.length(), duration)
		_typing_tween.finished.connect(func(): _is_typing = false)

func _skip_typing() -> void:
	if _typing_tween:
		_typing_tween.kill()
	if dialog_text:
		dialog_text.visible_characters = dialog_text.text.length()
	_is_typing = false

func _advance_dialog() -> void:
	_current_line_idx += 1
	_show_line(_current_line_idx)

func _end_dialog() -> void:
	if dialog_panel:
		dialog_panel.hide()
	hide()
	dialog_ended.emit()
