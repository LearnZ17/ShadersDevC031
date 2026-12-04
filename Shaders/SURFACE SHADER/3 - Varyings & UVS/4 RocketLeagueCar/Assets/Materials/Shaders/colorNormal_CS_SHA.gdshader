shader_type spatial;

group_uniforms Properties;
		// Base Color
		uniform vec4 baseColor : source_color = vec4 (1.0);
		uniform sampler2D normalMap : hint_normal, filter_linear_mipmap;
		uniform float normalIntensity : hint_range(0.0, 5.0, 0.01) = 1.0;

void fragment() {
	// Called for every pixel the material is visible on.
	//SAMPLING
	vec3 _normalMap = texture(normalMap, UV).rgb;
	
	// OUTPUT BUFFERS
	ALBEDO = baseColor.rgb;
	NORMAL_MAP = _normalMap;
	NORMAL_MAP_DEPTH = normalIntensity;
}