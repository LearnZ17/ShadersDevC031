shader_type spatial;

uniform sampler2D albedoMap : source_color, filter_linear_mipmap;

void fragment() 
{
	vec4 albedo = texture(albedoMap, UV);
	ALBEDO = albedo.rgb;
	ALPHA = albedo.a;
}
