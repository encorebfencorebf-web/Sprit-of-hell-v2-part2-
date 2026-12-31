#pragma header
// Versi ringan untuk HP kelas bawah
uniform float dim;
uniform float Size;

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec4 color = texture2D(bitmap, uv);
    vec2 px = Size / openfl_TextureSize;

    for (int a = 0; a < 8; a++) {
        float d = float(a) * 0.7853981634;
        vec2 arah = vec2(cos(d), sin(d)) * px;
        color += texture2D(bitmap, uv + arah * 0.5) * 8.0;
        color += texture2D(bitmap, uv + arah) * 8.0;
    }

    color /= (dim * 8.0) * 16.0 - 15.0;
    gl_FragColor = (texture2D(bitmap, uv) / dim) + color;
}
