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

class CityStage extends ModStage
{
	static final PATH = 'stages/city/';
	static inline var SIZE:Float = 2; // gambar mod setengah ukuran

	var background:FlxSprite;
	var signs:FlxSprite;
	var puffs:FlxSprite;
	var floorSpr:FlxSprite;
	var clonesBack:FlxSprite;
	var clonesFront:FlxSprite;
	var outlined:Bool = false;
	var list:Array<FlxSprite> = [];

	function layer(img:String, scroll:Float):FlxSprite
	{
		var s = new FlxSprite(img == 'floor' ? -1330 : -1340, -615).loadGraphic(Paths.image(PATH + img));
		s.scale.set(SIZE, SIZE);
		s.updateHitbox();
		s.scrollFactor.set(scroll, scroll);
		behindChars(s);
		return s;
	}

	function clones(img:String, x:Float, y:Float):FlxSprite
	{
		var s = animated(x, y, PATH + img, 'IDLE', false);
		s.scale.set(SIZE, SIZE);
		s.updateHitbox();
		s.visible = false;
		return s;
	}

	override function create()
	{
		background = layer('back', 0.5);
		signs = layer('haiyus', 0.75);
		puffs = layer('puff', 0.9);
		floorSpr = layer('floor', 1);

		behindChars(clonesBack = clones('haiyuclones', -1340, -615));
		clonesFront = clones('haiyuclones2', -650, -140); // kanan +720, bawah +460
		clonesFront.scrollFactor.set(1.25, 1.25);
		clonesFront.scale.set(0.65 * SIZE, 0.65 * SIZE);
		clonesFront.updateHitbox();
		game.add(clonesFront);
	}

	override public function beat(curBeat:Int)
	{
		if (curBeat % 2 == 0) clonesBack.animation.play('idle', true);
		if (curBeat % 3 == 0) clonesFront.animation.play('idle', true);
	}

	function outline(spr:FlxSprite, color:FlxColor, size:Float)
	{
		if (spr == null) return;
		if (Options.gameplayShaders)
		{
			spr.shader = outlineShader(color, size);
			spr.color = 0xFF000000;
		}
		else spr.color = color;
		list.push(spr);
	}

	function toggleOutline()
	{
		outlined = !outlined;
		if (game.gf != null) game.gf.visible = !outlined;

		if (!outlined)
		{
			for (spr in list)
			{
				spr.shader = null;
				spr.color = 0xFFFFFFFF;
			}
			list = [];
			game.scoreTxt.color = 0xFFFFFFFF;
			game.scoreTxt.borderColor = 0xFF000000;
			return;
		}

		var dad = game.dad;
		var bf = game.boyfriend;
		outline(dad, dad.iconColor != null ? dad.iconColor : 0xFFFFFFFF, 9);
		outline(bf, bf.iconColor != null ? bf.iconColor : 0xFFFFFFFF, 6);
		outline(background, 0xFF14165F, 12);
		outline(signs, 0xFF0F102E, 14);
		outline(puffs, 0xFF363378, 12);
		outline(floorSpr, 0xFF3F3375, 10);
		outline(clonesBack, 0xFF6D50B5, 9);
		outline(clonesFront, 0xFF6D50B5, 14);
		game.scoreTxt.color = 0xFF000000;
		game.scoreTxt.borderColor = 0xFF363378;
	}

	override public function psychEvent(params:Array<Dynamic>)
	{
		switch (toggleName(params))
		{
			case 'outliners': toggleOutline();
			case 'goons1': clonesBack.visible = true;
			case 'goons2': clonesFront.visible = true;
		}
	}
}
