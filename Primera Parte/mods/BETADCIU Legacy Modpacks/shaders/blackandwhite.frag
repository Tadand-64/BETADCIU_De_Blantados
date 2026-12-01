#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float amount = 0.4;

void main() 
{      
    vec4 tex = flixel_texture2D(bitmap, uv);
    
    if(tex.r + tex.g + tex.b > amount)
        fragColor = vec4((tex.rgb + vec3(1)) * tex.a, tex.a);
    else
        fragColor = vec4(0.0 * tex.a, 0.0 * tex.g, 0.0 * tex.b, tex.a);
}