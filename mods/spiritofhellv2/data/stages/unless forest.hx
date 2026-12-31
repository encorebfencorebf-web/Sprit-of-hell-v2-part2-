import flixel.util.FlxGradient;

var startY:Int = -400;
var floatAngle:Float = 0;
var floatSpeed:Float = 0.005;
var floatAmplitude:Float = 60;

var bnw:CustomShader = new CustomShader("80s");

var greenhill:Array;
var unlessforest:Array;

function postCreate() {
    dad.alpha = 0;
    camHUD.alpha = 0;
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;

    greenhill = [
        stage.stageSprites["gback"],
        stage.stageSprites["water"],
        stage.stageSprites["gwall"],
        stage.stageSprites["oground"],
        stage.stageSprites["flowers"]
    ];
    unlessforest = [
        stage.stageSprites["black tree"],
        stage.stageSprites["blacks trees"],
        stage.stageSprites["b tree"],
        stage.stageSprites["trees"],
        stage.stageSprites["tree ground"],
        stage.stageSprites["plant_2"],
        stage.stageSprites["plant_1"],
        stage.stageSprites["plants"],
        stage.stageSprites["tree"],
        stage.stageSprites["blacksonk"]
    ];

    for (i in greenhill) {
        i.alpha = 0;
        i.shader = bnw;
    }

    add(illu1 = new FunkinSprite(500, 0, Paths.image("stages/forest/sonic_and_tree")));
    illu1.scrollFactor.set();
    illu1.zoomFactor = 0;
    illu1.scale.set(0.8, 0.8);
    illu1.updateHitbox();
    illu1.antialiasing = true;
    illu1.alpha = 0;

    add(illu2 = new FunkinSprite(0, -150, Paths.image("stages/forest/sonic_and_exeller")));
    illu2.scrollFactor.set();
    illu2.zoomFactor = 0;
    illu2.alpha = 0;

    add(black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    black.scrollFactor.set();
    black.zoomFactor = 0;
}

function update(e:Float) {
    floatAngle += floatSpeed;
    boyfriend.y = startY + Math.sin(floatAngle) * floatAmplitude;
}

function stepHit(curStep) {
    switch (curStep) {
        case 0:
            camGame.zoom = 1.5;
            camGame.scroll.set(-400, -800);
            FlxTween.tween(camGame, {zoom: defaultCamZoom, "scroll.y": 200}, (Conductor.crochet/1000)*16, {ease: FlxEase.cubeOut});
            FlxTween.tween(black, {alpha: 0}, 4);
        case 64:
            FlxTween.tween(camGame, {zoom: defaultCamZoom+0.2, "scroll.x": -600, "scroll.y": 300}, (Conductor.crochet/1000)*16, {ease: FlxEase.cubeInOut});
        case 128:
            dad.alpha = 1;
            camGame.flash(FlxColor.WHITE, 0.5);
        case 150:
            FlxTween.tween(camHUD, {alpha: 1}, 0.5);
        case 160:
            FlxG.camera.follow(camFollow, null, 0.05);
            camGameZoomLerp = 0.05;
        case 672:
            camGameZoomLerp = 0;
            FlxTween.tween(camGame, {zoom: defaultCamZoom+0.25}, (Conductor.crochet/1000)*4, {ease: FlxEase.cubeOut});
            FlxTween.tween(blackFocus, {alpha: 0.75}, (Conductor.crochet/1000)*4);
        case 792:
            FlxTween.tween(camGame, {zoom: defaultCamZoom}, (Conductor.crochet/1000)*2, {ease: FlxEase.cubeIn});
            FlxTween.tween(blackFocus, {alpha: 0}, 1);
        case 800:
            camGameZoomLerp = 0.05;
            camGame.flash(FlxColor.WHITE, 0.5);
        case 928:
            camHUD.flash(FlxColor.WHITE, 0.5);
            defaultCamZoom += 0.3;
            for (i in greenhill) i.alpha = 1;
            for (e in unlessforest) e.alpha = 0;
            for (y in [barBG, dadbar, bf, cpuStrums, iconP1, iconP2]) y.visible = false;
            FlxTween.tween(illu1, {alpha: 1}, (Conductor.crochet/1000)*4);
            FlxTween.tween(illu1, {x: 0}, (Conductor.crochet/1000)*32);
        case 1040:
            FlxTween.tween(illu1, {alpha: 0}, (Conductor.crochet/1000)*4);
        case 1056:
            FlxTween.tween(illu2, {alpha: 1}, (Conductor.crochet/1000)*4);
            FlxTween.tween(illu2, {x: 500}, (Conductor.crochet/1000)*32);
        case 1168:
            FlxTween.tween(illu2, {alpha: 0}, (Conductor.crochet/1000)*4);
        case 1184:
            camHUD.flash(FlxColor.WHITE, 0.5);
            defaultCamZoom -= 0.3;
            for (i in greenhill) i.alpha = 0;
            for (e in unlessforest) e.alpha = 1;
            for (y in [barBG, dadbar, bf, cpuStrums, iconP1, iconP2]) y.visible = true;
    }
}