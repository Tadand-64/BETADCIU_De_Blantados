#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

// New uniforms
uniform float lightAngle;   // radians, e.g. 0.0 .. 6.28318
uniform float lightStrength; // 0..1+ (controls offset + bg intensity)
uniform vec3 lightColor;    // e.g. vec3(1.0, 0.5, 0.0)
uniform float lightSoftness;

// Optional tweak
uniform float rimBoost;      // e.g. 4.0; strength of edge highlight

void main() {
    // Define the light orbit vector and strength (one direction)
    vec2 orbit = vec2(sin(lightAngle), cos(lightAngle));
    vec2 offset = orbit * lightStrength * 0.01;

    float threshold = 0.0;
    float softness = lightSoftness;

    vec4 baseColor = texture(iChannel0, uv);

    // Calculate factor based on alpha difference using smoothstep for smooth falloff
    float diff = distance(baseColor.a, threshold);
    float factor = smoothstep(0.0, softness, diff);

    // Sample offset color alpha
    vec4 colOffset = texture(iChannel0, uv + offset);
    float diffOffset = distance(colOffset.a, threshold);
    
    // Invert with smoothstep for smooth inward shadow falloff
    float lightFactor = 1.0 - smoothstep(0.0, softness, diffOffset);

    // Light tint
    vec3 light = lightColor;

    // Apply color tint correction
    float tintStrength = 0.3;
    tintStrength = tintStrength * (1.0 - pow(baseColor.rgb, vec3(2.0))); // reduces effect on darker areas
    vec3 correctedColor = baseColor.rgb * (1.0 + (lightColor - 1.0) * tintStrength);


    // Mix base color with light effect smoothly
    vec3 finalColor = mix(correctedColor, correctedColor + light * lightFactor, factor);

    fragColor = vec4(finalColor, baseColor.a);
}
