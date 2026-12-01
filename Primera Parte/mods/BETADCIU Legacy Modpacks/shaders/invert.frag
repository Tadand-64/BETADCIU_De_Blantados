#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float iTime;

void main()
{
    vec4 col = flixel_texture2D(bitmap, uv);

   fragColor = vec4(1.0 - col.rgb,col.a);
}