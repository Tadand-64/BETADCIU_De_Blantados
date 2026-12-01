#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float iTime;

 // Ranges from 0 to 1 over the course of the transition.
    // We use this to actually animate the shader.
    
uniform float progress;
uniform bool reverse;
// Size of each diamond, in pixels.
uniform float diamondPixelSize;
void main() {
     vec4 tex = flixel_texture2D(bitmap, uv);

    float xFraction = fract(gl_FragCoord.x / diamondPixelSize);
    float yFraction = fract(gl_FragCoord.y / diamondPixelSize);
    float xDistance = abs(xFraction - 0.5);
    float yDistance = abs(yFraction - 0.5);
    
    float target = xDistance + yDistance + openfl_TextureCoordv.y;
    float actualProgress = progress * 2.0;
    
    if (reverse) {
        if (target < actualProgress) discard;
    }
    else {
        if (target > actualProgress) discard;
    }
    gl_FragColor = vec4(0.0, 0.0, 0.0, tex.a);
}

