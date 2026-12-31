import flixel.util.FlxGradient;
var hud = importScript("data/scripts/hud");

function postCreate() {

    camHUD.alpha = 0;
    FlxG.camera.followLerp = 0;
    camGameZoomLerp = 0;
}

function stepHit(curStep:Int) {
    switch(curStep){
        case 10:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, 3, {ease: FlxEase.linear});
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*5);
            FlxTween.tween(FlxG.camera, {"zoom":0.33}, 6, {type:  FlxTween.ONESHOOT, ease: FlxEase.quadInOut, onComplete:()->{
                defaultCamZoom = 0.5;
            }});
        case 64:
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;

        case 1664:
            for (oldBG in [stage.stageSprites["freedomground"]])
                oldBG.kill();

        case 2051:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 1}, 4, {ease: FlxEase.linear});
    }
}