#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float iTime;
uniform bool vignetteOn;
uniform bool perspectiveOn;
uniform bool distortionOn;
const bool scanlinesOn = true;
uniform bool vignetteMoving;
uniform sampler2D noiseTex;
uniform float glitchModifier;

uniform float brightness;
uniform float contrast;

void main()
{
  vec4 fUse = flixel_texture2D(bitmap, openfl_TextureCoordv);
  vec3 contrasted = fUse.rgb * contrast;
  vec3 finalUse = contrasted + vec3(brightness, brightness, brightness);
  fUse.rgb = finalUse;

  gl_FragColor = fUse;
}