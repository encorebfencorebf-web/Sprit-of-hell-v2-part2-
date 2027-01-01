#pragma header
uniform float iTime;
void main() {
    vec2 p = openfl_TextureCoordv - 0.5;
    gl_FragColor = flixel_texture2D(bitmap, p * length(p) * 1.5 + 0.5);
}
