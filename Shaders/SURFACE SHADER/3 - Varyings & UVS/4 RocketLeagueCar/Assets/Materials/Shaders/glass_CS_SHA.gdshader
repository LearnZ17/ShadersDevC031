shader_type spatial;
render_mode cull_disabled, blend_mix, depth_draw_opaque;

group_uniforms Properties;
uniform vec4 base_color : source_color = vec4(0.85, 0.95, 1.0, 0.25);
uniform float roughness : hint_range(0.0, 1.0, 0.01) = 0.05;
uniform float specular_strength : hint_range(0.0, 1.0, 0.01) = 0.85;
uniform float metallic : hint_range(0.0, 1.0, 0.01) = 0.0;

group_uniforms Reflection_And_Refraction;
uniform float fresnel_power : hint_range(0.5, 10.0, 0.1) = 4.0;
uniform float reflection_strength : hint_range(0.0, 2.0, 0.01) = 0.65;
uniform vec3 reflection_tint : source_color = vec3(1.0);
uniform float refraction_amount : hint_range(0.0, 0.2, 0.001) = 0.02;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap, repeat_disable;

void fragment() {
	// Keep normals facing the camera on double-sided faces
	vec3 n = NORMAL;
	if (!FRONT_FACING) {
		n = -n;
	}

	// Fresnel increases reflection at grazing angles (characteristic of glass)
	float ndotv = clamp(dot(normalize(n), normalize(VIEW)), 0.0, 1.0);
	float fresnel = pow(1.0 - ndotv, fresnel_power);

	// Optional refraction using distorted screen UV
	vec2 refracted_uv = clamp(SCREEN_UV + n.xy * refraction_amount, vec2(0.001), vec2(0.999));
	vec3 refracted_col = texture(screen_tex, refracted_uv).rgb;

	// Base PBR properties for environment, sky, and ReflectionProbe reflections
	ALBEDO = mix(refracted_col * base_color.rgb, base_color.rgb, base_color.a);
	ROUGHNESS = roughness;
	SPECULAR = specular_strength;
	METALLIC = metallic;

	// Boost glass-like sheen toward edges via Fresnel
	EMISSION += reflection_tint * fresnel * reflection_strength;
	ALPHA = clamp(base_color.a + fresnel * reflection_strength, 0.0, 1.0);
}
