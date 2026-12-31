#pragma header

uniform float intensity;

void main()
{
    vec2 uv = openfl_TextureCoordv;

    vec2 center = vec2(0.5);
    vec2 direction = uv - center;

    float distance = length(direction);

    uv -= direction * distance * intensity;

    gl_FragColor = texture2D(bitmap, uv);
}