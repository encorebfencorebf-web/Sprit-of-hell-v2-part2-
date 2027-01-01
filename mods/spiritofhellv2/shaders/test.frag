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

void main() {
    gl_FragColor = vec4(grade(aberration(0.04)) * margin(), 1.0);
}
