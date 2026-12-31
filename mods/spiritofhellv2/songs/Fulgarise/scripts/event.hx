importScript("data/scripts/hud");

var canDecide:Bool = false;

function postCreate() {
    FlxG.cameras.add(camDecide = new FlxCamera(), false).bgColor = FlxColor.TRANSPARENT;
    camDecide.alpha = 0;

    add(black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    black.scrollFactor.set();
    black.zoomFactor = 0;

    add(labelTxt = new FlxText(0, 200, FlxG.width, "After all, do you really trust Boyfriend?"));
    labelTxt.setFormat(Paths.font("HUD.ttf"), 24, FlxColor.WHITE, "center");
    labelTxt.camera = camDecide;

    add(bfIcon = new HealthIcon("ebf"));
    bfIcon.camera = camDecide;
    bfIcon.screenCenter();
    bfIcon.y -= 40;

    add(yesTxt = new FlxText(500, 400, 0, "YES"));
    yesTxt.setFormat(Paths.font("HUD.ttf"), 34, FlxColor.WHITE, "center");
    yesTxt.camera = camDecide;

    add(noTxt = new FlxText(0, 400, 0, "NO"));
    noTxt.setFormat(Paths.font("HUD.ttf"), 34, FlxColor.WHITE, "center");
    noTxt.camera = camDecide;
    noTxt.x = FlxG.width-noTxt.width-500;

    camGameZoomLerp = 0;
    FlxG.camera.followLerp = 0;

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;
}

function postUpdate(elapsed) {
    if (canDecide) {
        for (e in [yesTxt, noTxt]) {
            if (mouseOverlaps(e, camDecide)) {
                e.color = FlxColor.YELLOW;
                if (FlxG.mouse.justPressed) {
                    canDecide = false;
                    switch (e) {
                        case yesTxt: health = -999;
                        case noTxt:
                            noTxt.color = FlxColor.RED;
                            FlxTween.tween(yesTxt, {alpha: 0}, 0.5);
                    }
                }
            } else e.color = FlxColor.WHITE;
        }
    }
}

function stepHit(curStep) {
    switch(curStep) {
        case 0:
            camGame.scroll.x = -675;
            camGame.zoom = 0.8;
            FlxTween.tween(black, {alpha: 0}, (Conductor.crochet/1000)*16);
            FlxTween.tween(camGame, {"scroll.y": 750, zoom: 0.3}, (Conductor.crochet/1000)*16, {ease: FlxEase.cubeInOut});
        case 64:
            camGameZoomLerp = 0.05;
            camZooming = true;
            FlxG.camera.follow(camFollow, false, 0.05);
        case 832:
            canDecide = true;
            camHUD.alpha = 0;
            black.alpha = camDecide.alpha = 1;
            camDecide.flash(FlxColor.WHITE, 0.5);
        case 856:
            FlxTween.tween(camHUD, {alpha: 1}, 0.5);
        case 864:
            if (canDecide) canDecide = false;
            camHUD.alpha = 1;
            black.alpha = camDecide.alpha = 0;
            camHUD.flash(FlxColor.WHITE, 0.5);
            stage.stageSprites["blacksonk"].alpha = 1;
        case 1136:
            camGameZoomLerp = 0;
            FlxG.camera.followLerp = 0;
            FlxTween.tween(camGame, {"scroll.y": -500, zoom: defaultCamZoom}, (Conductor.crochet/1000)*12, {ease: FlxEase.cubeIn});
            FlxTween.tween(black, {alpha: 1}, (Conductor.crochet/1000)*12);
            FlxTween.tween(camHUD, {alpha: 0}, 1);
    }
}

function mouseOverlaps(object:FlxObject, ?Camera:FlxCamera):Bool{
    var result:Bool = true;
    if (Camera == null) Camera = FlxG.camera;
    if (object != null) result = object.overlapsPoint(FlxG.mouse.getPositionInCameraView(Camera), true, Camera);
    else return false;
    return result;
}