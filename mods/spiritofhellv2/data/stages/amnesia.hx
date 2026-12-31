import flixel.addons.display.FlxBackdrop;

importScript("data/scripts/hud");

function postCreate() {
    insert(members.indexOf(boyfriend), smokey = new FlxBackdrop(Paths.image('stages/DarkForest/bgi'), 1, -10, 0));
    smokey.velocity.x = -975;
    smokey.y = -500;
    smokey.scale.set(10.9, 10.9);

    insert(members.indexOf(boyfriend), clouds = new FlxBackdrop(Paths.image('stages/DarkForest/Trees'), 1, -10, 0));
    clouds.velocity.x = -2650;
    clouds.y = -300;
    clouds.scale.set(10.9, 10.9);

    insert(members.indexOf(boyfriend), shitone = new FlxBackdrop(Paths.image('stages/DarkForest/Floor'), 1, -10, 0));
    shitone.velocity.x = -4900;
    shitone.y = 625;
    shitone.scale.set(10.9, 10.9);

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;

    camHUD.alpha = 0;
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;
    dad.x = -5000;

}

function update() {
    if (curBeat < 0) FlxG.camera.snapToTarget();
    stage.stageSprites["bf_run_legs"].setPosition(boyfriend.x-32, boyfriend.y+0);

    if (curStep >= 0 && curStep < 2176 && health > 0) health -= 0.0004;
}

function stepHit(curStep) {
    switch(curStep) {
        case 0:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, (Conductor.crochet/1000)*6);
            camGame.scroll.x = -675;
            camGame.zoom = 0.9;
            FlxTween.tween(camGame, {"scroll.y": -250, zoom: 0.3}, (Conductor.crochet/1000)*16, {ease: FlxEase.cubeInOut});
        case 64:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*2);
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
            FlxTween.tween(dad, {x: -1000}, (Conductor.crochet/1000)*12, {ease: FlxEase.cubeOut});
        case 560:
            FlxTween.tween(blackFocus, {alpha: 0.65}, (Conductor.crochet/1000)*4);
        case 576:
            FlxTween.tween(blackFocus, {alpha: 0}, 1);
    }
}