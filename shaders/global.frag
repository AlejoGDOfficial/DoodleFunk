#pragma header

uniform float r;
uniform float g;
uniform float b;

uniform float bloom;

uniform float hue;

vec3 rotateHue(vec3 rgb, float shift)
{
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);

    vec4 p = mix(
        vec4(rgb.bg, K.wz),
        vec4(rgb.gb, K.xy),
        step(rgb.b, rgb.g)
    );

    vec4 q = mix(
        vec4(p.xyw, rgb.r),
        vec4(rgb.r, p.yzx),
        step(p.x, rgb.r)
    );

    float d = q.x - min(q.w, q.y);
    float e = 1.0e-10;

    vec3 hsv = vec3(
        abs(q.z + (q.w - q.y) / (6.0 * d + e)),
        d / (q.x + e),
        q.x
    );

    hsv.x = fract(hsv.x + shift);

    vec4 K2 = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p2 = abs(fract(hsv.xxx + K2.xyz) * 6.0 - K2.www);

    return hsv.z * mix(K2.xxx, clamp(p2 - K2.xxx, 0.0, 1.0), hsv.y);
}

void main()
{
    vec2 uv = openfl_TextureCoordv;
    
    vec4 color = texture2D(bitmap, uv);
    
    color.r *= r;
    color.g *= g;
    color.b *= b;
    
    color.rgb *= bloom;
    
    color.rgb = rotateHue(color.rgb, hue);

    gl_FragColor = color; 
}