shader_type spatial;

uniform sampler2D albedoMap : source_color, filter_linear_mipmap;
uniform float tile : hint_range(0.01, 5.0, 0.1) = 1.0;
uniform float speed : hint_range(0.01, 1.0, 0.1) = 1.0;

varying vec2 uv_3;
varying vec2 uv_4;
varying vec2 uv_5;
varying vec2 uv_6;
varying vec2 uv_7;
varying vec2 uv_8;

void vertex() {
	uv_3 = CUSTOM0.xy;
	uv_4 = CUSTOM0.zw;
	uv_5 = CUSTOM1.xy;
	uv_6 = CUSTOM1.zw;
	uv_7 = CUSTOM2.xy;
	uv_8 = CUSTOM2.zw;
}

void fragment() {
	ALBEDO = texture(albedoMap, UV * tile + vec2(TIME * speed, 0.0)).rgb;
}            
