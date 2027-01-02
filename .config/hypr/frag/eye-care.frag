#version 300 es
// Soft colors, warm paper, lower contrast
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

const float SATURATION = 0.75;  // 0 = grayscale, 1 = original colors
const vec3  PAPER      = vec3(0.93, 0.87, 0.76); // color of white
const vec3  INK        = vec3(0.05, 0.045, 0.04); // color of black
const float GRAIN      = 0.020; // paper texture strength
const float LEVELS     = 0.0; // tones per channel, 0 = no dithering

float hash(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

float bayer2(vec2 a) {
    a = floor(a);
    return fract(a.x / 2.0 + a.y * a.y * 0.75);
}

float bayer4(vec2 a) {
    return bayer2(0.5 * a) * 0.25 + bayer2(a);
}

void main() {
    vec4 c = texture(tex, v_texcoord);
    float luma = dot(c.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 col = mix(vec3(luma), c.rgb, SATURATION);

    if (LEVELS > 1.0)
        col = floor(col * (LEVELS - 1.0) + bayer4(gl_FragCoord.xy)) / (LEVELS - 1.0);

    // compress contrast between ink and paper
    col = mix(INK, PAPER, col);
    // static grain, so no damage_tracking changes are needed
    col += (hash(floor(gl_FragCoord.xy)) - 0.5) * GRAIN;

    fragColor = vec4(clamp(col, 0.0, 1.0), c.a);
}
