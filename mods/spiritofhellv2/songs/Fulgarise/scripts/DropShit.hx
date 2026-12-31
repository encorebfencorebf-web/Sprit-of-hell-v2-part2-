importScript('data/scripts/dropshadow-effect');

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(0, 0, 0, 0);
    shadow.color = FlxColor.YELLOW;
    shadow.angle = (char == dad) ? 180 : 0;
    shadow.distance = 15;
    shadow.curZoom = 1;
    shadow.threshold = 0.1;
    shadow.antialiasAmt = 2;
    shadow.pixelPerfect = false;
    shadow.flipX = false;
    shadow.flipY = false;
}

function postCreate() {
    applyDropShadow(boyfriend);
    applyDropShadow(dad);
}

function stepHit(curStep) {
    if (curStep == 865) {
        applyDropShadow(boyfriend);
        applyDropShadow(dad);
    }
}