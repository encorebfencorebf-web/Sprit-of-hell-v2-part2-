#pragma header
// 5 sampel (aslinya 65): warna melebar ke samping + gamma
uniform int uFrame;
uniform float uInterlace;
uniform float uIntensity;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    float x = uIntensity * 10.0 / openfl_TextureSize.x;
    vec4 c = flixel_texture2D(bitmap, uv);
    vec3 l = flixel_texture2D(bitmap, uv - vec2(x, 0.0)).rgb;
    vec3 r = flixel_texture2D(bitmap, uv + vec2(x, 0.0)).rgb;
    vec3 l2 = flixel_texture2D(bitmap, uv - vec2(x * 2.0, 0.0)).rgb;
    vec3 r2 = flixel_texture2D(bitmap, uv + vec2(x * 2.0, 0.0)).rgb;

    vec3 w = vec3(0.299, 0.587, 0.114);
    vec3 blur = (c.rgb * 2.0 + (l + r) * 1.5 + l2 + r2) / 7.0;
    // terang tetap agak tajam, warnanya yang dibuat luber
    float lum = dot(c.rgb * 0.5 + (l + r) * 0.25, w);
    vec3 rgb = clamp(blur + (lum - dot(blur, w)), 0.0, 1.0);

    // garis selang-seling tipis
    float baris = mod(floor(uv.y * openfl_TextureSize.y) + float(uFrame), 2.0);
    rgb *= 1.0 - baris * uInterlace * 0.08;

    gl_FragColor = vec4(pow(rgb, vec3(1.25)), c.a);
}
