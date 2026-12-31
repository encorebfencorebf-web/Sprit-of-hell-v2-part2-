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

class SunkyStage extends ModStage
{
	static final PATH = 'stages/sunky-stage/';
	static inline var TINGGI:Float = -120; // makin kecil (minus) makin ke atas

	var trail:FlxTrail = null;
	var baseX:Float = 0;
	var baseY:Float = 0;

	override function create()
	{
		var wall = new FlxSprite(-900, -375).loadGraphic(Paths.image(PATH + 'wall'));
		wall.scrollFactor.set(0.9, 0.9);
		behindChars(wall);

		var ground = new FlxSprite(-900, -375).loadGraphic(Paths.image(PATH + 'ground'));
		behindChars(ground);

		var friends = new FlxSprite(ground.x + 935, ground.y + 740).loadGraphic(Paths.image(PATH + 'sunkfriends'), true, 1077, 351);
		friends.animation.add('idle', [0, 1], 3, true);
		friends.animation.play('idle');
		behindChars(friends);

		// lebar frame dihitung dari gambarnya, lalu dibesarkan ke ukuran asli
		var sheet = Paths.image(PATH + 'speakercrowd');
		var crowd = new FlxSprite(-900, 0).loadGraphic(sheet);
		var frameW = Std.int(crowd.graphic.width / 2);
		crowd.loadGraphic(sheet, true, frameW, crowd.graphic.height);
		crowd.setGraphicSize(2893);
		crowd.updateHitbox();
		crowd.animation.add('idle', [0, 1], 4, true);
		crowd.animation.play('idle');
		crowd.scrollFactor.set(1.2, 1.2);
		crowd.y = ground.y + ground.height - crowd.height - 50;
		game.add(crowd);

		baseX = game.dad.x;
		baseY = game.dad.y;
	}

	override function update(elapsed:Float)
	{
		time += elapsed;
		var dad = game.dad;
		var sunk = dad.curCharacter == 'sunkarona';

		if (sunk && trail == null)
		{
			trail = new FlxTrail(dad, null, Options.lowMemoryMode ? 4 : 12, 3, 0.6);
			game.insert(game.members.indexOf(dad), trail);
			for (i in 0...trail.members.length)
				trail.members[i].color = FlxColor.fromHSB(i / trail.members.length * 360, 1, 1);
		}
		if (trail != null) trail.visible = sunk;
		if (sunk)
		{
			dad.x = baseX + Math.sin(time * 2) * 90;
			dad.y = baseY + TINGGI + Math.sin(time) * 90;
		}
	}
}
