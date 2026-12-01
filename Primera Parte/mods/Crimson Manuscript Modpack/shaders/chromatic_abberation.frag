#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float offset;

void main()
{
    vec4 col1 = texture(bitmap, openfl_TextureCoordv.st - vec2(offset, 0.0));
    vec4 col2 = texture(bitmap, openfl_TextureCoordv.st - vec2(0, 0.0));
    vec4 col3 = texture(bitmap, openfl_TextureCoordv.st - vec2(-offset, 0.0));
    vec4 toUse = texture(bitmap, openfl_TextureCoordv);
    toUse.r = col1.r;
    toUse.g = col2.g;
    toUse.b = col3.b;
    //float someshit = col4.r + col4.g + col4.b;

    gl_FragColor = toUse;
}