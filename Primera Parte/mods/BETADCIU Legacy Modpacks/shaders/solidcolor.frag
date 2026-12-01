#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float iTime;

uniform float r;
uniform float g;
uniform float b;

void mainImage()
{
    vec4 color = flixel_texture2D(bitmap, openfl_TextureCoordv);

    fragColor =  vec4 (r * color.a, g * color.a, b * color.a, color.a);
}