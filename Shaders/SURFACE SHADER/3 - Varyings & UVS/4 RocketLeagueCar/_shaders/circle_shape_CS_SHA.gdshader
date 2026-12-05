shader_type spatial;

render_mode cull_disabled;

group_uniforms Properties;
	uniform float radius = 0.5;
	// Base Color
	uniform vec4 baseColor : source_color = vec4 (1.0);
	uniform float emission_intensity : hint_range(0.0, 10.0, 0.1) = 0.0
	;

void fragment() 
{
	// Called for every pixel the material is visible on.
	vec2 subtractOp = UV - vec2(0.5);
	float radiusScale = radius + abs(sin(TIME * 3.0));
	vec2 output = vec2(cos(length(subtractOp * radiusScale)));
	
	ALBEDO = mix(vec3(output, 1.0), baseColor.rgb,0.5);
	ALPHA = (output.x) ;
	
	EMISSION = ALBEDO.rgb * emission_intensity;
}
