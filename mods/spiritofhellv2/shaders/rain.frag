#pragma header
uniform float iTime;
uniform float iIntensity;
uniform float iTimescale;

float rand(vec2 a) {
    return fract(sin(dot(mod(a, vec2(1000.0)), vec2(12.9898, 78.233))) * 43758.5453);
}

// satu lapis tetesan hujan, hasilnya kekuatan tetesan
float drop(vec2 p, float scale) {
    p *= 0.1;
    p.x += p.y * 0.1;
    p.y -= iTime * iTimescale * 500.0 / scale;
    p.y *= 0.03;
    float ix = floor(p.x);
    p.y += mod(ix, 2.0) * 0.5 + (rand(vec2(ix)) - 0.5) * 0.3;
    vec2 id = vec2(ix, floor(p.y));
    p -= id;
    p.x += (rand(id.yx) * 2.0 - 1.0) * 0.35;
    vec2 a = abs(p - 0.5);
    float r = max(a.x * 0.8, a.y * 0.5) - 0.1;
    if (r >= 0.0 || rand(id) < mix(1.0, 0.1, iIntensity)) return 0.0;
    return (1.0 - exp(r * 5.0)) / scale * 2.0;
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec2 pos = uv * openfl_TextureSize;
    float a = drop(pos * 0.25, 0.25);
    float b = drop(pos * 0.65 + 1000.0, 0.65);
    float v = a + b;

    uv -= v * 0.003 * vec2(uv.x * 2.0 - 1.0, uv.y * 2.0);
    vec4 c = flixel_texture2D(bitmap, uv);
    c.rgb += vec3(0.1, 0.15, 0.2) * v * 0.4;
    float wet = (step(0.0001, a) + step(0.0001, b)) * 0.075;
    c.rgb = mix(c.rgb, vec3(0.4, 0.5, 0.8), wet);
    gl_FragColor = c;
}
