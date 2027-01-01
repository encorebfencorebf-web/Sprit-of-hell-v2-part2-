#pragma header
uniform float iTime;

vec2 curve(vec2 uv) {
    uv = (uv - 0.5) * 2.2;
    uv *= 1.0 + uv.yx * uv.yx * vec2(0.04, 0.0625);
    return (uv * 0.5 + 0.5) * 0.95 + 0.02;
}
vec3 yiq(vec2 uv, float x) {
    vec3 c = texture2D(bitmap, uv - vec2(x / openfl_TextureSize.x, 0.0)).rgb;
    return vec3(
        dot(c, vec3(0.2989, 0.5870, 0.1140)),
        dot(c, vec3(0.5959, -0.2744, -0.3216)),
        dot(c, vec3(0.2115, -0.5229, 0.3114)));
}
float hash(float a) { return fract(53.156 * sin(a * 45.45)) - 0.5; }

void main() {
    vec2 uv = curve(openfl_TextureCoordv);

    // pinggiran hitam bergoyang
    float n = 0.7 * uv.y + mod(iTime, 200.0) * 0.2;
    float disp = 0.03 * mix(hash(floor(n)), hash(ceil(n)), pow(fract(n), 8.0));
    vec2 res = openfl_TextureSize;
    if (abs(2.05 * uv.x * res.x - (1.0 - disp) * res.x) > 1.47 * res.y) {
        gl_FragColor = vec4(0.0);
        return;
    }

    vec3 a = yiq(uv, 1.0), b = yiq(uv, 5.0), c = yiq(uv, 12.0), d = yiq(uv, 22.0);
    float y = a.x * 0.8 + b.x * 0.2;
    vec2 iq = (a.yz + b.yz) * 0.3 + c.yz * 0.28 + d.yz * 0.12;
    vec3 rgb = clamp(vec3(
        y + 0.956 * iq.x + 0.6210 * iq.y,
        y - 0.2720 * iq.x - 0.6474 * iq.y,
        y - 1.1060 * iq.x + 1.7046 * iq.y), 0.0, 1.0);
    gl_FragColor = vec4(rgb * mix(vec3(1.0), rgb, 0.25), texture2D(bitmap, uv).a);
}
