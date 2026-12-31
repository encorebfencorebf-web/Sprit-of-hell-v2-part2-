#pragma header
// gelombang sin menggantikan 10x simplex noise per piksel
uniform float iTime;
uniform vec2 pSize;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    float f = max(pSize.x, 0.0);
    if (f > 0.0) {
        float dx = sin(uv.y * 23.0 + iTime * 2.3) + sin(uv.x * 11.0 + uv.y * 41.0 + iTime * 3.7);
        float dy = sin(uv.x * 19.0 - iTime * 2.9) + sin(uv.y * 31.0 + iTime * 1.7);
        uv += vec2(dx * 0.0025, dy * 0.0017) * f;
    }
    gl_FragColor = flixel_texture2D(bitmap, uv);
}
