extends Node3D

@onready var particles: CPUParticles3D = $Particles
@onready var audio_player: AudioStreamPlayer3D = $AudioPlayer

func _ready() -> void:
	# Generar el sonido proceduralmente de impacto
	audio_player.stream = AudioSynth.generate_impact_sound()
	audio_player.play()
	
	# Lanzar partículas
	particles.emitting = true
	
	# Desvanecer la marca de bala gradualmente y luego eliminar el nodo completo
	var tween: Tween = create_tween()
	# Esperar 4.0 segundos antes de comenzar a desvanecer la marca de bala
	tween.tween_interval(4.0)
	# Desvanecer en 1.0 segundo
	tween.tween_property($BulletHole, "transparency", 1.0, 1.0)
	tween.tween_callback(queue_free)
