#pragma header
uniform float iTime;
uniform bool vignetteMoving;
uniform float glitchModifier;

void main() {
    // layar cembung
    vec2 uv = (openfl_TextureCoordv - 0.5) * 2.2;
    uv *= 1.0 + uv.yx * uv.yx * vec2(0.04, 0.0625);
    uv = (uv * 0.5 + 0.5) * 0.92 + 0.04;
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        gl_FragColor = vec4(0.0);
        return;
    }

    // garis scan dan glitch
    uv.x -= 0.045 * clamp(cos(uv.y * 2.0 + iTime), 0.0, 1.0) * clamp(cos(uv.y * 2.0 + iTime + 4.0) * 10.0, 0.0, 1.0) * uv.x;
    float d = uv.y - mod(iTime / 4.0, 1.0);
    uv.x += sin(uv.y * 10.0 + iTime) * 0.04 * step(0.3, sin(iTime + 4.0 * cos(iTime * 4.0)))
            * (1.0 + cos(iTime * 80.0)) / (1.0 + 20.0 * d * d) * glitchModifier;
    float shift = 0.4 * step(0.9, sin(iTime + 2.0 * cos(iTime * 3.0)))
            * (sin(iTime) * sin(iTime * 20.0) + 0.5 + 0.1 * sin(iTime * 200.0) * cos(iTime));
    uv.y = mod(uv.y + shift * glitchModifier, 1.0);

    vec3 g = flixel_texture2D(bitmap, uv + vec2(0.019, -0.02)).rgb;
    float alpha = flixel_texture2D(bitmap, uv).a;
    vec3 c = vec3(
        flixel_texture2D(bitmap, uv + vec2(0.001, 0.001)).r,
        flixel_texture2D(bitmap, uv + vec2(0.0, -0.002)).g,
        flixel_texture2D(bitmap, uv + vec2(-0.002, 0.0)).b) + 0.05 + g * vec3(0.08, 0.05, 0.08);
    c = clamp(c * (0.6 + 0.4 * c), 0.0, 1.0);

    float amt = vignetteMoving ? 3.0 + 0.3 * sin(iTime + 5.0 * cos(iTime * 5.0)) : 1.0;
    vec2 q = uv - 0.5;
    float vig = (1.0 - amt * q.y * q.y) * (1.0 - amt * q.x * q.x);
    c *= vig;
    alpha = clamp(alpha * (0.6 + 0.4 * alpha), 0.0, 1.0) * vig;

    float n = fract(sin(dot(floor(uv * 75.0), vec2(15.5151, 42.2561))) * 12341.14122 * sin(iTime * 0.03));
    gl_FragColor = mix(vec4(c, alpha), vec4(n), 0.05);
}
