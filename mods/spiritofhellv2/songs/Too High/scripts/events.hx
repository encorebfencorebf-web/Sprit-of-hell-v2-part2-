importScript("data/scripts/hud high");

var defaultZoom:Float = defaultCamZoom;
var dadDefaultPos:Float = dad.y;
var bfDefaultPos:Float = boyfriend.y;

function postCreate() {
    FlxG.camera.followLerp = camHUD.alpha = 0;
    new FlxTimer().start(0.01, ()-> {
        camGame.scroll.x = -750;
        dad.y = boyfriend.y = 2000;

    add(nonic = new FunkinSprite(-200, FlxG.height+10));
    nonic.frames = Paths.getSparrowAtlas("stages/freedom tower/p2/Supernonic");
    nonic.animation.addByPrefix("bop", "Supernonic Idle", 12, true);
    nonic.playAnim("bop");
    nonic.scale.set(3, 3);
    nonic.updateHitbox();
    nonic.antialiasing = false;
    nonic.camera = camHUD;

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;

    });
}

function update() if (curStep >= 1408 && curStep < 2176 && health > 0.2) health -= 0.0015;

function stepHit(curStep) {
    switch (curStep) {
        case 40:
            FlxTween.tween(dad, {y: dadDefaultPos}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeOut});
            FlxTween.tween(camHUD, {alpha: 1}, 0.5);
        case 64: FlxG.camera.follow(camFollow, false, 0.05);
        case 96: FlxTween.tween(boyfriend, {y: bfDefaultPos}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeOut});
        case 1153:
            FlxTween.tween(blackFocus, {alpha: 0.75}, (Conductor.crochet/1000)*4);
        case 1279:
            camGameZoomLerp = 0;
            FlxTween.tween(camGame, {zoom: defaultCamZoom+0.25}, (Conductor.crochet/1000)*4, {ease: FlxEase.cubeOut});
            FlxTween.tween(blackFocus, {alpha: 0.75}, (Conductor.crochet/1000)*4);
        case 1408:
            camGame.flash(FlxColor.WHITE, 0.5);
            for (e in oldBG) e.kill();
            FlxTween.tween(camGame, {zoom: defaultCamZoom}, (Conductor.crochet/1000)*2, {ease: FlxEase.cubeIn});
            FlxTween.tween(blackFocus, {alpha: 0}, 1);
            FlxTween.tween(nonic, {x: 300, y: 50}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeOut});
        case 2176:
            FlxG.camera.followLerp = 0;
            FlxTween.tween(dad, {y: -2000}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeIn});
            FlxTween.tween(nonic, {x: FlxG.width+10, y: FlxG.height+10}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeIn});
        case 2304: camHealth.fade(FlxColor.BLACK, (Conductor.crochet/1000)*32, false);
    }
}

function onCameraMove() {
    if (curStep < 1408) defaultCamZoom = (curCameraTarget == 0) ? defaultZoom+0.1 : defaultZoom;
    else defaultCamZoom = 0.55;
}