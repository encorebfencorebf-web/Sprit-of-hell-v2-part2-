#pragma header

uniform float iTime;

void main() {
    vec4 t = flixel_texture2D(bitmap, openfl_TextureCoordv);
    vec3 c = clamp(t.rgb * 0.9, 0.0, 1.0);

    // kurva kontras tanpa if dan tanpa pow
    vec3 m = min(c, 1.0 - c);
    vec3 s = m * sqrt(m);
    s.g = mix(s.g, m.g * m.g, 0.2);
    s *= vec3(1.4142, 1.5157, 1.4142);

    gl_FragColor = vec4(mix(s, 1.0 - s, step(0.5, c)) * 0.9, t.a);
}
