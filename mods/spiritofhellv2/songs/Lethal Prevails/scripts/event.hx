import flixel.text.FlxTextBorderStyle;

importScript("data/scripts/hud");

var startY:Int = 200;
var floatAngle:Float = 0;
var floatSpeed:Float = 0.01;
var floatAmplitude:Float = 60;

function postCreate() {
    FlxG.cameras.add(camSubtitle = new FlxCamera(), false).bgColor = FlxColor.TRANSPARENT;

    add(subtitleTxt = new FlxText(0, 500, FlxG.width, null).setFormat(Paths.font("HUD.ttf"), 20, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF5C5C5C));
    subtitleTxt.borderSize = 2;
    subtitleTxt.camera = camSubtitle;

    metroBG = [
        stage.stageSprites["pipes2"],
        stage.stageSprites["red pipes"],
        stage.stageSprites["foreground"],
        stage.stageSprites["pipes"],
        stage.stageSprites["wall"],
        stage.stageSprites["thing"],
        stage.stageSprites["ground"],
        //stage.stageSprites["optional"],
        stage.stageSprites["TAILS_KEEPM"],
        stage.stageSprites["EGGMAN_MC"],
        stage.stageSprites["thing2"]
    ];

    pixelBG = [
        stage.stageSprites["background"],
        stage.stageSprites["lol"],
        stage.stageSprites["pipeslol"],
        stage.stageSprites["groundlol"],
        stage.stageSprites["eggman"],
        stage.stageSprites["tails"],
        stage.stageSprites["forepipes"]
    ];

    dad.alpha = boyfriend.alpha = camHUD.alpha = 0;
    for (e in metroBG) e.alpha = 0;

    defaultYmetal = stage.stageSprites["Metal-pixel"].y;
    stage.stageSprites["Metal-pixel"].y = -3000;
}

function update(e:Float) {
    if (curBeat >= 404) {
        floatAngle += floatSpeed;
        dad.y = startY + Math.sin(floatAngle) * floatAmplitude;
    }
}

function stepHit(curStep) {
    switch (curStep) {
        case 0:
            defaultCamZoom += 0.15;
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*8);
        case 36: FlxTween.tween(dad, {alpha: 1}, 0.5);
        case 160: FlxTween.tween(boyfriend, {alpha: 1}, 0.5);
        case 288:
            defaultCamZoom -= 0.15;
            camGame.flash(FlxColor.WHITE, 0.5);
            for (e in metroBG) e.alpha = 1;
        case 1312:
            dad.alpha = boyfriend.alpha = camHUD.alpha = 0;
            camGame.flash(FlxColor.WHITE, 0.5);
            for (e in metroBG) e.kill();
        case 1320:
            camGame.alpha = 0;
            strumLines.members[0].visible = false;
        case 1472:
            camGame.alpha = 1;
            defaultCamZoom -= 0.2;
            camGame.flash(FlxColor.WHITE, 0.5);
            subtitleTxt.text = null;
        case 1616:
            camHUD.alpha = 1;
            camHUD.flash(FlxColor.WHITE, 0.5);
            camGameZoomLerp = 0;
            defaultCamZoom += 0.2;
            camGame.zoom = defaultCamZoom;
            new FlxTimer().start(0.01, ()-> { camGameZoomLerp = 0.05; });
            boyfriend.alpha = 1;
            stage.stageSprites["black"].kill();
        case 2176:
            camGame.flash(FlxColor.WHITE, 0.5);
            for (a in pixelBG) a.kill();
            FlxTween.tween(stage.stageSprites["Metal-pixel"], {y: defaultYmetal}, (Conductor.crochet/1000)*32, {ease: FlxEase.cubeOut});
        case 3376:
            camGameZoomLerp = FlxG.camera.followLerp = 0;
            FlxTween.tween(camGame, {zoom: defaultCamZoom+0.2}, (Conductor.crochet/1000)*8, {ease: FlxEase.cubeIn});
        case 3408:
            camGame.scroll.y = -4000;
            camGame.flash(FlxColor.WHITE, 0.5);
            camHUD.alpha = 0;

        // Lyrics //
        case 1333: subtitleTxt.text = "Well well well...";
        case 1358: subtitleTxt.text = "Look at what we have here.";
        case 1388: subtitleTxt.text = "It's my old pal friends!";
        case 1420: subtitleTxt.text = "You really think I wouldn't appear?";
        case 1452:
            subtitleTxt.text = "It is time to make amends.";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1476:
            subtitleTxt.text = "Don't you know that your plan to stop me...";
            subtitleTxt.color = 0xFFFFFFFF;
            subtitleTxt.borderColor = 0xFF5C5C5C;
        case 1508: subtitleTxt.text = "...is the trap I laid out precisely?";
        case 1540: subtitleTxt.text = "Come and join me you'll meet your girlfriend";
        case 1570: subtitleTxt.text = "I'll make a game out of you.";
        case 1585:
            subtitleTxt.text = "Prepare to meet your end!";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1600: subtitleTxt.text = null;
    }

    if (curBeat >= 232 && curBeat < 264) {
        if (curStep % 4 == 0) FlxTween.tween(camHUD, {y: -25}, (Conductor.crochet/1000)*0.49, {ease: FlxEase.quadOut});
        else if (curStep % 4 == 2) FlxTween.tween(camHUD, {y: 0}, (Conductor.crochet/1000)*0.49, {ease: FlxEase.quadIn});
    }
}