#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform int   u_color   = 0;
uniform float u_opacity = 0.75;

void main() 
{
    vec4 tex = flixel_texture2D(bitmap, uv);
    fragColor.rgb = tex.rgb * mat3(
    .393, .769, .189,
    .349, .686, .168,
    .272, .534, .131);
}