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

// Curve function from the second script
vec2 curve(vec2 uv) {
    uv = (uv - 0.5) * 2.0; // Retrecir ecran
    uv *= 1.1;
    
    float uvx2 = uv.x * uv.x;
    float uvy2 = uv.y * uv.y;

    uv.x *= 1.0 + uvy2 / 25.0;
    uv.y *= 1.0 + uvx2 / 16.0;

    uv = (uv / 2.0) + 0.5;
    uv = uv * 0.95 + 0.02;

    return uv;
}

float hash11(float a)
{
    return fract(53.156 * sin(a * 45.45)) - 0.5;
}

float dispnoise(float a)
{
    float a1 = hash11(floor(a)), a2 = hash11(ceil(a));
    return 0.03 * mix(a1, a2, pow(fract(a), 8.));
}

void main() {
    vec2 asli = openfl_TextureCoordv;
    vec2 iResolution = openfl_TextureSize;
    vec2 uv = curve(asli);

    // bagian samping hitam, dicek dulu supaya tidak menghitung percuma
    float disp = dispnoise(0.7 * uv.y + mod(iTime, 200.0) * 0.2);
    if (abs(2.05 * uv.x * iResolution.x - (1.0 - disp) * iResolution.x) > 1.47 * iResolution.y) {
        gl_FragColor = vec4(0.0);
        return;
    }

    vec3 rgb = sinyal(uv) * yiq2rgb_mat;
    gl_FragColor = vec4(pow(max(rgb, 0.0), vec3(1.25)), texture2D(bitmap, uv).a);
}
