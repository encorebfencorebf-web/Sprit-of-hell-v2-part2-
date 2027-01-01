#pragma header

const mat3 toYiq = mat3(
    0.2989, 0.5959, 0.2115,
    0.5870, -0.2744, -0.5229,
    0.1140, -0.3216, 0.3114);

const mat3 toRgb = mat3(
    1.0, 1.0, 1.0,
    0.956, -0.2720, -1.1060,
    0.6210, -0.6474, 1.7046);

vec3 yiq(float x) {
    return toYiq * texture2D(bitmap, openfl_TextureCoordv - vec2(x / openfl_TextureSize.x, 0.0)).rgb;
}

void main() {
    vec3 a = yiq(1.0);
    vec3 b = yiq(5.0);
    vec3 c = yiq(12.0);
    vec3 d = yiq(22.0);

    float y = a.x * 0.8 + b.x * 0.2;
    vec2 iq = (a.yz + b.yz) * 0.3 + c.yz * 0.28 + d.yz * 0.12;

    vec3 rgb = clamp(toRgb * vec3(y, iq), 0.0, 1.0);
    rgb *= mix(vec3(1.0), rgb, 0.25); // pengganti pow(rgb, 1.25)

    gl_FragColor = vec4(rgb, flixel_texture2D(bitmap, openfl_TextureCoordv).a);
}
