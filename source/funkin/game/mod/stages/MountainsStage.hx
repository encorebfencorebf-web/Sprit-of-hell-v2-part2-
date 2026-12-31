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

class MountainsStage extends ModStage
{
	static final PATH = 'stages/mountains/';

	var background:FlxSprite;
	var eyrees:FlxSprite;
	var ground:FlxSprite;
	var blood:FlxSprite;
	var fire1:FlxSprite;
	var fire2:FlxSprite;
	var vignette:FlxSprite;
	var boil:CustomShader = null;
	var heat:CustomShader = null;
	var dadOutline:CustomShader = null;
	var heatPoint = {x: 0.0, y: 0.0};
	var dark:Bool = false;
	var lights2:Bool = false;
	var flashing:Bool = false;
	var drain:Bool = false;
	var drainTimer:FlxTimer = null;
	var zoomAdd:Float = 0;
	var fireY:Float = 0;

	function image(img:String, x:Float, y:Float, scroll:Float):FlxSprite
	{
		var s = new FlxSprite().loadGraphic(Paths.image(PATH + img));
		s.scale.set(2, 2);
		s.updateHitbox();
		s.setPosition(x, y);
		s.scrollFactor.set(scroll, scroll);
		return s;
	}

	function makeFire(y:Float, scroll:Float):FlxSprite
	{
		var f = animated(-2700, y, 'stages/hills/fire', 'FIRE');
		f.setGraphicSize(Std.int(background.width));
		f.updateHitbox();
		f.y = background.y + background.height - f.height;
		f.scrollFactor.set(scroll, scroll);
		f.blend = BlendMode.ADD;
		f.alpha = 0.0001;
		return f;
	}

	override function create()
	{
		behindChars(background = image('background', -2600, -1800, 0.4));
		fire1 = makeFire(-1800, 0.8);
		fireY = fire1.y;
		fire1.y += fire1.height;
		behindChars(fire1);
		behindChars(eyrees = image('eyrees', -2700, -1800, 1.2));
		behindChars(ground = image('ground', -2700, -300, 1));
		blood = animated(-2700, -1800, PATH + 'blooooddd', 'IDLE');
		blood.scale.set(3, 3);
		blood.updateHitbox();
		blood.setPosition(-3400, -2260);
		behindChars(blood);
		game.add(fire2 = makeFire(-1600, 1));

		vignette = new FlxSprite().loadGraphic(Paths.image(PATH + 'redVignette'));
		vignette.cameras = [game.camHUD];
		vignette.alpha = 0.0001;
		game.insert(0, vignette);

		if (Options.gameplayShaders)
		{
			dadOutline = outlineShader(0xFFFFFFFF, 7);
			boil = new CustomShader('boiling');
			boil.hset('uInterval', 0.3);
			boil.hset('uStrength', 0.0025);
			eyrees.shader = boil;
			heat = heatShader();
		}

		toggleLight();
		drainTimer = new FlxTimer().start(0.8, function(_) {
			if (drain && game.health > 0.25) game.health = Math.max(0.25, game.health - 0.001);
		}, 0);
	}

	override function update(elapsed:Float)
	{
		time += elapsed;
		if (boil != null) boil.hset('iTime', time);
		if (heat != null)
		{
			heat.hset('iTime', time);
			heat.hset('pSize', [heatPoint.x, heatPoint.y]);
		}

		var extra = game.curCameraTarget == 0 ? 0 : 0.2;
		if (extra != zoomAdd)
		{
			game.defaultCamZoom += extra - zoomAdd;
			zoomAdd = extra;
		}
	}

	function silhouette(spr:FlxSprite, on:Bool)
	{
		if (spr == null) return;
		if (on) spr.setColorTransform(0, 0, 0, 1, 255, 255, 255, 0);
		else spr.setColorTransform();
	}

	function shadowDad(on:Bool)
	{
		game.dad.shader = on ? dadOutline : null;
		game.dad.color = on ? 0xFF000000 : 0xFFFFFFFF;
	}

	function toggleLight()
	{
		dark = !dark;
		background.color = dark ? 0xFF000000 : 0xFFFFFFFF;
		for (s in [eyrees, ground, blood]) s.visible = !dark;
		silhouette(game.gf, dark);
		silhouette(game.boyfriend, dark);
		shadowDad(dark);
	}

	override public function psychEvent(params:Array<Dynamic>)
	{
		if (params[0] == 'Set Cam Zoom') zoomAdd = 0;
		switch (toggleName(params))
		{
			case 'lights':
				toggleLight();
			case 'lights2':
				lights2 = !lights2;
				shadowDad(lights2);
				for (s in [background, eyrees, ground, blood]) s.visible = !lights2;
				if (game.gf != null) game.gf.visible = !lights2;
				game.boyfriend.visible = !lights2;
			case 'fire':
				if (fire2.alpha <= 0.1)
				{
					fire2.alpha = 0.25;
					fire1.y = fireY + fire1.height;
					FlxTween.tween(heatPoint, {x: 0.3, y: 0.3}, 5, {ease: FlxEase.sineInOut});
					FlxTween.tween(fire1, {y: fireY, alpha: 0.5}, 6, {startDelay: 0.2, ease: FlxEase.smootherStepInOut});
				}
				else
				{
					FlxTween.cancelTweensOf(fire1);
					fire1.alpha = 0.0001;
					fire2.alpha = 0.0001;
					FlxTween.tween(heatPoint, {x: 0.0, y: 0.0}, 1);
				}
			case 'redFlash':
				flashing = !flashing;
				FlxTween.cancelTweensOf(vignette);
				if (flashing) FlxTween.tween(vignette, {alpha: 0.75}, 2.4, {ease: FlxEase.quadInOut, type: PINGPONG});
				else FlxTween.tween(vignette, {alpha: 0.0001}, 2, {ease: FlxEase.quadInOut});
			case 'deadlyDrain', 'deadlydrain':
				drain = !drain;
			case 'shakeCam', 'shakecam':
				game.camGame.shake(0.001, 999999);
				game.camHUD.shake(0.0013, 999999);
			case 'shakeCamStop', 'shakecamstop':
				game.camGame.stopFX();
				game.camHUD.stopFX();
		}
	}

	override public function destroy()
	{
		if (drainTimer != null) drainTimer.cancel();
		super.destroy();
	}
}
