package funkin.game.mod.stages;

import flixel.FlxCamera;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.effects.FlxTrail;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import funkin.backend.assets.Paths;
import funkin.backend.shaders.CustomShader;
import funkin.options.Options;
import funkin.game.PlayState;
import openfl.display.BlendMode;

class HolderStage extends ModStage
{
	override function create()
	{
		var bg = new FlxSprite(-1000, -400).loadGraphic(Paths.image('placeholder.exe'));
		bg.scrollFactor.set();
		bg.scale.set(9, 5);
		bg.updateHitbox();
		game.insert(0, bg);
	}
}
