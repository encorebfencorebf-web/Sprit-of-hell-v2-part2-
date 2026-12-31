importScript("data/scripts/dropshadow-effect");

function postCreate() {
    remove(boyfriend);
    insert(members.indexOf(dad)+1, boyfriend);

    insert(members.indexOf(boyfriend)+1, black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    black.scrollFactor.set();
    black.zoomFactor = black.alpha = 0;

    insert(members.indexOf(dad), forRealTails = new FunkinSprite());
    forRealTails.frames = Paths.getSparrowAtlas("characters/ForRealTails EXE");
    forRealTails.addAnim("bop", "ForRealTails EXE Idle", 24, true);
    forRealTails.playAnim("bop");
    forRealTails.setPosition(dad.x-435, dad.y-385);
    forRealTails.scale.set(15, 15);
    forRealTails.updateHitbox();
    forRealTails.alpha = 0;

    insert(members.indexOf(dad), blackfocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackfocus.scrollFactor.set();
    blackfocus.zoomFactor = blackfocus.alpha = 0;

    bfXpos = boyfriend.x;
    dad.alpha = camHUD.alpha = 0;

    FlxG.camera.followLerp = camGameZoomLerp = 0;
    new FlxTimer().start(0.01, ()-> {
        camGame.scroll.set(-560, 350);
        camGame.zoom = defaultCamZoom-0.05;
        boyfriend.y = -5000;
    });

    applyDropShadow(boyfriend);
    applyDropShadow(dad);
}

function stepHit(curStep) {
    switch (curStep) {
        case 0:
            boyfriend.y = -5000;
            FlxTween.tween(boyfriend, {y: bfXpos}, (Conductor.crochet/1000)*32, {ease: FlxEase.cubeOut});
        case 128:
            dad.alpha = camHUD.alpha = 1;
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
            camHUD.flash(FlxColor.RED, 0.5);
            camGame.shake(0.01, 1);
        case 1056:
            FlxTween.tween(black, {alpha: 1}, (Conductor.crochet/1000)*3);
        case 1072:
            camHUD.flash(FlxColor.WHITE, 0.5);
            blackfocus.alpha = 1;
        case 1456:
            camHUD.flash(FlxColor.RED, 0.5);
            black.alpha = 0;
        case 1458:
            camHUD.flash(FlxColor.RED, 0.5);
            black.alpha = 0;
            new FlxTimer().start(0.01, ()-> {
                applyDropShadow(boyfriend);
                applyDropShadow(dad);
            });
        case 1488:
            blackfocus.alpha = 0;
            camGame.flash(FlxColor.WHITE, 0.5);
        case 2032:
            for (e in oldBG) e.alpha = 0;
            forRealTails.alpha = 1;
            defaultCamZoom += 0.2;
            camGame.flash(FlxColor.WHITE, 0.5);
        case 2160:
            for (e in oldBG) e.alpha = 1;
            forRealTails.alpha = 0;
            defaultCamZoom -= 0.2;
            camGame.flash(FlxColor.WHITE, 0.5);
            new FlxTimer().start(0.01, ()-> {
                applyDropShadow(boyfriend);
                applyDropShadow(dad);
            });
        case 2256:
            FlxTween.tween(dad, {y: 5000}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeIn});
        case 2304:
            camHUD.fade(FlxColor.BLACK, (Conductor.crochet/1000)*32, false);
    }
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(-75, 0, 0, 0);
    shadow.color = 0xFF706EBD;
    shadow.angle = -90;
    shadow.distance = 15;
    shadow.curZoom = 1;
    shadow.threshold = 0.1;
    shadow.antialiasAmt = 2;
    shadow.pixelPerfect = false;
    shadow.flipX = false;
    shadow.flipY = false;
}