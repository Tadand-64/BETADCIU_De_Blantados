#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float amount;

vec2 PincushionDistortion(in vec2 uv, float strength) 
{
    vec2 st = uv - 0.5;
    float uvA = atan(st.x, st.y);
    float uvD = dot(st, st);
    return 0.5 + vec2(sin(uvA), cos(uvA)) * sqrt(uvD) * (1.0 - strength * uvD);
}

vec3 ChromaticAbberation(sampler2D tex, in vec2 uv) 
{
    float rChannel = texture(tex, PincushionDistortion(uv, 0.3 * amount)).r;
    float gChannel = texture(tex, PincushionDistortion(uv, 0.15 * amount)).g;
    float bChannel = texture(tex, PincushionDistortion(uv, 0.075 * amount)).b;
    vec3 retColor = vec3(rChannel, gChannel, bChannel);
    return retColor;
}

void main()
{
    vec4 tex = flixel_texture2D(bitmap, uv);
    vec2 uv = openfl_TextureCoordv;
    vec3 col = ChromaticAbberation(bitmap, uv);

    gl_FragColor = vec4(col, tex.a);
}