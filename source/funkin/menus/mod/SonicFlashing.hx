package funkin.menus.mod;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.display.FlxBackdrop;
import flixel.effects.FlxFlicker;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxAxes;
import flixel.util.FlxTimer;
import funkin.backend.assets.Paths;
import funkin.options.Options;
import openfl.utils.Assets;

class SonicFlashing extends MusicBeatState
{
	var done:Bool = false;

	override function create()
	{
		super.create();
		var t = SonicMenus.text(0, 0, FlxG.width, 32, 'Hey, watch out!\n\nThis mod contains some flashing lights!\n\nENTER / tap: disable them\nBACK: ignore');
		t.screenCenter();
		add(t);
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		var off = controls.ACCEPT || FlxG.mouse.justPressed;
		if (done || !(off || controls.BACK)) return;
		done = true;
		Options.flashingMenu = !off;
		Options.save();
		FlxG.save.data.sonicFlashChecked = true;
		FlxG.save.flush();
		FlxG.switchState(new SonicMainMenu());
	}
}
