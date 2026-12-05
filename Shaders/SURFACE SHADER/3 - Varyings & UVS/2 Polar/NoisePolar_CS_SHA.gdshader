shader_type spatial;
render_mode unshaded, cull_disabled;

group_uniforms properties;
	uniform sampler2D noise_tex : filter_linear_mipmap, repeat_enable;
	uniform vec3 line_color : source_color = vec3(0.05, 0.05, 0.05);
	uniform vec3 base_color : source_color = vec3(0.42, 0.42, 0.42);

	uniform float zoom : hint_range(0.05, 2.0, 0.01) = 0.35;
	uniform int repeat = 8;
	uniform float line_threshold : hint_range(0.0, 1.0, 0.01) = 0.55;
	uniform float softness : hint_range(0.001, 0.5, 0.001) = 0.04;

	// Center mask controls
	uniform float inner_radius : hint_range(0.0, 1.5, 0.01) = 0.35;
	uniform float center_feather : hint_range(0.0, 1.0, 0.01) = 0.35;
	uniform float tip_jitter : hint_range(0.0, 0.5, 0.01) = 0.08;
	uniform bool hard_circle_cutout = false;
	uniform float scroll_speed = 0.0;

void fragment() {
	vec2 uv_centered = UV - vec2(0.5);
	// Account for non-square aspect ratios if needed (or keep 1.0 for square meshes)
	float radius = length(uv_centered) * 2.0;
	float angle = atan(uv_centered.y, uv_centered.x) / TAU + 0.5;

	vec2 polar_uv = vec2(
		radius * zoom + TIME * scroll_speed,
		angle * float(repeat)
	);
	float n = texture(noise_tex, polar_uv).r;

	// Anti-aliased streak mask using fwidth to prevent jagged pixel steps
	float aa_line = max(softness, fwidth(n) * 1.5);
	float line_mask = smoothstep(line_threshold - aa_line, line_threshold + aa_line, n);

	// Warp the effective radius slightly so streak inner tips vary instead of forming a harsh ring
	float warped_radius = radius + (n - 0.5) * tip_jitter;

	float center_mask;
	if (hard_circle_cutout) {
		// Crisp circular cutout with anti-aliased edge
		float aa_circle = max(0.002, fwidth(radius) * 1.5);
		center_mask = smoothstep(inner_radius - aa_circle, inner_radius + aa_circle, warped_radius);
	} else {
		// Gradual radial fade-in from the center (matches the first reference image)
		center_mask = smoothstep(inner_radius, inner_radius + max(0.001, center_feather), warped_radius);
	}

	float final_mask = line_mask * center_mask;
	ALBEDO = mix(base_color, line_color, final_mask);
}
