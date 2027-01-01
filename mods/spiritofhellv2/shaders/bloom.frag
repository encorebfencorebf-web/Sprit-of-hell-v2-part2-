#pragma header
uniform float brightness;
uniform float directions;
uniform int quality;
uniform float size;
vec4 s(float x, float y) {
    return flixel_texture2D(bitmap, openfl_TextureCoordv + vec2(x, y) * size * 0.6 / openfl_TextureSize);
}
void main() {
    vec4 c = s(0.0, 0.0);
    if (brightness == 1.0 && size == 0.0) { gl_FragColor = c; return; }
    float k = brightness < 1.5 ? mix(1.5, 0.0, abs(1.0 - (brightness - 1.0) * 2.0)) : brightness;
    vec4 b = (s(1.0, 0.0) + s(-1.0, 0.0) + s(0.0, 1.0) + s(0.0, -1.0)) * 0.25;
    gl_FragColor = c + b * k * 0.2;
}
