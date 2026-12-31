package funkin.game.mod;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import funkin.backend.assets.Paths;
import funkin.backend.shaders.CustomShader;
import funkin.game.Character;
import funkin.game.PlayState;
import funkin.options.Options;

/** Semua event mod: kamera, flash, subtitle, animasi, ganti karakter, overlay, NTSC. **/
class ModEvents extends flixel.FlxBasic
{
	static final SLOTS = ['dad', 'boyfriend', 'girlfriend'];

	/** true selama CamTweenPlusT memegang posisi kamera. **/
	public var forcedCam:Bool = false;

	var game:PlayState;
	var flash:FlxSprite;
	var dark:FlxSprite;
	var white:FlxSprite;
	var subs:Array<FlxText> = [];
	var chars:Map<String, Character> = [];
	var chainBeats:Int = -1;
	var chainGame:Float = 0.015;
	var chainHud:Float = 0.03;
	var safeZoom:Float = 0.7;
	var ntsc:CustomShader = null;
	var ntscOn:Bool = false;

	public function new(game:PlayState)
	{
		super();
		this.game = game;

		flash = new FlxSprite(-50, -50).makeSolid(FlxG.width + 100, FlxG.height + 100, 0xFFFFFFFF);
		flash.scrollFactor.set();
		flash.cameras = [game.camHUD];
		flash.alpha = 0;
		game.insert(0, flash);

		dark = overlay(0xFF000000);
		white = overlay(0xFFFFFFFF);

		if (Options.gameplayShaders)
		{
			ntsc = new CustomShader('ntsc');
			ntsc.hset('uFrame', 20);
			ntsc.hset('uInterlace', 0.7);
			ntsc.hset('uIntensity', 0.4);
		}
		preload();
	}

	function overlay(color:FlxColor):FlxSprite
	{
		var s = new FlxSprite(-FlxG.width * 1.5, -FlxG.height * 1.5).makeSolid(FlxG.width * 4, FlxG.height * 4, color);
		s.scrollFactor.set();
		s.alpha = 0;
		game.add(s);
		return s;
	}

	// ---------- bantuan ----------
	static function str(value:Dynamic):String
		return value == null ? '' : StringTools.trim(Std.string(value));

	static function num(value:String, def:Float):Float
	{
		var n = Std.parseFloat(value == null ? '' : value);
		return Math.isNaN(n) ? def : n;
	}

	static function parts(value:String):Array<String>
		return [for (p in value.split(',')) StringTools.trim(p)];

	static function color(value:String):FlxColor
	{
		if (value == null || value == '') return 0xFFFFFFFF;
		var c = FlxColor.fromString(value);
		return c == null ? 0xFFFFFFFF : c;
	}

	static function slot(value:String):Int
	{
		return switch (value.toLowerCase())
		{
			case 'bf', 'boyfriend', '1': 1;
			case 'gf', 'girlfriend', '2': 2;
			default: 0;
		}
	}

	function charAt(i:Int):Character
	{
		var line = game.strumLines.members[i];
		return line == null ? null : line.characters[0];
	}

	// ---------- ganti karakter ----------
	function load(i:Int, name:String):Character
	{
		var key = i + ':' + name;
		var c = chars.get(key);
		if (c != null) return c;
		c = new Character(0, 0, name, charAt(i).isPlayer);
		game.stage.applyCharStuff(c, SLOTS[i], 0);
		c.visible = false;
		chars.set(key, c);
		return c;
	}

	function preload()
	{
		for (ev in PlayState.SONG.events)
		{
			if (ev.name != 'PsychEvent' || str(ev.params[0]) != 'Change Character') continue;
			var i = slot(str(ev.params[1]));
			var old = charAt(i);
			if (old == null) continue;
			chars.set(i + ':' + old.curCharacter, old);
			load(i, str(ev.params[2]));
		}
	}

	function changeCharacter(i:Int, name:String)
	{
		var old = charAt(i);
		if (old == null) return;
		var c = load(i, name);
		if (c == old) return;
		c.visible = true;
		old.visible = false;
		game.strumLines.members[i].characters[0] = c;
		c.dance();
	}

	// ---------- CamTweenPlusT ----------
	static function calc(value:String):Float
	{
		var nums:Array<Float> = [];
		var ops:Array<String> = [];
		var cur = '';
		value = StringTools.replace(value, ' ', '');
		for (i in 0...value.length)
		{
			var c = value.charAt(i);
			if (i > 0 && cur != '' && (c == '+' || c == '-' || c == '*' || c == '/'))
			{
				nums.push(Std.parseFloat(cur));
				ops.push(c);
				cur = '';
			}
			else cur += c;
		}
		nums.push(Std.parseFloat(cur));
		var r = nums[0];
		for (i in 0...ops.length)
		{
			var n = nums[i + 1];
			switch (ops[i])
			{
				case '+': r += n;
				case '-': r -= n;
				case '*': r *= n;
				default: r /= n;
			}
		}
		return r;
	}

	static function ease(name:String):Float->Float
	{
		return switch (name)
		{
			case 'smootherStepInOut', 'smootherStepInout': FlxEase.smootherStepInOut;
			case 'quadIn': FlxEase.quadIn;
			case 'quadOut': FlxEase.quadOut;
			case 'quadInOut': FlxEase.quadInOut;
			case 'cubeOut': FlxEase.cubeOut;
			case 'cubeInOut': FlxEase.cubeInOut;
			case 'quartOut': FlxEase.quartOut;
			case 'quartInOut': FlxEase.quartInOut;
			case 'sineIn': FlxEase.sineIn;
			case 'sineOut': FlxEase.sineOut;
			case 'sineInOut': FlxEase.sineInOut;
			case 'expoOut': FlxEase.expoOut;
			case 'expoInOut': FlxEase.expoInOut;
			case 'circInOut': FlxEase.circInOut;
			default: FlxEase.linear;
		}
	}

	function camTween(v1:String, v2:String)
	{
		if (v1 == '')
		{
			forcedCam = false;
			return;
		}
		var follow = game.camFollow;
		var names = ['dad', 'bf', 'gf'];
		for (i in 0...names.length)
		{
			var c = charAt(i);
			if (c == null) continue;
			var p = c.getCameraPosition();
			v1 = StringTools.replace(v1, names[i] + 'X', '' + p.x);
			v1 = StringTools.replace(v1, names[i] + 'Y', '' + p.y);
		}
		v1 = StringTools.replace(v1, 'camZoom', '' + game.defaultCamZoom);
		v1 = StringTools.replace(v1, 'camX', '' + follow.x);
		v1 = StringTools.replace(v1, 'camY', '' + follow.y);

		var values = [for (s in v1.split(',')) calc(s)];
		var t = parts(v2);
		var time = num(t[0], 0);
		var curve = ease(t.length > 1 ? t[1] : '');
		var zoom:Float = Math.NaN;

		if (values.length == 1) zoom = values[0];
		else
		{
			forcedCam = true;
			if (values.length > 2) zoom = values[2];
			var x = values[0];
			var y = values[1];
			if (t.length > 2 && t[2] == 'true')
			{
				x += follow.x;
				y += follow.y;
			}
			if (!Math.isNaN(x) && !Math.isNaN(y))
			{
				FlxTween.cancelTweensOf(follow);
				if (time < 0.01)
				{
					follow.setPosition(x, y);
					if (v2 == 'instant') game.camGame.snapToTarget();
				}
				else FlxTween.tween(follow, {x: x, y: y}, time, {ease: curve});
			}
		}

		if (Math.isNaN(zoom) || zoom <= 0) return;
		FlxTween.cancelTweensOf(game.camGame);
		if (time < 0.01)
		{
			game.defaultCamZoom = zoom;
			if (v2 == 'instant') game.camGame.zoom = zoom;
		}
		else FlxTween.tween(game.camGame, {zoom: zoom}, time, {ease: curve, onUpdate: function(_) game.defaultCamZoom = game.camGame.zoom});
	}

	// ---------- subtitle ----------
	function subtitle(value:String, a:Array<String>)
	{
		var x = num(a[0], 0);
		var t = new FlxText(x - 40, num(a[1], 0), FlxG.width, value);
		t.setFormat(Paths.font('vcr.ttf'), Std.int(num(a[3], 32)), color(a[4]), CENTER);
		t.setBorderStyle(OUTLINE, 0xFF000000, 3);
		t.cameras = [game.camHUD];
		t.alpha = 0;
		game.add(t);
		subs.push(t);
		FlxTween.tween(t, {x: x, alpha: 1}, 0.5, {ease: FlxEase.quadOut});
		FlxTween.tween(t, {alpha: 0}, 0.5, {startDelay: 0.5 + num(a[2], 3), onComplete: function(_) {
			game.remove(t, true);
			subs.remove(t);
			t.destroy();
		}});
	}

	// ---------- event ----------
	public function psychEvent(params:Array<Dynamic>)
	{
		var name = str(params[0]);
		var v1 = str(params[1]);
		var v2 = str(params[2]);

		switch (name)
		{
			case 'Set Cam Zoom':
				game.defaultCamZoom = num(v1, game.defaultCamZoom);
			case 'Add Camera Zoom':
				game.camGame.zoom += num(v1, 0.015);
				game.camHUD.zoom += num(v2, 0.03);
			case 'CamTweenPlusT':
				camTween(v1, v2);
			case 'Camera Flash':
				var a = parts(v1);
				FlxTween.cancelTweensOf(flash);
				flash.color = color(a[0]);
				flash.alpha = num(a[1], 1);
				game.remove(flash, true);
				if (a[2] == 'true') game.add(flash);
				else game.insert(0, flash);
				FlxTween.tween(flash, {alpha: 0}, num(v2, 1));
			case 'Camera Fade':
				// '1' = dari hitam ke terang, selain itu jadi gelap
				game.camGame.fade(0xFF000000, num(v2, 1), v1 == '1', null, true);
			case 'HUD Fade':
				FlxTween.cancelTweensOf(game.camHUD);
				FlxTween.tween(game.camHUD, {alpha: num(v1, 1)}, Math.max(0.001, num(v2, 1)));
			case 'Camera Zoom Chain':
				var a = parts(v1);
				chainGame = num(a[0], 0.015);
				chainHud = num(a[1], 0.03);
				chainBeats = Std.int(num(v2, -1));
			case 'ToggleCamera':
				switch (v1.toLowerCase())
				{
					case 'camgame', 'flxg.camera', 'game': game.camGame.visible = v2 == 'true';
					case 'camhud', 'hud': game.camHUD.visible = v2 == 'true';
				}
			case 'InStageSubtitle':
				if (v1 == 'clearAll') for (t in subs) t.text = '';
				else subtitle(StringTools.replace(v1, '/n', '\n'), parts(v2));
			case 'Change Scroll Speed':
				var target = PlayState.SONG.scrollSpeed * num(v1, 1);
				if (num(v2, 0) <= 0) game.scrollSpeed = target;
				else FlxTween.num(game.scrollSpeed, target, num(v2, 0), {}, function(v) game.scrollSpeed = v);
			case 'Play Animation':
				var anim = v1;
				var who = v2;
				// sebagian chart terbalik: 'Dad | fly'
				if (['dad', 'bf', 'boyfriend', 'gf'].contains(v1.toLowerCase()))
				{
					anim = v2;
					who = v1;
				}
				var c = charAt(slot(who));
				if (c != null) c.playAnim(anim, true, LOCK);
			case 'Alt Idle Animation':
				var c = charAt(slot(v1));
				if (c != null) c.idleSuffix = v2;
			case 'Change Character':
				changeCharacter(slot(v1), v2);
			case 'In-Script Event':
				inScript(v1, v2);
		}
	}

	function inScript(v1:String, v2:String)
	{
		switch (v1)
		{
			case 'fadedark', 'darkfade': fade(dark, v2);
			case 'fadewhite', 'whitefade': fade(white, v2);
			case 'ntscAdd':
				if (ntsc != null && !ntscOn)
				{
					ntscOn = true;
					game.camGame.addShader(ntsc);
				}
			case 'ntscRemove':
				if (ntsc != null && ntscOn)
				{
					ntscOn = false;
					game.camGame.removeShader(ntsc);
				}
		}
	}

	function fade(spr:FlxSprite, value:String)
	{
		var a = parts(value);
		FlxTween.cancelTweensOf(spr);
		FlxTween.tween(spr, {alpha: num(a[0], 1)}, Math.max(0.001, num(a[1], 1)), {ease: FlxEase.quadInOut});
	}

	public function beat(curBeat:Int)
	{
		if (chainBeats > 0 && curBeat % chainBeats == 0)
		{
			game.camGame.zoom += chainGame;
			game.camHUD.zoom += chainHud;
		}
	}

	// note lawan menguras health
	public function opponentHit()
	{
		if (game.health > 0.25) game.health = Math.max(0.25, game.health - 0.02);
	}

	override public function update(elapsed:Float)
	{
		// pengaman: zoom rusak (NaN) bisa bikin crash
		if (Math.isNaN(game.defaultCamZoom)) game.defaultCamZoom = safeZoom;
		else safeZoom = game.defaultCamZoom;
		if (Math.isNaN(game.camGame.zoom)) game.camGame.zoom = safeZoom;
		if (Math.isNaN(game.camHUD.zoom)) game.camHUD.zoom = 1;
	}
}
