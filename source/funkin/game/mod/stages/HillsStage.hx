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

class HillsStage extends ModStage
{
	static final PATH = 'stages/hills/';

	var fire1:FlxSprite;
	var fire2:FlxSprite;
	var evilMessage:FlxSprite;
	var background:FlxSprite;
	var frontground:FlxSprite;
	var heat:CustomShader = null;
	var heatPoint = {x: 0.0, y: 0.0};
	var evil:Bool = false;
	var fireY:Float = 0;

	function makeFire(scroll:Float):FlxSprite
	{
		var f = animated(-675, -300, PATH + 'fire', 'FIRE');
		f.scrollFactor.set(scroll, scroll);
		if (background != null)
		{
			// selebar background, menempel di bawah
			f.setGraphicSize(Std.int(background.width));
			f.updateHitbox();
			f.setPosition(background.x, background.y + background.height - f.height);
		}
		f.blend = BlendMode.ADD;
		f.alpha = 0.0001;
		return f;
	}

	function swap(spr:FlxSprite, image:String)
	{
		if (spr == null) return;
		spr.loadGraphic(Paths.image(PATH + 'bloodmoon_' + image));
		spr.y = evil ? -311 : -300;
	}

	override function create()
	{
		background = game.stage.getSprite('background');
		frontground = game.stage.getSprite('frontground');

		fire1 = makeFire(0.8);
		fireY = fire1.y;
		fire1.y += fire1.height;
		if (frontground != null) game.insert(game.members.indexOf(frontground), fire1);
		else behindChars(fire1);
		game.add(fire2 = makeFire(1));

		// kamera sendiri, tetap tampil walau camGame dan camHUD dimatikan
		var textCam = new FlxCamera();
		textCam.bgColor = 0x00000000;
		FlxG.cameras.add(textCam, false);
		evilMessage = animated(0, -50, PATH + 'text', 'IDLE');
		evilMessage.cameras = [textCam];
		evilMessage.visible = false;
		game.add(evilMessage);

		heat = heatShader();
	}

	override function update(elapsed:Float)
	{
		time += elapsed;
		if (heat == null) return;
		heat.hset('iTime', time);
		heat.hset('pSize', [heatPoint.x, heatPoint.y]);
	}

	override public function psychEvent(params:Array<Dynamic>)
	{
		switch (toggleName(params))
		{
			case 'hills':
				evil = !evil;
				var name = evil ? 'real' : 'fake';
				swap(background, name + '_bg');
				swap(frontground, name + '_fg');
			case 'cut':
				evilMessage.visible = !evilMessage.visible;
			case 'frontFire':
				fire2.alpha = 0.5;
				FlxTween.tween(heatPoint, {x: 0.75, y: 0.75}, 5, {ease: FlxEase.sineInOut});
				FlxTween.tween(fire1, {y: fireY, alpha: 0.8}, 6, {startDelay: 0.2, ease: FlxEase.smootherStepInOut});
		}
	}
}
