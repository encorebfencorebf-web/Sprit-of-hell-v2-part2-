#pragma header
// Versi ringan untuk HP kelas bawah
uniform float iTime;

void main() {
    vec4 tex = flixel_texture2D(bitmap, openfl_TextureCoordv);
    vec3 color = tex.rgb * 0.9;
    color = color * color * (3.0 - 2.0 * color);
    gl_FragColor = vec4(color * 0.9, tex.a);
}
