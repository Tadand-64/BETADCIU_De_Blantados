#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform vec3 targetColor;
uniform vec3 replaceColor;
uniform float threshold;
uniform float softness;

void mainImage() {

    vec4 col = texture(iChannel0, fragCoord / iResolution.xy);

    vec4 tex = flixel_texture2D(bitmap, uv);

    if (!(tex.a <= 0.8)){
            // Get difference to use for falloff if required
        float diff = distance(col.rgb, targetColor) - threshold;

        // Apply linear falloff if needed, otherwise clamp
        float factor = clamp(diff / softness, 0.0, 1.0);

        fragColor = vec4(mix(replaceColor, col.rgb, factor), tex.a);
    }
}