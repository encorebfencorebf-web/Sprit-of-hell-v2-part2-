import flixel.util.FlxGradient;

var t:CustomShader = new CustomShader('cine');

function create() camGame.addShader(t);

function postCreate() {
    var gradient = FlxGradient.createGradientFlxSprite(1, 600, [FlxColor.TRANSPARENT, 0xFFFF8E00, 0xFFFFF889], 1, 90, true);
    gradient.scale.set(9500, 5);
    gradient.updateHitbox();
    gradient.x -= 4500;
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
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;
}

function stepHit(curStep) {
    switch(curStep) {
        case 0:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, (Conductor.crochet/1000)*4);
            camGame.scroll.set(-600, 100);
            camGame.zoom = 1.5;
            FlxTween.tween(camGame, {"scroll.x": -600, "scroll.y": -300, zoom: defaultCamZoom}, (Conductor.crochet/1000)*15, {ease: FlxEase.sineInOut});
        case 35:
            FlxTween.tween(stage.stageSprites["ground"], {alpha: 1}, (Conductor.crochet/1000)*3);
        case 64:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*2);
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
        case 1158:
            stage.stageSprites["black"].alpha = 1;
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*2);
    }
}