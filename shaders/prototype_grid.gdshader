shader_type spatial;

uniform vec3 albedo : source_color = vec3(0.5, 0.5, 0.5);
uniform vec3 grid_color : source_color = vec3(0.8, 0.8, 0.8);
uniform float grid_scale : hint_range(0.1, 10.0) = 1.0;
uniform float line_width : hint_range(0.01, 0.5) = 0.02;

varying vec3 world_position;
varying vec3 world_normal;

void vertex() {
	// Obtener la posición y normales del mundo
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	
	// Convertir la normal a espacio de mundo
	world_normal = abs((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
	world_normal = normalize(world_normal);
}

void fragment() {
	// Calcular cuadrículas en los 3 planos (Triplanar)
	vec2 uv_x = world_position.zy * grid_scale;
	vec2 uv_y = world_position.xz * grid_scale;
	vec2 uv_z = world_position.xy * grid_scale;
	
	// Calcular líneas de la cuadrícula
	float grid_x = min(fract(uv_x.x), fract(uv_x.y));
	float grid_y = min(fract(uv_y.x), fract(uv_y.y));
	float grid_z = min(fract(uv_z.x), fract(uv_z.y));
	
	// Crear máscara de líneas (usando max para floats)
	float mask_x = max(step(grid_x, line_width), step(1.0 - line_width, grid_x));
	float mask_y = max(step(grid_y, line_width), step(1.0 - line_width, grid_y));
	float mask_z = max(step(grid_z, line_width), step(1.0 - line_width, grid_z));
	
	// Mezclar según la orientación de la normal del mundo (Triplanar mapping)
	float grid_line = mask_x * world_normal.x + mask_y * world_normal.y + mask_z * world_normal.z;
	grid_line = clamp(grid_line, 0.0, 1.0);
	
	// Color base con el color de la cuadrícula superpuesto
	ALBEDO = mix(albedo, grid_color, grid_line);
	
	// Opacidad rugosa simple para prototipado
	ROUGHNESS = 0.8;
}
