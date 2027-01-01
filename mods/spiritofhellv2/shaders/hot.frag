#pragma header
uniform float iTime;
uniform float amount;
vec2 warp(float s) {
    vec2 st = openfl_TextureCoordv - 0.5;
    return 0.5 + st * (1.0 - s * amount * dot(st, st));
}
void main() {
    gl_FragColor = vec4(
        flixel_texture2D(bitmap, warp(0.3)).r,
        flixel_texture2D(bitmap, warp(0.15)).g,
        flixel_texture2D(bitmap, warp(0.075)).b,
        flixel_texture2D(bitmap, openfl_TextureCoordv).a);
}
