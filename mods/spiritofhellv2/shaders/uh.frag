#pragma header
uniform float iTime;

float sCurve(float v, float a) {
    float k = pow(2.0, a) * 0.5;
    if (v < 0.5) return pow(v, a) * k;
    return 1.0 - pow(1.0 - v, a) * k;
}
// warna dengan chromatic aberration, 3 sampel
vec3 aberration(float amount) {
    vec2 uv = openfl_TextureCoordv;
    vec2 d = uv - 0.5;
    vec2 ab = amount * d * d * d;
    return vec3(
        flixel_texture2D(bitmap, uv - ab).r,
        flixel_texture2D(bitmap, uv).g,
        flixel_texture2D(bitmap, uv + ab).b) * 0.9;
}
vec3 grade(vec3 c) {
    c = clamp(c, 0.0, 1.0);
    return vec3(sCurve(c.r, 3.0), pow(sCurve(c.g, 4.0), 0.7), pow(sCurve(c.b, 2.6), 0.6)) * 0.9;
}
float margin() {
    return step(0.1, openfl_TextureCoordv.y) * step(openfl_TextureCoordv.y, 0.9);
}

float r(float x, float y) {
    return flixel_texture2D(bitmap, openfl_TextureCoordv + vec2(x, y) / 200.0).r;
}
void main() {
    if (margin() == 0.0) { gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0); return; }

    vec3 c = aberration(0.06);
    c = (c * (2.51 * c + 0.03)) / (c * (2.43 * c + 0.59) + 0.14); // ACES

    // glow: hasil sama dengan aslinya, tanpa 100 hitungan berulang
    vec3 p = pow(c, vec3(2.2));
    vec3 g = p + p * smoothstep(0.5, 0.7, (p.r + p.g + p.b) / 3.0);
    c = grade(0.1 + g * 0.9);

    // flare: 7 sampel (asli 29)
    float f = floor(0.1 + r(0.0, 0.0)) * 2.0;
    f += floor(0.1 + pow(max(r(2.0, 0.0), r(-2.0, 0.0)), 4.0)) * 1.5;
    f += floor(0.1 + pow(max(r(5.5, 0.0), r(-5.5, 0.0)), 4.0)) * 1.2;
    f += floor(0.1 + pow(max(r(0.0, 2.0), r(0.0, -2.0)), 40.0)) * 0.4;
    gl_FragColor = vec4(c + f * vec3(0.05, 0.04, 0.1), 1.0);
}
