#pragma header
// Versi ringan untuk HP kelas bawah
uniform float brightness;
uniform float directions;
uniform int quality;
uniform float size;

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec4 color = flixel_texture2D(bitmap, uv);

    if (brightness == 1.0 && size == 0.0) {
        gl_FragColor = color;
        return;
    }

    vec2 px = size / openfl_TextureSize;
    vec4 bloom = vec4(0.0);
    for (int a = 0; a < 8; a++) {
        float d = float(a) * 0.7853981634;
        bloom += flixel_texture2D(bitmap, uv + vec2(sin(d), cos(d)) * px * 0.75);
    }
    bloom /= 8.0;

    float kuat = brightness;
    if (brightness < 1.5) kuat = mix(1.5, 0.0, abs(1.0 - ((brightness - 1.0) * 2.0)));

    gl_FragColor = color + bloom * kuat * 0.1;
}
