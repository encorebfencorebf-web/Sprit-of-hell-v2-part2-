#pragma header
// 8 arah (aslinya 16)
uniform float dist;
uniform vec3 outlineColor;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec4 base = flixel_texture2D(bitmap, uv);
    if (dist <= 0.0 || base.a > 0.0) {
        gl_FragColor = base;
        return;
    }
    vec2 p = vec2(dist) / openfl_TextureSize;
    vec2 d = p * 0.707;
    float a = texture2D(bitmap, uv + vec2(p.x, 0.0)).a
            + texture2D(bitmap, uv - vec2(p.x, 0.0)).a
            + texture2D(bitmap, uv + vec2(0.0, p.y)).a
            + texture2D(bitmap, uv - vec2(0.0, p.y)).a
            + texture2D(bitmap, uv + d).a
            + texture2D(bitmap, uv - d).a
            + texture2D(bitmap, uv + vec2(d.x, -d.y)).a
            + texture2D(bitmap, uv - vec2(d.x, -d.y)).a;
    gl_FragColor = a > 0.0 ? vec4(outlineColor, 1.0) * openfl_Alphav : vec4(0.0);
}
