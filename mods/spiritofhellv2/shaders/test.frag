#pragma header
// Versi ringan untuk HP kelas bawah
uniform float iTime;

float SCurve(float value, float amount, float correction) {
    float curve;
    if (value < 0.5) curve = pow(value, amount) * pow(2.0, amount) * 0.5;
    else curve = 1.0 - pow(max(1.0 - value, 0.0), amount) * pow(2.0, amount) * 0.5;
    return pow(curve, correction);
}

vec3 contrastS(vec3 c) {
    return vec3(SCurve(c.r, 3.0, 1.0), SCurve(c.g, 4.0, 0.7), SCurve(c.b, 2.6, 0.6));
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    if (uv.y < 0.1 || uv.y > 0.9) {
        gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    vec2 d = uv - 0.5;
    vec2 ab = 0.02 * d * d * d * 2.0;
    vec4 tengah = flixel_texture2D(bitmap, uv);
    vec3 color = vec3(
        flixel_texture2D(bitmap, uv - ab).r,
        tengah.g,
        flixel_texture2D(bitmap, uv + ab).b
    );
    gl_FragColor = vec4(contrastS(color * 0.9) * 0.9, 1.0);
}
