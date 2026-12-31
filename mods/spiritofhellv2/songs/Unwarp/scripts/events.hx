importScript("data/scripts/unwarp");

function postCreate() {

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;

    insert(members.indexOf(boyfriend), whiteFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF));
    whiteFocus.scrollFactor.set();
    whiteFocus.zoomFactor = 0;
    whiteFocus.alpha = 0;

    camHUD.alpha = 0;
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;

    dad.alpha = 1;
    boyfriend.alpha = 1;
}

function stepHit(curStep) {
    switch (curStep) {
        case 0:
            camGame.scroll.set(-800, 100);
            camGame.zoom = 1.5;
            FlxTween.tween(camGame, {"scroll.x": -400, "scroll.y": -200, zoom: 0.24}, (Conductor.crochet/1000)*13, {ease: FlxEase.sineInOut});
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 55:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*4);
        case 65:
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
        case 256:
            whiteFocus.alpha = 1;
        case 512:
            whiteFocus.alpha = 0;
        case 1024:
            dad.alpha = 0;
            FlxG.camera.followLerp = 0;
            camGameZoomLerp = 0;
            for (oldBG in [stage.stageSprites["vent"], stage.stageSprites["neige"], stage.stageSprites["snowground"], stage.stageSprites["smoke"], stage.stageSprites["snowip"], stage.stageSprites["snowbgg"], stage.stageSprites["snowbg"]])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["blacko"]])
                newBG.alpha = 1;
        case 1250:
            FlxTween.tween(boyfriend, {alpha: 0}, (Conductor.crochet/1000)*6);
        case 1280:
            dad.alpha = 1;
            boyfriend.alpha = 0;
            camGameZoomLerp = 0.05;
            for (oldBG in [stage.stageSprites["blacko"]])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["neige"], stage.stageSprites["gound"], stage.stageSprites["fag"], stage.stageSprites["front building 6"], stage.stageSprites["front building 5"], stage.stageSprites["front building 4"], stage.stageSprites["front building 3"], stage.stageSprites["front building 2"], stage.stageSprites["front building 1"], stage.stageSprites["far ground buildings"], stage.stageSprites["clouds"], stage.stageSprites["sky"]])
                newBG.alpha = 1;
        case 1572:
            camGameZoomLerp = 0;
        case 1744:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 1}, (Conductor.crochet/1000)*12);
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*8);

    }
}