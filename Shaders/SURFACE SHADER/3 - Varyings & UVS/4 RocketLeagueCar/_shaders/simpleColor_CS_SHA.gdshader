shader_type spatial;

render_mode cull_disabled;

group_uniforms Properties;
		// Base Color
		uniform vec4 baseColor : source_color = vec4 (1.0);

void fragment() {
	// Called for every pixel the material is visible on.
	ALBEDO = baseColor.rgb;
}
