import flixel.math.FlxAngle;

importScript('data/scripts/dropshadow-effect');

function postCreate() {

    add(black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    black.scrollFactor.set();
    black.zoomFactor = 0;
}

function stepHit(curStep) {
    switch(curStep) {
        case 0:
            FlxTween.tween(black, {alpha: 0}, (Conductor.crochet/1000)*16);
        case 192:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*6);
        case 784:
            FlxTween.tween(stage.stageSprites["brouillard"], {alpha: 1}, (Conductor.crochet/1000)*5);
        case 1123:
            FlxTween.tween(black, {alpha: 1}, (Conductor.crochet/1000)*9);
    }
}

var colorDataCache:Map<Int, Dynamic> = [];
function getColorData(color)
{
    if (colorDataCache[color] == null) {
        var data = {};

        data.red = (color >> 16) & 0xff;
        data.green = (color >> 8) & 0xff;
        data.blue = color & 0xff;
        data.alpha = (color >> 24) & 0xff;

        data.redFloat = data.red / 255;
        data.greenFloat = data.green / 255;
        data.blueFloat = data.blue / 255;
        data.alphaFloat = data.alpha / 255;
        colorDataCache[color] = data;
        return data;
    }

    return colorDataCache[color];
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.shader.brightness = -75;
    shadow.shader.hue = 0;
    shadow.shader.contrast = 0;
    shadow.shader.saturation = 0;
    var c = getColorData(0xFFFFC300);
    shadow.shader.dropColor = [c.red, c.green, c.blue];
    shadow.shader.ang = FlxAngle.asRadians((char == dad) ? 180 : 0);
    shadow.shader.dist = 15;
    shadow.shader.zoom = 1;
    shadow.shader.thr = 0.1;
    //shadow.shader.str = 0.5;
    shadow.shader.AA_STAGES = 2;
    shadow.shader.pixelPerfect = false;
    shadow.shader.flipX = false;
    shadow.shader.flipY = false;
}

function postCreate() {
    applyDropShadow(boyfriend);
    applyDropShadow(dad);
}
