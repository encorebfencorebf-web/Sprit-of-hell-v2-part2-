package funkin.game.mod;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxGroup;
import flixel.math.FlxRect;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import funkin.backend.assets.Paths;
import funkin.backend.system.Conductor;
import openfl.utils.Assets;

/** HUD mod: health bar, ikon, timer, dan teks port. **/
class ModHUD extends FlxGroup
{
	static inline var ICON_SIZE:Float = 1.35;
	static inline var BF_X:Float = -40;
	static inline var BF_Y:Float = -30;
	static inline var DAD_Y:Float = -30;
	static inline var TIMER_Y:Float = 60;

	var game:PlayState;
	var frame:FlxSprite;
	var leftFill:FlxSprite;
	var rightFill:FlxSprite;
	var iconBF:FlxSprite;
	var iconDad:FlxSprite;
	var timer:FlxText;

	var sizeBF:Float = ICON_SIZE;
	var sizeDad:Float = ICON_SIZE;
	var nameBF:String = null;
	var nameDad:String = null;
	var lastHp:Float = -1;
	var lastSec:Int = -1;
	var draining:Bool = false;

	public static function available():Bool
		return Assets.exists(Paths.image('UI/bar/bar')) && Assets.exists(Paths.image('UI/bar/barcolor'));

	public function new(game:PlayState)
	{
		super();
		this.game = game;

		frame = new FlxSprite().loadGraphic(Paths.image('UI/bar/bar'));
		frame.x = (FlxG.width - frame.width) / 2;
		frame.y = FlxG.height - frame.height;

		leftFill = makeFill();
		rightFill = makeFill();
		add(leftFill);
		add(rightFill);
		add(frame);

		timer = new FlxText(frame.x, frame.y + TIMER_Y, frame.width, '-:--');
		timer.setFormat(Paths.font('vcr.ttf'), 20, 0xFF000000, CENTER);
		add(timer);

		iconDad = new FlxSprite();
		iconBF = new FlxSprite();
		iconBF.flipX = true;
		add(iconDad);
		add(iconBF);

		var port = new FlxText(0, 8, FlxG.width, 'Port Optimized By BF.EXE_OPT');
		port.setFormat(Paths.font('vcr.ttf'), 18, 0xFFFFFFFF, CENTER);
		port.alpha = 0.8;
		add(port);

		for (member in members)
		{
			var s:FlxSprite = cast member;
			s.cameras = [game.camHUD];
			s.scrollFactor.set();
			s.antialiasing = false;
		}
	}

	function makeFill():FlxSprite
	{
		var s = new FlxSprite().loadGraphic(Paths.image('UI/bar/barcolor'));
		s.x = frame.x + (frame.width - s.width) / 2;
		s.y = frame.y + (frame.height - s.height) / 2;
		return s;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		var dad = game.dad;
		var bf = game.boyfriend;
		if (dad == null || bf == null) return;

		leftFill.color = dad.iconColor != null ? dad.iconColor : 0xFFFF0000;
		rightFill.color = bf.iconColor != null ? bf.iconColor : 0xFF00FF00;

		var hp = Math.max(0, Math.min(1, game.health / game.maxHealth));
		if (hp != lastHp)
		{
			lastHp = hp;
			var w = rightFill.frameWidth * hp;
			rightFill.clipRect = new FlxRect(rightFill.frameWidth - w, 0, w, rightFill.frameHeight);
		}

		if (game.inst != null && Conductor.songPosition > 0)
		{
			var sec = Std.int(Math.max(0, game.inst.length - Conductor.songPosition) / 1000);
			if (sec != lastSec)
			{
				lastSec = sec;
				timer.text = Std.int(sec / 60) + ':' + (sec % 60 < 10 ? '0' : '') + (sec % 60);
			}
		}

		var k = Math.max(0, 1 - elapsed * 9);
		sizeBF = ICON_SIZE + (sizeBF - ICON_SIZE) * k;
		sizeDad = ICON_SIZE + (sizeDad - ICON_SIZE) * k;

		if (nameBF != bf.getIcon()) loadIcon(iconBF, nameBF = bf.getIcon());
		if (nameDad != dad.getIcon()) loadIcon(iconDad, nameDad = dad.getIcon());

		placeIcon(iconBF, sizeBF, hp < 0.2, true);
		placeIcon(iconDad, sizeDad, hp > 0.8, false);
	}

	// gambar ikon dibagi dua: kiri normal, kanan kalah
	function loadIcon(s:FlxSprite, name:String)
	{
		var file = 'icons/' + name;
		if (!Assets.exists(Paths.image(file))) file = 'icons/face';
		s.loadGraphic(Paths.image(file));
		var w = s.graphic.width;
		var h = s.graphic.height;
		if (w >= h * 1.5) s.loadGraphic(Paths.image(file), true, Std.int(w / 2), h);
	}

	function placeIcon(s:FlxSprite, size:Float, losing:Bool, player:Bool)
	{
		if (s.numFrames > 1) s.animation.frameIndex = losing ? 1 : 0;
		var z = size * 150 / s.frameWidth;
		s.scale.set(z, z);
		s.updateHitbox();
		s.x = player ? frame.x + frame.width - s.width / 4 + BF_X : frame.x - s.width / 2.28;
		s.y = frame.y + (frame.height - s.height) / 2 + s.height / 4 + (player ? BF_Y : DAD_Y);
	}

	public function bop()
	{
		sizeBF = ICON_SIZE + 0.12;
		if (game.dad != null && game.dad.curCharacter != 'maniax-reveal') sizeDad = ICON_SIZE + 0.12;
	}

	public function psychEvent(params:Array<Dynamic>)
	{
		if (params.length < 3 || params[0] != 'In-Script Event') return;
		if (StringTools.trim(Std.string(params[2])).toLowerCase() != 'deadlydrain') return;

		draining = !draining;
		FlxTween.cancelTweensOf(frame);
		if (draining) FlxTween.color(frame, 2, 0xFFFFFFFF, 0xFFD43F3F, {ease: FlxEase.quadInOut, type: PINGPONG});
		else FlxTween.color(frame, 2, frame.color, 0xFFFFFFFF, {ease: FlxEase.quadInOut});
	}
}
