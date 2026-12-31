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

/** Dasar semua stage mod. Posisi karakter tetap dari XML stage. **/
class ModStage extends flixel.FlxBasic
{
	var game:PlayState;
	var time:Float = 0;

	public static function make(game:PlayState):ModStage
	{
		return switch (PlayState.SONG.stage)
		{
			case 'hills': new HillsStage(game);
			case 'city': new CityStage(game);
			case 'mountains': new MountainsStage(game);
			case 'sunkystage', 'sunky-stage': new SunkyStage(game);
			case 'holderland': new HolderStage(game);
			default: null;
		}
	}

	public function new(game:PlayState)
	{
		super();
		this.game = game;
		create();
	}

	function create() {}

	public function beat(curBeat:Int) {}

	public function psychEvent(params:Array<Dynamic>) {}

	// teks 'In-Script Event | toggle | X' -> X
	function toggleName(params:Array<Dynamic>):String
	{
		if (params.length < 3 || params[0] != 'In-Script Event' || StringTools.trim(Std.string(params[1])) != 'toggle') return null;
		return StringTools.trim(Std.string(params[2]));
	}

	function behindChars(spr:FlxSprite)
	{
		var at = game.members.length;
		for (c in [game.gf, game.dad, game.boyfriend])
		{
			if (c == null) continue;
			var i = game.members.indexOf(c);
			if (i >= 0 && i < at) at = i;
		}
		game.insert(at, spr);
	}

	function animated(x:Float, y:Float, path:String, prefix:String, loop:Bool = true):FlxSprite
	{
		var s = new FlxSprite(x, y);
		s.frames = Paths.getSparrowAtlas(path);
		s.animation.addByPrefix('idle', prefix, 24, loop);
		s.animation.play('idle');
		return s;
	}

	function heatShader():CustomShader
	{
		if (!Options.gameplayShaders || Options.lowMemoryMode) return null;
		var heat = new CustomShader('heatShader');
		heat.hset('pSize', [0.0, 0.0]);
		game.camGame.addShader(heat);
		game.camHUD.addShader(heat);
		return heat;
	}

	function outlineShader(color:FlxColor, size:Float):CustomShader
	{
		var s = new CustomShader('outline');
		s.hset('dist', size);
		s.hset('outlineColor', [color.redFloat, color.greenFloat, color.blueFloat]);
		return s;
	}
}
