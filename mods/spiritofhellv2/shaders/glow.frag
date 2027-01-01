#pragma header
uniform float dim;
uniform float size;
vec4 s(float x, float y) {
    return flixel_texture2D(bitmap, openfl_TextureCoordv + vec2(x, y) * size / openfl_TextureSize);
}
void main() {
    vec4 t = s(0.0, 0.0);
    vec4 sum = s(0.75, 0.0) + s(-0.75, 0.0) + s(0.0, 0.75) + s(0.0, -0.75)
             + s(0.3, 0.3) + s(-0.3, 0.3) + s(0.3, -0.3) + s(-0.3, -0.3);
    gl_FragColor = t / dim + (t + sum * 4.0) / max(32.0 * dim - 7.0, 1.0);
}
