shader_type spatial;

render_mode shadows_disabled, unshaded, cull_disabled;

group_uniforms Properties;
		uniform float multiplier = 0.5;
		uniform float factor = 4.0;
		uniform float addition = 0.5;
		// Base Color
		uniform vec4 baseColor : source_color = vec4 (1.0);
		uniform float emission_intensity : hint_range(0.0, 10.0, 0.1) = 0.5;

void fragment() {
	// Called for every pixel the material is visible on.
	float scalarOp = multiplier * abs(sin(TIME * factor)) - addition;
	vec2 gradient = abs (UV - vec2(scalarOp));
	
	
	vec3 output = vec3(gradient.x, 1.0, 1.0);
	
	//ALBEDO
	ALBEDO = output * baseColor.rgb;
	
	//ALPHA
	ALPHA =  output.x ;
	
	//EMISSION
	EMISSION = output * baseColor.rgb * emission_intensity ;
}
