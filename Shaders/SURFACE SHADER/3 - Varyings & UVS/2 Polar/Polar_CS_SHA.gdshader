shader_type spatial;
render_mode unshaded;

uniform sampler2D albedoMap : source_color, filter_linear_mipmap;
uniform float zoom : hint_range(0.3, 0.9, 0.01) = 0.75;
uniform int repeat = 3;

void fragment() {
	vec2 uvPos = UV - vec2(0.5);
	float radius = length(uvPos) * 2.0;
	float angle = atan(uvPos.y, uvPos.x) * (1.0/ TAU);
	vec2 uvPolar = vec2(radius * zoom, angle * float(repeat) );
	
	ALBEDO = texture (albedoMap, uvPolar).rgb;
}
