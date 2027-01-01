#pragma header
uniform float sat;
uniform float contrast;
void main() {
    vec4 t = flixel_texture2D(bitmap, openfl_TextureCoordv);
    vec3 c = t.rgb * contrast + (1.0 - contrast) * 0.5 * t.a;
    c = mix(vec3(dot(c, vec3(0.3086, 0.6094, 0.0820))), c, sat);
    gl_FragColor = vec4(c, t.a);
}
