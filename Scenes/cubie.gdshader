shader_type spatial;
render_mode cull_front, unshaded;

uniform vec4 outline_color : source_color = vec4(0.0, 1.0, 1.0, 1.0);
uniform float outline_thickness : hint_range(1.0, 1.5, 0.005) = 1.05;
uniform float emission_energy : hint_range(0.0, 16.0, 0.1) = 3.0;

void vertex() {
	VERTEX *= outline_thickness;
}

void fragment() {
	ALBEDO = outline_color.rgb;
	EMISSION = outline_color.rgb * emission_energy;
}