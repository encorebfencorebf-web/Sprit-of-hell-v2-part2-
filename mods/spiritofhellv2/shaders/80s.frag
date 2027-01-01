#pragma header //important to prevent your game from crashing
uniform float iTime;
vec3 lumCoeff = vec3(0.4, 0.0, 0.3); 
void main() {
    vec2 uv = openfl_TextureCoordv;
    vec4 col = flixel_texture2D(bitmap, uv);
    float gray = dot(col.rgb, lumCoeff);
    gl_FragColor = vec4(vec3(gray), col.a);
}