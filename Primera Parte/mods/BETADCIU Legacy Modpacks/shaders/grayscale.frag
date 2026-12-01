#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

void mainImage() 
{
    vec4 tex = flixel_texture2D(bitmap, uv);
    vec3 greyScale = vec3(.3, .587, .114);
    fragColor = vec4( vec3(dot( tex.rgb, greyScale)), tex.a);
}