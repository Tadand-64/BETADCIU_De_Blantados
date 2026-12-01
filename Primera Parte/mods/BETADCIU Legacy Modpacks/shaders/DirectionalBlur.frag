#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float angle = 90.0;
uniform float strength = 0.01;
vec4 color = texture2D(bitmap, openfl_TextureCoordv);
//looks good @50, can go pretty high tho

const int samples = 20;


void main()
{
    float r = radians(angle);
    vec2 direction = vec2(sin(r), cos(r));


    vec2 ang = strength * direction;


    vec3 acc = vec3(0);

    const float delta = 2.0 / float(samples);

    for(float i = -1.0; i <= 1.0; i += delta)
    {
    acc += texture2D(bitmap, uv - vec2(ang.x * i, ang.y * i)).rgb;
    }

    gl_FragColor = vec4(delta * acc, 0);//dirBlur(bitmap, uv, strength*direction);
}