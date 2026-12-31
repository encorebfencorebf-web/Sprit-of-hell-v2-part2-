#pragma header
// Versi ringan untuk HP kelas bawah

float SCurve(float value, float amount, float correction) {
    float curve;
    if (value < 0.5) curve = pow(value, amount) * pow(2.0, amount) * 0.5;
    else curve = 1.0 - pow(max(1.0 - value, 0.0), amount) * pow(2.0, amount) * 0.5;
    return pow(curve, correction);
}

vec3 contrastS(vec3 c) {
    return vec3(SCurve(c.r, 3.0, 1.0), SCurve(c.g, 4.0, 0.7), SCurve(c.b, 2.6, 0.6));
}

vec3 ACESFilm(vec3 x) {
    return (x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14);
}

float terang(float x) {
    return floor(0.1 + x * x * x * x);
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    if (uv.y < 0.1 || uv.y > 0.9) {
        gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    vec2 d = uv - 0.5;
    vec2 ab = 0.03 * d * d * d * 2.0;
    vec4 tengah = flixel_texture2D(bitmap, uv);
    vec3 color = vec3(
        flixel_texture2D(bitmap, uv - ab).r,
        tengah.g,
        flixel_texture2D(bitmap, uv + ab).b
    );
    color = ACESFilm(color * 0.9);

    // glow (hasil sama dengan versi lama, tanpa 100 perhitungan berulang)
    vec3 p = pow(color, vec3(2.2));
    float v = (p.r + p.g + p.b) / 3.0;
    color = clamp(0.1 + (p * smoothstep(0.5, 0.7, v) + p) * 0.9, 0.0, 1.0);

    color = contrastS(color) * 0.9;

    // flare: sampelnya setengah, kekuatannya dikali dua
    float hdr = floor(0.1 + tengah.r);
    for (int n = 1; n <= 4; n++) {
        float i = float(n) * 2.0;
        float o = i / 200.0;
        float m = max(flixel_texture2D(bitmap, uv + vec2(o, 0.0)).r, flixel_texture2D(bitmap, uv - vec2(o, 0.0)).r);
        hdr += terang(m) * (1.0 - i / 8.0) * 2.0;
    }
    color += hdr * vec3(0.5, 0.4, 1.0) * 0.1;

    gl_FragColor = vec4(color, 1.0);
}
