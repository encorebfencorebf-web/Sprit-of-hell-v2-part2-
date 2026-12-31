import funkin.game.Character;
var canTP = false;
var curCar = boyfriend;
function onEvent(eventEvent) {
    if (eventEvent.event.name == "camTP") {
        var tp = eventEvent.event.params[0];
        var x = eventEvent.event.params[1];
        var y = eventEvent.event.params[2];
        if (tp){
            FlxG.camera.followLerp = 0;
            canTP = true;
            FlxG.camera.scroll.x= x;
            FlxG.camera.scroll.y= y;
        }
        else{
            canTP = false;
            FlxG.camera.follow(camFollow, null, 0.03);
        }
    }
}


function onCameraMove(){
    if (curCameraTarget == 0){
        curCar= "dad";
    }
    if (curCameraTarget == 1){
        curCar= "boyfriend";
    }

    if (curCameraTarget == 2){
        curCar= "gf";
    }
}