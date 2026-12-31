#pragma header
// Versi ringan untuk HP kelas bawah
uniform float iTime;

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec2 d = uv - 0.5;
    vec2 ab = 0.015 * d * d * d * 2.0;
    vec4 tengah = flixel_texture2D(bitmap, uv);
    vec3 color = vec3(
        flixel_texture2D(bitmap, uv - ab).r,
        tengah.g,
        flixel_texture2D(bitmap, uv + ab).b
    );
    color *= 0.9;
    color = color * color * (3.0 - 2.0 * color); // kurva kontras tanpa pow
    gl_FragColor = vec4(color * 0.9, tengah.a);
}
