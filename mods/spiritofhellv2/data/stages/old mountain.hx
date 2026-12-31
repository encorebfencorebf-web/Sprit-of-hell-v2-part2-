importScript("data/scripts/hud");
importScript("data/scripts/dropshadow-effect");

var d = new CustomShader('cine');

function postCreate() {

        camGame.addShader(d);
        camHUD.addShader(d);
    applyDropShadow(dad);
    applyDropShadow(boyfriend);
    camHUD.alpha = 0;
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(-50, 0, 0, 0);
    shadow.color = 0xFFFFB84D;
    shadow.angle = (char == dad) ? 0 : 180;
    shadow.distance = 15;
    shadow.curZoom = 1;
    shadow.threshold = 0.1;
    shadow.antialiasAmt = 2;
    shadow.pixelPerfect = false;
    shadow.flipX = false;
    shadow.flipY = false;
}

function stepHit(curStep) {
    switch (curStep) {
        case 0:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 31:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*3);
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
    }
}