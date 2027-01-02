#version 300 es
// Uniform dimming to 35%
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

const float BRIGHTNESS = 0.37; // 0..1

void main() {
    vec4 c = texture(tex, v_texcoord);
    vec3 col = c.rgb * BRIGHTNESS;
    fragColor = vec4(col, c.a);
}
