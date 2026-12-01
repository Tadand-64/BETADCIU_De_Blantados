#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform sampler2D iChannel1;
uniform float iTime;
uniform float amount = 0.0;
uniform float r = 0.0015;

void mainImage() 
{
    vec4 tex = texture(iChannel0,uv);
    vec4 sum = vec4(0.0);

    sum += texture2D(iChannel0, uv - r) * 0.00443;
    sum += texture2D(iChannel0, uv - r * 0.75) * 0.05399;
    sum += texture2D(iChannel0, uv - r * 0.5) * 0.24197;
    sum += texture2D(iChannel0, uv) * 0.39894;
    sum += texture2D(iChannel0, uv + r * 0.5) * 0.24197;
    sum += texture2D(iChannel0, uv + r * 0.75) * 0.05399;
    sum += texture2D(iChannel0, uv + r) * 0.00443;

    sum.a *= tex.a; 
    gl_FragColor = sum;

}