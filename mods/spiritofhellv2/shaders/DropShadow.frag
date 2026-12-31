#pragma header

// TAKEN FROM VSLICE

// This shader aims to mostly recreate how Adobe Animate/Flash handles drop shadows, but its main use here is for rim lighting.

// this shader also includes a recreation of the Animate/Flash "Adjust Color" filter,
// which was kindly provided and written by Rozebud https://github.com/ThatRozebudDude ( thank u rozebud :) )
// Adapted from Andrey-Postelzhuks shader found here: https://forum.unity.com/threads/hue-saturation-brightness-contrast-shader.260649/
// Hue rotation stuff is from here: https://www.w3.org/TR/filter-effects/#feColorMatrixElement

// equals (frame.left, frame.top, frame.right, frame.bottom)
uniform vec4 uFrameBounds;

uniform float ang;
uniform float dist;
uniform float str;
uniform float thr;

// need to account for rotated frames... oops
uniform float angOffset;

uniform sampler2D altMask;
uniform bool useMask;
uniform float thr2;

uniform vec3 dropColor;

uniform float hue;
uniform float saturation;
uniform float brightness;
uniform float contrast;

uniform float AA_STAGES;

// new variables added by me!
uniform float zoom;
uniform bool pixelPerfect;
uniform bool flipX;
uniform bool flipY;

const vec3 grayscaleValues = vec3(0.3098039215686275, 0.607843137254902, 0.0823529411764706);
const float e = 2.718281828459045;

vec3 applyHueRotate(vec3 aColor, float aHue){
  float angle = radians(aHue);

  mat3 m1 = mat3(0.213, 0.213, 0.213, 0.715, 0.715, 0.715, 0.072, 0.072, 0.072);
  mat3 m2 = mat3(0.787, -0.213, -0.213, -0.715, 0.285, -0.715, -0.072, -0.072, 0.928);
  mat3 m3 = mat3(-0.213, 0.143, -0.787, -0.715, 0.140, 0.715, 0.928, -0.283, 0.072);
  mat3 m = m1 + cos(angle) * m2 + sin(angle) * m3;

  return m * aColor;
}

vec3 applySaturation(vec3 aColor, float value){
  if(value > 0.0){ value = value * 3.0; }
  value = (1.0 + (value / 100.0));
  vec3 grayscale = vec3(dot(aColor, grayscaleValues));
  return clamp(mix(grayscale, aColor, value), 0.0, 1.0);
}

vec3 applyContrast(vec3 aColor, float value){
  value = (1.0 + (value / 100.0));
  if(value > 1.0){
    value = (((0.00852259 * pow(e, 4.76454 * (value - 1.0))) * 1.01) - 0.0086078159) * 10.0; //Just roll with it...
    value += 1.0;
  }
  return clamp((aColor - 0.25) * value + 0.25, 0.0, 1.0);
}

vec3 applyHSBCEffect(vec3 color){
  // hanya hitung efek yang nilainya tidak nol
  color = color + ((brightness) / 255.0);
  if (hue != 0.0) color = applyHueRotate(color, hue);
  if (contrast != 0.0) color = applyContrast(color, contrast);
  else color = clamp(color, 0.0, 1.0);
  if (saturation != 0.0) color = applySaturation(color, saturation);
  return color;
}

float intensityPass(vec2 fragCoord, float curThreshold, bool useMask) {
  vec4 col = texture2D(bitmap, fragCoord);

  float maskIntensity = 0.0;
  if(useMask == true){
    maskIntensity = mix(0.0, 1.0, texture2D(altMask, fragCoord).b);
  }

  if(col.a == 0.0){
    return 0.0;
  }

  float intensity = dot(col.rgb, vec3(0.3098, 0.6078, 0.0823));

  intensity = maskIntensity > 0.0 ? float(intensity > thr2) : float(intensity > thr);

  return intensity;
}

vec3 createDropShadow(vec3 col, float curThreshold, bool useMask) {

  // essentially a mask so that areas under the threshold dont show the rimlight (mainly the outlines)
  float intensity = intensityPass(openfl_TextureCoordv, curThreshold, useMask);

  // the distance the dropshadow moves needs to be correctly scaled based on the texture size
  vec2 imageRatio = vec2(1.0/openfl_TextureSize.x, 1.0/openfl_TextureSize.y);

  // check the pixel in the direction and distance specified
  vec2 offset = vec2(
    (dist * zoom) * cos(ang + angOffset),
    -(dist * zoom) * sin(ang + angOffset)
  );

  // Flip directions if needed
  if(flipX) offset.x = -offset.x;
  if(flipY) offset.y = -offset.y;

  if(pixelPerfect) {
    offset = floor(offset + 0.5);
  }

  vec2 checkedPixel = openfl_TextureCoordv + (offset * imageRatio);

  // multiplier for the intensity of the drop shadow
  float dropShadowAmount = 0.0;

  if(checkedPixel.x > uFrameBounds.x && checkedPixel.y > uFrameBounds.y && checkedPixel.x < uFrameBounds.z && checkedPixel.y < uFrameBounds.w){
    dropShadowAmount = texture2D(bitmap, checkedPixel).a;
  }

  // add the dropshadow color  based on the amount, strength, and intensity
  col.rgb += dropColor.rgb * ((1.0 - (dropShadowAmount * str))*intensity);

  return col;
}

void main()
{
  vec4 col = texture2D(bitmap, openfl_TextureCoordv);

  // piksel transparan langsung dilewati
  if (col.a == 0.0) {
    gl_FragColor = vec4(0.0);
    return;
  }

  vec3 unpremultipliedColor = col.a > 0.0 ? col.rgb / col.a : col.rgb;

  vec3 outColor = applyHSBCEffect(unpremultipliedColor);

  outColor = createDropShadow(outColor, thr, useMask);

  gl_FragColor = vec4(outColor.rgb * col.a, col.a);
}