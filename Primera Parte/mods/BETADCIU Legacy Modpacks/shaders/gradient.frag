#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform sampler2D iChannel1;
uniform float color1[3] = float[3](1.0, 1.0, 0.0);
uniform float color2[3] = float[3](0.0, 1.0, 0.0);

void mainImage() 
{
    vec4 tex = flixel_texture2D(bitmap, uv);
    
    vec3 top = vec3(color1[0], color1[1], color1[2]);
    vec3 bottom = vec3(color2[0], color2[1], color2[2]);
    vec2 xy = fragCoord.xy / iResolution.xy;

    if (tex.a < 1){
        fragColor = vec4(0.0, 0.0, 0.0, tex.a);   
    }
    else{
        fragColor = vec4(mix(bottom, top, xy.x), tex.a);
    }
    
   

}