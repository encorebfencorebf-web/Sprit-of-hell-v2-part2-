importScript("data/scripts/hud");
importScript("data/scripts/dropshadow-effect");

function create() {
    playCutscenes = true;
}

function postCreate() {
    FlxG.camera.followLerp = 0;
    camGame.scroll.x = -2000;
    applyDropShadow(dad);
    applyDropShadow(boyfriend);
}

function onEvent(e) {
    if (e.event.name == "Camera Movement") {
        FlxTween.cancelTweensOf(camGame.scroll);
        xValue = (e.event.params[0] == 0) ? -1800 : -200;
        FlxTween.tween(camGame.scroll, {x: xValue}, (Conductor.crochet/1000)*4, {ease: FlxEase.cubeInOut});
    }
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(-50, 0, 0, 0);
    shadow.color = 0xFFFDFF9C;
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
        case 129:
            for (newBG in [stage.stageSprites["1"], stage.stageSprites["3"], stage.stageSprites["2"], stage.stageSprites["ground"]])
                newBG.alpha = 1;
        case 129:
                FlxG.camera.followLerp = 0;
                camGameZoomLerp = 0;
    }
}