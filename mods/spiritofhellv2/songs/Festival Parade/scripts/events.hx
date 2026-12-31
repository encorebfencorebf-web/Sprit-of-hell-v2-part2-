importScript("data/scripts/dropshadow-effect");
importScript("data/scripts/hud");

function postCreate() {
    applyDropShadow(boyfriend);
    applyDropShadow(dad);

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(-75, 0, 0, 0);
    shadow.color = 0xFF2C3E50;
    shadow.angle = 40;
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
        case 600:
            camHUD.flash(FlxColor.WHITE, 0.5);
            FlxTween.tween(stage.stageSprites["light"], {alpha: 1}, (Conductor.crochet/1000)*4);
        case 984:
            FlxTween.tween(blackFocus, {alpha: 0.4}, (Conductor.crochet/1000)*4);
        case 1080:
            FlxTween.tween(blackFocus, {alpha: 0}, 1);
        case 1396:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*8);
    }
}