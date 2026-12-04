shader_type spatial;

render_mode cull_disabled;

group_uniforms properties;
	uniform sampler2D albedoMap : filter_linear_mipmap;
	uniform sampler2D normalMap : hint_normal, filter_linear_mipmap;
	uniform float normalIntensity : hint_range(0.0, 5.0, 0.01) = 1.0;

void fragment() {
	// Called for every pixel the material is visible on.
	// SAMPLING
	vec4 _albedoMap = texture(albedoMap, UV);
	vec3 _normalMap = texture(normalMap, UV).rgb;
	
	// OUTPUT BUFFERS
	ALBEDO = _albedoMap.rgb;
	
	NORMAL_MAP = _normalMap;
	NORMAL_MAP_DEPTH = normalIntensity;
}
