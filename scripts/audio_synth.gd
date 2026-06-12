extends Object
class_name AudioSynth

## Genera proceduralmente un sonido de disparo de baja fidelidad (estilo retro PSX)
static func generate_shoot_sound() -> AudioStreamWAV:
	var sample_rate: int = 11025
	var duration: float = 0.18
	var num_samples: int = int(sample_rate * duration)
	var data: PackedByteArray = PackedByteArray()
	data.resize(num_samples)
	
	for i in range(num_samples):
		var t: float = float(i) / float(sample_rate)
		# Caída exponencial rápida del volumen
		var envelope: float = exp(-t * 22.0)
		
		# Ruido blanco básico (entre -1.0 y 1.0)
		var noise: float = randf_range(-1.0, 1.0)
		
		# Mezclar ruido con una frecuencia baja descendente (simulación de explosión)
		var freq: float = 120.0 * exp(-t * 12.0)
		var tone: float = sin(2.0 * PI * freq * t)
		var sample_val: float = (noise * 0.7 + tone * 0.3) * envelope
		
		# Convertir float a 8-bit con signo (dos's complement en bytes)
		var sample_8bit: int = int(clamp(sample_val * 127.0, -128.0, 127.0))
		data[i] = sample_8bit
		
	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.data = data
	stream.format = AudioStreamWAV.FORMAT_8_BITS
	stream.mix_rate = sample_rate
	stream.stereo = false
	return stream

## Genera proceduralmente un sonido de impacto retro seco (clic/impacto lo-fi)
static func generate_impact_sound() -> AudioStreamWAV:
	var sample_rate: int = 11025
	var duration: float = 0.08
	var num_samples: int = int(sample_rate * duration)
	var data: PackedByteArray = PackedByteArray()
	data.resize(num_samples)
	
	for i in range(num_samples):
		var t: float = float(i) / float(sample_rate)
		# Caída exponencial ultra rápida
		var envelope: float = exp(-t * 60.0)
		
		# Ruido blanco
		var noise: float = randf_range(-1.0, 1.0)
		
		# Tono metálico rápido
		var tone: float = sin(2.0 * PI * 800.0 * t)
		var sample_val: float = (noise * 0.8 + tone * 0.2) * envelope
		
		# Convertir a 8-bit con signo
		var sample_8bit: int = int(clamp(sample_val * 127.0, -128.0, 127.0))
		data[i] = sample_8bit
		
	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.data = data
	stream.format = AudioStreamWAV.FORMAT_8_BITS
	stream.mix_rate = sample_rate
	stream.stereo = false
	return stream

## Genera un sonido de recarga metálica retro
static func generate_reload_sound() -> AudioStreamWAV:
	var sample_rate: int = 11025
	var duration: float = 0.4
	var num_samples: int = int(sample_rate * duration)
	var data: PackedByteArray = PackedByteArray()
	data.resize(num_samples)
	
	for i in range(num_samples):
		var t: float = float(i) / float(sample_rate)
		var envelope: float = 0.0
		# Dos clics rápidos para simular sacar e insertar cargador
		if t > 0.05 and t < 0.15:
			envelope = exp(-(t - 0.05) * 80.0)
		elif t > 0.22 and t < 0.32:
			envelope = exp(-(t - 0.22) * 80.0)
			
		var noise: float = randf_range(-1.0, 1.0)
		var tone: float = sin(2.0 * PI * 600.0 * t)
		var sample_val: float = (noise * 0.7 + tone * 0.3) * envelope
		
		var sample_8bit: int = int(clamp(sample_val * 127.0, -128.0, 127.0))
		data[i] = sample_8bit
		
	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.data = data
	stream.format = AudioStreamWAV.FORMAT_8_BITS
	stream.mix_rate = sample_rate
	stream.stereo = false
	return stream

## Genera un sonido de salto/rebote en pared retro (un silbido/impulso lo-fi ascendente)
static func generate_bounce_sound() -> AudioStreamWAV:
	var sample_rate: int = 11025
	var duration: float = 0.22
	var num_samples: int = int(sample_rate * duration)
	var data: PackedByteArray = PackedByteArray()
	data.resize(num_samples)
	
	for i in range(num_samples):
		var t: float = float(i) / float(sample_rate)
		# Caída exponencial un poco más lenta para dar más cuerpo/peso
		var envelope: float = exp(-t * 10.0)
		
		# Frecuencia más grave (de 80 Hz a 350 Hz)
		var freq: float = 80.0 + (270.0 * (t / duration))
		var tone: float = sin(2.0 * PI * freq * t)
		var sample_val: float = tone * envelope * 0.8
		
		var sample_8bit: int = int(clamp(sample_val * 127.0, -128.0, 127.0))
		data[i] = sample_8bit
		
	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.data = data
	stream.format = AudioStreamWAV.FORMAT_8_BITS
	stream.mix_rate = sample_rate
	stream.stereo = false
	return stream
