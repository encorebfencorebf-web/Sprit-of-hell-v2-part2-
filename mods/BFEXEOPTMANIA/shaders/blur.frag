#pragma header
// 9 sampel (aslinya 49)
uniform float lod;
uniform float radius;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec2 r = vec2(radius * 3.0 / max(lod, 0.001)) / openfl_TextureSize;
    if (radius <= 0.0) {
        gl_FragColor = flixel_texture2D(bitmap, uv);
        return;
    }
    vec4 c = flixel_texture2D(bitmap, uv) * 2.0;
    c += flixel_texture2D(bitmap, uv + vec2(r.x * 0.8, 0.0));
    c += flixel_texture2D(bitmap, uv - vec2(r.x * 0.8, 0.0));
    c += flixel_texture2D(bitmap, uv + vec2(0.0, r.y * 0.8));
    c += flixel_texture2D(bitmap, uv - vec2(0.0, r.y * 0.8));
    c += flixel_texture2D(bitmap, uv + r * 0.35);
    c += flixel_texture2D(bitmap, uv - r * 0.35);
    c += flixel_texture2D(bitmap, uv + vec2(r.x, -r.y) * 0.35);
    c += flixel_texture2D(bitmap, uv - vec2(r.x, -r.y) * 0.35);
    gl_FragColor = c / 10.0;
}
