#pragma header
// Versi ringan untuk HP kelas bawah
uniform float dim;
uniform float size;

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec4 color = texture2D(bitmap, uv);
    vec2 px = size / openfl_TextureSize;

    for (int a = 0; a < 8; a++) {
        float d = float(a) * 0.7853981634;
        vec2 arah = vec2(cos(d), sin(d)) * px;
        color += texture2D(bitmap, uv + arah * 0.5) * 2.0;
        color += texture2D(bitmap, uv + arah) * 2.0;
    }

    float jumlah = 32.0 * dim - 7.0;
    color /= max(jumlah, 1.0);
    gl_FragColor = (flixel_texture2D(bitmap, uv) / dim) + color;
}
