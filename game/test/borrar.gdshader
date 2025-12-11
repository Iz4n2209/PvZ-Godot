shader_type canvas_item;

uniform vec3 base_color : source_color = vec3(1.0, 1.0, 1.0);
uniform vec3 flash_color : source_color = vec3(1.0, 0.0, 0.0);

uniform float speed = 8.0; // Velocidad del efecto

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    float t = (sin(TIME * speed) + 1.0) * 0.5;

    vec3 final_color = mix(base_color, flash_color, t);
    COLOR = vec4(tex_color.rgb * final_color, tex_color.a);
}
