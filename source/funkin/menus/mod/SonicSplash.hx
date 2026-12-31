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

class SonicSplash extends MusicBeatState
{
	var done:Bool = false;

	override function create()
	{
		super.create();
		SonicMenus.splashSeen = true;
		add(SonicMenus.text(0, 150, FlxG.width, 32, 'Made By...'));

		var logo = SonicMenus.sprite('menus/team-logo');
		logo.screenCenter();
		logo.alpha = 0;
		logo.scale.set(1.5, 1.5);
		add(logo);

		SonicMenus.sfx('logothing');
		FlxTween.tween(logo, {alpha: 1}, 0.4, {startDelay: 0.4});
		FlxTween.tween(logo.scale, {x: 1, y: 1}, 0.8, {startDelay: 0.4, ease: FlxEase.elasticOut});
		new FlxTimer().start(2.5, function(_) next());
	}

	function next()
	{
		if (done) return;
		done = true;
		if (FlxG.save.data.sonicFlashChecked == null) FlxG.switchState(new SonicFlashing());
		else FlxG.switchState(new SonicMainMenu());
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (controls.ACCEPT || FlxG.mouse.justPressed) next();
	}
}
