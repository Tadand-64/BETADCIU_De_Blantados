#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform sampler2D screenTexture;
uniform sampler2D shatterTexture;

uniform float time;      // Time elapsed for animation
uniform float shatterThreshold; // Threshold for shattering effect

void main()
{
    vec4 screenColor = texture(screenTexture, fragTexCoord);
    vec4 shatterColor = texture(shatterTexture, fragTexCoord);

    // Calculate displacement amount based on shatter texture and time
    float displacement = smoothstep(0.0, 50, shatterColor.r) * 0.1;
    vec2 offset = vec2(sin(time) * displacement, cos(time) * displacement);

    // Apply the displacement to the texture coordinates
    vec2 displacedTexCoord = fragTexCoord + offset;

    // Apply distortion to the screen based on the displaced texture coordinates
    vec4 displacedColor = texture(screenTexture, displacedTexCoord);

    // Fade out the shattered parts of the screen over time
    displacedColor *= smoothstep(0.0, 1.0, 1.0 - time);

    // Combine the original screen color with the shattered color
    fragColor = mix(screenColor, displacedColor, shatterColor.r);
}