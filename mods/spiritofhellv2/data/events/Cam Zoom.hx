import funkin.game.Character;

function onEvent(eventEvent) {
    if (eventEvent.event.name == "Cam Zoom") {
        var ease = eventEvent.event.params[0];
        var in = eventEvent.event.params[1];
        var time = eventEvent.event.params[2];
        var zoom2 = eventEvent.event.params[3];
        FlxTween.cancelTweensOf(FlxG.camera);
        FlxTween.tween(FlxG.camera, {zoom: zoom2}, time, {ease: CoolUtil.flxeaseFromString(ease, in), onComplete: ()-> {
            defaultCamZoom = zoom2;
        }});
    }
}