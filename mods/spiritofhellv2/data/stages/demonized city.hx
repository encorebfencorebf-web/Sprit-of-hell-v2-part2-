import flixel.util.FlxAxes;
import flixel.addons.display.FlxBackdrop;
import flixel.FlxSprite;

var d = new CustomShader('ntscc');

function postCreate(){


        camGame.addShader(d);
        camHUD.addShader(d);
}