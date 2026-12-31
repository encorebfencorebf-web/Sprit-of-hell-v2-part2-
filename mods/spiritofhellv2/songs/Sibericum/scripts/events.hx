import flixel.text.FlxTextBorderStyle;
import flixel.effects.FlxFlicker;
import flixel.util.FlxGradient;

import flixel.effects.particles.FlxParticle;
import flixel.effects.particles.FlxTypedEmitter;

importScript("data/scripts/hud");

function postCreate() {

    insert(members.indexOf(boyfriend), blackFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    blackFocus.scrollFactor.set();
    blackFocus.zoomFactor = 0;
    blackFocus.alpha = 0;

    add(white = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF));
    white.scrollFactor.set();
    white.zoomFactor = 0;

    insert(members.indexOf(boyfriend), whiteFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF));
    whiteFocus.scrollFactor.set();
    whiteFocus.zoomFactor = 0;
    whiteFocus.alpha = 0;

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
    emitter.scale.set(0.12, 0.12, 0.12, 0.12, 0.08, 0.08, 0.08, 0.04);
    emitter.acceleration.set(-10, 20, -20, 40, -30, 60, -40, 80);


    emitter.x = -3000;
    emitter.y = -1200;
    emitter.width = FlxG.width + 5600;

    add(emitter);
}

function update(elapsed:Float) {
    if (!emitter.visible) return;
    emitter.forEachAlive(function(part:FlxParticle) {
        part.offset.x = Math.sin(part.age * part.acceleration.y / 35) * part.width / 5;
    });
}

function stepHit(curStep) {
    switch (curStep) {
        case 17:
            camGame.scroll.set(-3000, 100);
            camGame.zoom = 1.5;
            FlxTween.tween(camGame, {"scroll.x": -900, "scroll.y": 200, zoom: defaultCamZoom}, (Conductor.crochet/1000)*35, {ease: FlxEase.sineInOut});
        case 28:
            FlxTween.tween(white, {alpha: 0}, (Conductor.crochet/1000)*16);
        case 160:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*4);
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
        case 544:
            whiteFocus.alpha = 1;
            dad.color = 0xFFF3D1B1;
            boyfriend.color = 0xFFFCE8B9;
        case 672:
            whiteFocus.alpha = 0;
            dad.color = boyfriend.color = 0xFFFFFFFF;
        case 800:
            FlxTween.tween(blackFocus, {alpha: 0.8}, (Conductor.crochet/1000)*5);
            dad.alpha = 0;
        case 1072:
            FlxTween.tween(blackFocus, {alpha: 0}, 1);
            dad.alpha = 1;
        case 1327:
            FlxG.camera.followLerp = 0;
            camGameZoomLerp = 0;
        case 1376:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*6);

    }
}