var t = new CustomShader('cine');
var t2 = new CustomShader('pano');
var t2 = new CustomShader('pano');
var lol = false;

function create(){
    camGame.addShader(t2);
    camGame.addShader(t);
}

function postCreate(){
    //FlxG.camera.zoom = 0.8;
    camGame.scroll.set(1700, -200);

    FlxG.camera.followLerp = 0;
    


}

function onCameraMove(){
    if (curCameraTarget == 1){
        if (!lol){
            lol = true;
            defaultCamZoom = 0.5; 
        }
    }
    if (curCameraTarget == 0){
        if (lol){
            lol = false;
            defaultCamZoom = 0.7; 
        }
    }
}

function tweenShitAlpha(object,alpha, time){
    FlxTween.tween(stage.stageSprites[object], {alpha:alpha}, time);
}


function stepHit(){
    switch(curStep){
        case 1:
            //FlxTween.tween(FlxG.camera, {zoom: defaultCamZoom * 1}, 10, {ease: FlxEase.quadInOut});
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, 3, {ease: FlxEase.linear});
            FlxTween.tween(FlxG.camera.scroll, {y: 1400}, 7, {type:  FlxTween.ONESHOOT, ease: FlxEase.quadInOut});

       case 63: 
            lol = true;
            FlxG.camera.follow(camFollow, null, 0.04);
        } 
    }  