#pragma header
uniform float iTime;
void main() {
    vec2 uv = openfl_TextureCoordv;
    float j = fract(sin(dot(vec2(uv.y, iTime / 20.0), vec2(12.9898, 78.233))) * 43758.5453) * 2.0 - 1.0;
    uv.x += j * 0.00175;
    vec4 t = flixel_texture2D(bitmap, uv);

    float m = floor(mod(uv.x * openfl_TextureSize.x * 0.25, 3.0));
    vec3 tint = m < 0.5 ? vec3(0.0, 0.027, 0.054) : (m < 1.5 ? vec3(0.027, 0.0, 0.027) : vec3(0.054, 0.027, 0.0));
    float line = sin((uv.y - sin(iTime / 400.0)) * openfl_TextureSize.y) * 0.05;
    gl_FragColor = vec4(t.rgb + tint - line, t.a);
}
