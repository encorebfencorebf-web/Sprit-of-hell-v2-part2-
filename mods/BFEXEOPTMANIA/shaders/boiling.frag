#pragma header
// hasil sama, tekstur cuma dibaca sekali
uniform float iTime;
uniform float uInterval;
uniform float uStrength;

float hash(vec2 p)
{
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p)
{
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
               mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

void main()
{
    vec2 uv = openfl_TextureCoordv;
    float jump = floor(iTime / max(uInterval, 0.0001));
    vec2 p = uv * 6.0;
    uv += (vec2(noise(p + jump * 13.7), noise(p + jump * 42.3)) - 0.5) * uStrength;
    gl_FragColor = flixel_texture2D(bitmap, uv);
}
