#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float vAlpha;
uniform sampler2D iChannel1;

void main() {
				
    vec4 color = flixel_texture2D (iChannel0, uv);
    float mask = flixel_texture2D (iChannel1, uv).a;
    
    if (color.a == 0.0 || mask == 0.0) {
        gl_FragColor = vec4 (0.0, 0.0, 0.0, 0.0);
    } else {
        gl_FragColor = vec4 (color.rgb / color.a, mask * color.a * vAlpha);
    }
    
}