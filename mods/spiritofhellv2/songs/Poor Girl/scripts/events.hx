importScript("data/scripts/hud");
importScript("data/scripts/dropshadow-effect");

function create() {
    playCutscenes = true;
}

function postCreate() {
    camGame.scroll.x = -2000;
    applyDropShadow(dad);
    applyDropShadow(boyfriend);
    applyDropShadow(gf);
    camHUD.alpha = 0;
}

function onEvent(e) {
    if (e.event.name == "Camera Movement") {
        xValue = (e.event.params[0] == 0) ? -1800 : -200;
    }
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(-50, 0, 0, 0);
    shadow.color = 0xFFFDFF9C;
    shadow.angle = (char == dad) ? 0 : 0;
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
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*4);
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, 3, {ease: FlxEase.linear});
        case 832:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*9);
    }
}