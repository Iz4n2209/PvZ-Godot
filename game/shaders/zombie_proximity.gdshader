shader_type spatial;

uniform vec4 flash_color : source_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform float speed = 8.0;

void fragment() {
    float t = (sin(TIME * speed) + 1.0) * 0.5;

    ALBEDO = flash_color.rgb * t;
    ALPHA = t * 0.4;
    EMISSION = flash_color.rgb * t;
}
