#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float hue = 0.0; 
uniform float saturation = 100.0;
uniform float brightness = 0.0;

// remixed from mAlk's https://www.shadertoy.com/view/MsjXRt
vec4 shiftHue(in vec4 col, in float Shift)
{
    vec3 P = vec3(0.55735) * dot(vec3(0.55735), col.rgb);
    vec3 U = col.rgb - P;
    vec3 V = cross(vec3(0.55735), U);    
    col.rgb = U * cos(Shift * 6.2832) + V * sin(Shift * 6.2832) + P;

    return vec4(col.rgb, col.a);
}

void mainImage()
{
    // uniforms
    vec4 og_color = texture(bitmap, uv);
    vec4 tex_color = texture(bitmap, uv);

    float realHue = (hue / 360.0);
    float realSaturation = (saturation / 100.0);
    float realBrightness = (brightness / 100.0);

    tex_color.rgb = mix(vec3(dot(tex_color.rgb, vec3(0.299, 0.587, 0.114))), tex_color.rgb, realSaturation);
    tex_color.rgb = tex_color.rgb + vec3(realBrightness);
    tex_color.a = og_color.a;

    gl_FragColor = vec4(tex_color.rgb * tex_color.a, tex_color.a);
    gl_FragColor = shiftHue(fragColor, realHue);
    gl_FragColor.a = tex_color.a;
}