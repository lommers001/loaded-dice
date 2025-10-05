shader_type canvas_item;
render_mode blend_add;
uniform vec4 glow_color = vec4(1.0, 0.9, 0.5, 1.0);
uniform float intensity = 1.5;
uniform float spread = 1.5;
uniform float pulse_speed = 7.0;
void fragment() {
    vec2 centered_uv = UV - vec2(0.5);
    float dist = length(centered_uv) * spread;
    float alpha = max(0.0, 1.0 - dist);
    alpha *= (0.5 + 0.2 * sin(TIME * pulse_speed));
    alpha = clamp(alpha * intensity, 0.0, 1.0);
    COLOR = glow_color * alpha;
}