#pragma header

vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float PIXEL_FACTOR = 640.; // Lower num - bigger pixels (this will be the screen width)
uniform float COLOR_FACTOR = 8.;   // Higher num - higher colors quality

void main()
{                  
    vec4 tex = flixel_texture2D(bitmap, uv);

    // Reduce pixels            
    vec2 size = PIXEL_FACTOR * iResolution.xy/iResolution.x;
    vec2 uv = floor( fragCoord/iResolution.xy * size) / size;   
                 
    vec3 col = texture(iChannel0, uv).xyz;     
    
    // Reduce colors
    col = floor(col * COLOR_FACTOR) / COLOR_FACTOR;    
   
    // Output to screen
    fragColor = vec4(col,tex.a);
}