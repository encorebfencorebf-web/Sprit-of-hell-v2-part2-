import funkin.game.Character;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxTextFormatMarkerPair;
import flixel.text.FlxTextFormat;
import openfl.geom.ColorTransform;

var fond:FlxSprite;
function postCreate(){
    for (event in PlayState.SONG.events){

        if(event.name == "soh effect"){
            var bgcol = event.params[3];
            fond = new FlxSprite();
            fond.makeGraphic(FlxG.width+2000, FlxG.height+2000, FlxColor.bgcol);
            fond.screenCenter();
            fond.scrollFactor.set();
            if (gf != null)
                insert(members.indexOf(gf), fond);
            else
                insert(members.indexOf(dad), fond);
            fond.alpha = 0;
            } 
        }
}
function onEvent(eventEvent) {
    if (eventEvent.event.name == "soh effect") {
        var enable = eventEvent.event.params[0];
        var bfcol = eventEvent.event.params[1];
        var dadcol = eventEvent.event.params[2];
        var gfcol = eventEvent.event.params[4];
        var bgcol = eventEvent.event.params[3];

        if (enable){
            FlxG.camera.flash(FlxColor.WHITE, 0.7);
            fond.alpha = 1;
            fond.color = bgcol;
            boyfriend.colorTransform.color = bfcol;
            dad.colorTransform.color = dadcol;
            if (gf != null)
                gf.colorTransform.color = gfcol;
        }
        else if (!enable){
            FlxG.camera.flash(FlxColor.WHITE, 0.7);
            fond.alpha = 0;
            fond.color = bgcol;
            dad.colorTransform = new ColorTransform();
            boyfriend.colorTransform = new ColorTransform();
            if (gf != null)
                gf.colorTransform = new ColorTransform();
        }
    }
}7