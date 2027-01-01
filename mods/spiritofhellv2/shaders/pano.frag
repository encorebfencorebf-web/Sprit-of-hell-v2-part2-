#pragma header

void main()
{
    vec2 coordinates;
    float pixelDistanceX;
    float pixelDistanceY;
    float offset;
    float dir;

    pixelDistanceX = distance(openfl_TextureCoordv.x, 0.5);
    pixelDistanceY = distance(openfl_TextureCoordv.y, 0.5);

    offset = (pixelDistanceX * 0.05) * pixelDistanceY;

    if (openfl_TextureCoordv.y <= 0.5)
        dir = 1.0;
    else
        dir = -1.0;

    coordinates = vec2(openfl_TextureCoordv.x, openfl_TextureCoordv.y + pixelDistanceX * (offset * 8.0 * dir));
    gl_FragColor = flixel_texture2D(bitmap, coordinates);
}