importScript("data/scripts/hud");

function postCreate() {

    gf.alpha = 0;

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;
}

function stepHit(curStep) {
    switch (curStep) {
        case 20:
            gf.alpha = 1;
        case 256:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*4);
        case 384:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*4);
        case 1311:
            FlxTween.tween(blackFocus, {alpha: 0.65}, (Conductor.crochet/1000)*4);
        case 1563:
            FlxTween.tween(blackFocus, {alpha: 0}, 1);
        case 2415:
            camHUD.fade(FlxColor.BLACK, (Conductor.crochet/1000)*25, false);
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*6);

    }
}