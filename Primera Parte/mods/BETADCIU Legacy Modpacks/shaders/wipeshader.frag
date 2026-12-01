#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform sampler2D iChannel1;
uniform float uvXOffset = 0;
uniform float uvYOffset = 0;

void mainImage()
{
    // uniforms
    vec4 tex_color = texture(bitmap, uv);
   
    if (uv.x > uvXOffset) {
        gl_FragColor = vec4(0.0, 0.0, 0.0, 0.0);
    } else {
         gl_FragColor = tex_color;
    }
  
  
}