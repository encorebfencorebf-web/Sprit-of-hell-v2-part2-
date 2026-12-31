import flixel.text.FlxTextBorderStyle;
import flixel.effects.FlxFlicker;
import flixel.util.FlxGradient;

import flixel.effects.particles.FlxParticle;
import flixel.effects.particles.FlxTypedEmitter;

importScript("data/scripts/hud");

var oldBG:Array;
var newBG:Array;

function postCreate() {

    grad = FlxGradient.createGradientFlxSprite(10, 600, [FlxColor.TRANSPARENT, 0xFF724846, 0xFF5F4E4D, FlxColor.TRANSPARENT], 1, 90, true);
    grad.origin.set(0, 0);
    grad.scale.set(800, 5); // ukuran sama (8000x3000), tekstur jauh lebih kecil
    grad.x = -2600;
    grad.y = -100;
    grad.blend = 0;
    grad.alpha = 0;
    add(grad);

    oldBG = [
        stage.stageSprites["sback"],
        stage.stageSprites["swall"],
        stage.stageSprites["sground"]
    ];

    newBG = [
        stage.stageSprites["5"],
        stage.stageSprites["4"],
        stage.stageSprites["3"],
        stage.stageSprites["2"],
        stage.stageSprites["1"]
    ];

    insert(members.indexOf(boyfriend), whiteFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF));
    whiteFocus.scrollFactor.set();
    whiteFocus.zoomFactor = 0;
    whiteFocus.alpha = 0;

    add(white = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF));
    white.scrollFactor.set();
    white.zoomFactor = 0;

    add(warningImg = new FlxSprite(0, 140, Paths.image("warn")));
    warningImg.camera = camHUD;
    warningImg.scale.set(0.6, 0.6);
    warningImg.updateHitbox();
    warningImg.antialiasing = true;
    warningImg.screenCenter(FlxAxes.X);

    add(warningTxt = new FlxText(0, 0, FlxG.width, "WARNING!").setFormat(Paths.font("HUD.ttf"), 50, 0xFFFF0000, "center", FlxTextBorderStyle.OUTLINE, 0xFF970000));
    warningTxt.borderSize = 4;
    warningTxt.camera = camHUD;
    warningTxt.screenCenter(FlxAxes.Y);

    warningTxt.alpha = warningImg.alpha = 0;

    FlxFlicker.flicker(warningImg, 0, 0.1, true, true);
    FlxFlicker.flicker(warningTxt, 0, 0.1, true, true);

    camHUD.alpha = 0;
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;

}


function create(){


    emitter = new FlxTypedEmitter(250, -950);
    emitter.width = FlxG.width + 3600;

    emitter.loadParticles(Paths.image("particule"), 150, 16, false, false);
    emitter.solid = true;
    emitter.lifespan.set(8, 15);
    emitter.alpha.set(0.8, 0.8, 0.0, 0.0);
    emitter.start(false, 0.1);
    emitter.blend = 0;
    emitter.launchAngle.set(85, 95);
    emitter.scale.set(0.05, 0.05, 0.05, 0.05, 0.04, 0.04, 0.03, 0.03);
    emitter.acceleration.set(-10, 20, -20, 40, -30, 60, -40, 80);


    emitter.x = -2500;

    add(emitter);
}


function update(elapsed:Float) {
    if (!emitter.visible) return;
    emitter.forEachAlive(function(part:FlxParticle) {
        part.offset.x = Math.sin(part.age * part.acceleration.y / 35) * part.width / 8;
    });
}


function stepHit(curStep:Int) {
    switch(curStep) {
        case 0:
            camGame.scroll.set(-3000, 100);
            camGame.zoom = 1.5;
            FlxTween.tween(camGame, {"scroll.x": -1300, "scroll.y": 200, zoom: defaultCamZoom}, (Conductor.crochet/1000)*32, {ease: FlxEase.sineInOut});
        case 48:
            FlxTween.tween(white, {alpha: 0}, (Conductor.crochet/1000)*16);
        case 112:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*4);
        case 128:
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
        case 640:
            camGame.flash(FlxColor.WHITE, 0.5);
            camHUD.alpha = 0;
            whiteFocus.alpha = 1;
            dad.color = boyfriend.color = 0xFF000000;
            FlxG.camera.followLerp = 0;
            camGameZoomLerp = 0;
            camGame.scroll.set(-1300, 200);
            camGame.zoom = 0.8;
            FlxTween.tween(camGame, {zoom: defaultCamZoom}, (Conductor.crochet/1000)*32, {ease: FlxEase.sineOut});
        case 768:
            camHUD.flash(FlxColor.WHITE, 0.5);
            camHUD.alpha = 1;
            whiteFocus.alpha = 0;
            dad.color = boyfriend.color = 0xFFFFFFFF;
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
        case 1024:
            FlxG.camera.followLerp = 0;
            camGameZoomLerp = 0;
            camZooming = false;
            FlxTween.tween(camGame, {zoom: defaultCamZoom+0.2}, (Conductor.crochet/1000)*32, {ease: FlxEase.cubeInOut});
        case 1152:
            FlxTween.tween(camGame, {"scroll.x": -2000, "scroll.y": 100, zoom: defaultCamZoom+0.2}, (Conductor.crochet/1000)*31, {ease: FlxEase.cubeInOut});
        case 1264:
            warningTxt.alpha = warningImg.alpha = 1;
            warningTxt.text = "WARNING! PLAYING AS SALLY";
        case 1280:
            emitter.visible = false;

            grad.alpha = 0.8;
            warningTxt.alpha = warningImg.alpha = 0;
            for (e in oldBG) e.alpha = 0;
            for (a in newBG) a.alpha = 1;
            camHUD.flash(FlxColor.WHITE, 0.5);
            camGameZoomLerp = 0.05;
            FlxTween.tween(camGame, {"scroll.x": -1250, "scroll.y": 300}, (Conductor.crochet/1000)*4, {ease: FlxEase.cubeOut});
            strumLines.members[0].visible = false;
            for (i in 0...strumLines.members[1].members.length) strumLines.members[1].members[i].x = 100 + i * 110;
        case 1520:
            warningTxt.alpha = warningImg.alpha = 1;
            warningTxt.text = "WARNING! PLAYING AS BF";
        case 1536:
            emitter.visible = true;
            grad.alpha = 0;
            warningTxt.alpha = warningImg.alpha = 0;
            for (e in oldBG) e.alpha = 1;
            for (a in newBG) a.alpha = 0;
            camHUD.flash(FlxColor.WHITE, 0.5);
            FlxG.camera.follow(camFollow, false, 0.05);
            strumLines.members[0].visible = true;
            for (i in 0...strumLines.members[1].members.length) strumLines.members[1].members[i].x = 736 + i * 110;
        case 1792:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*8);
            FlxTween.tween(white, {alpha: 1}, (Conductor.crochet/1000)*12);
    }
}