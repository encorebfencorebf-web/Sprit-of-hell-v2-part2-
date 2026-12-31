#pragma header
// Versi ringan untuk HP kelas bawah
uniform int uFrame;
uniform float uInterlace;
uniform float iTime;

const mat3 yiq2rgb_mat = mat3(
    1.0, 0.956, 0.6210,
    1.0, -0.2720, -0.6474,
    1.0, -1.1060, 1.7046);

const mat3 yiq_mat = mat3(
    0.2989, 0.5870, 0.1140,
    0.5959, -0.2744, -0.3216,
    0.2115, -0.5229, 0.3114);

vec3 ambil(vec2 uv, float geser) {
    return texture2D(bitmap, uv - vec2(geser / openfl_TextureSize.x, 0.0)).rgb * yiq_mat;
}

// pengganti filter 32 tap: cukup 5 sampel
vec3 sinyal(vec2 uv) {
    vec3 a = ambil(uv, 0.5);
    vec3 b = ambil(uv, 2.5);
    vec3 c = ambil(uv, 4.5);
    vec3 d = ambil(uv, 9.0);
    vec3 e = ambil(uv, 16.0);
    float y = a.x * 0.36 + b.x * 0.48 + c.x * 0.16;
    vec2 iq = a.yz * 0.18 + b.yz * 0.22 + c.yz * 0.22 + d.yz * 0.24 + e.yz * 0.14;
    return vec3(y, iq);
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec3 rgb = sinyal(uv) * yiq2rgb_mat;
    gl_FragColor = vec4(pow(max(rgb, 0.0), vec3(1.25)), flixel_texture2D(bitmap, uv).a);
}
