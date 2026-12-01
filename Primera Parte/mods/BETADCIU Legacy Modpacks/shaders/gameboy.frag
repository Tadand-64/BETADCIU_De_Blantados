//SHADERTOY PORT FIX (thx bb)
#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main
//SHADERTOY PORT FIX

vec3 palette[] = vec3[](
    vec3( 31),
    vec3( 77,  83,  60),
    vec3(139, 149, 109),
    vec3(196, 207, 161)
);


void main(void){
vec2 percent = (openfl_TextureCoordv.xy);
    
    vec4 tex = flixel_texture2D(bitmap, uv);

    vec3 pixelColor = texture2D(bitmap, percent).xyz;    
    float a = texture(bitmap, percent).a;    
    
        float pixelGrey = dot(pixelColor, vec3(1.0/3.0));
        if(pixelGrey > 0.75){
            pixelColor = vec3(224.,248.,208.)/255.;
        }else if(pixelGrey > 0.5){
            pixelColor = vec3(136., 192., 112.)/255.;
        }else  if(pixelGrey > 0.25){
            pixelColor = vec3(52., 104., 86.)/255.;
        }else if(pixelGrey > 0.0){
            pixelColor = vec3(8., 24., 32.)/255.;
        }
    fragColor = vec4(pixelColor, tex.a);    
}