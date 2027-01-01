import flixel.util.FlxGradient;

var t:CustomShader = new CustomShader('cine');

function create() camGame.addShader(t);

function postCreate() {
    var gradient = FlxGradient.createGradientFlxSprite(1, 600, [FlxColor.TRANSPARENT, 0xFFFF8E00, 0xFFFFF889], 1, 90, true);
    gradient.scale.set(5500, 5);
    gradient.updateHitbox();
    gradient.x -= 800;
    gradient.y -= 700;
    gradient.alpha = 0.2;
    gradient.blend = 0;
    insert(members.indexOf(stage.stageSprites["black"]),gradient);
    
    add(grad = FlxGradient.createGradientFlxSprite(1, 2200, [FlxColor.TRANSPARENT, 0xFFFFA500, 0xFFFF0000, FlxColor.TRANSPARENT], 1, 90, true));
    grad.scale.set(5000, 1);
    grad.updateHitbox();
    grad.x = -1500;
    grad.blend = grad.alpha = 0;

    camHUD.alpha = 0;
    FlxG.camera.zoom = 1.275;
    camGame.scroll.set(600, -400);
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;
}

function stepHit(curStep) {
    switch(curStep) {
        case 0:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, 1);
            FlxTween.tween(FlxG.camera.scroll, {x: 300}, (Conductor.crochet/1000)*8-0.01, {type: FlxTween.ONESHOOT});
        case 32: 
            FlxG.camera.zoom = 1.8;
            camGame.scroll.set(700, 400);
            FlxTween.tween(FlxG.camera.scroll, {x: -100}, (Conductor.crochet/1000)*8-0.01, {type: FlxTween.ONESHOOT});
        case 64:
            grad.alpha = 0.9;
            FlxG.camera.zoom = 1;
            stage.stageSprites["fond"].alpha = 0.8;
            camGame.scroll.set(-100, 90);
            FlxTween.tween(FlxG.camera.scroll, {y: 0}, 4, {type:  FlxTween.ONESHOOT, ease: FlxEase.sineOut});
            FlxTween.tween(camHUD, {alpha: 1}, 4, {ease: FlxEase.quartOut});
            FlxG.camera.zoom = 2.3;
            FlxTween.tween(FlxG.camera, {zoom: defaultCamZoom * 1.5}, (Conductor.crochet/1000)*32-0.01, {ease: FlxEase.quadInOut});
        case 192:
            camGameZoomLerp = 0.05;
            FlxG.camera.follow(camFollow, null, camGameZoomLerp);
            FlxTween.tween(stage.stageSprites["fond"], {alpha: 0}, 2, {ease: FlxEase.linear});
        case 1094:
            grad.alpha = 0;
            FlxTween.tween(camHUD, {alpha: 0}, 1, {ease: FlxEase.quartOut});
            stage.stageSprites["black"].alpha = 1;
    }
}