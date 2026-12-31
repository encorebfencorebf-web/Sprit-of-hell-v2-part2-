package funkin.game.mod;

import flixel.FlxSprite;
import funkin.backend.assets.Paths;
import funkin.backend.scripting.events.NoteHitEvent;
import funkin.backend.system.Conductor;
import funkin.game.PlayState;
import openfl.utils.Assets;

/** Splash dan hold splash mod, satu sprite per arah. **/
class ModSplash extends flixel.FlxBasic
{
	static final COLORS = ['purple', 'blue', 'green', 'red'];
	static inline var HOLD_Y:Float = 0; // minus = ke atas

	var game:PlayState;
	var splashes:Array<FlxSprite> = [];
	var covers:Array<FlxSprite> = [];
	var timers:Array<Float> = [0, 0, 0, 0];
	var strums:Array<FlxSprite> = [null, null, null, null];

	public function new(game:PlayState)
	{
		super();
		this.game = game;
		for (color in COLORS)
		{
			if (Assets.exists(Paths.image('game/splashes/mod-' + color)))
			{
				var s = make('game/splashes/mod-' + color);
				s.animation.addByPrefix('splash', 'splash', 24, false);
				s.alpha = 0.8;
				splashes.push(s);
			}
			if (Assets.exists(Paths.image('game/splashes/hold-' + color)))
			{
				var s = make('game/splashes/hold-' + color);
				s.animation.addByPrefix('start', 'start', 24, false);
				s.animation.addByPrefix('loop', 'loop', 24, true);
				s.animation.addByPrefix('end', 'end', 24, false);
				covers.push(s);
			}
		}
	}

	function make(path:String):FlxSprite
	{
		var s = new FlxSprite();
		s.frames = Paths.getSparrowAtlas(path);
		s.cameras = [game.camHUD];
		s.scrollFactor.set();
		s.visible = false;
		game.add(s);
		return s;
	}

	function place(s:FlxSprite, strum:FlxSprite, offsetY:Float)
		s.setPosition(strum.x + (strum.width - s.width) / 2, strum.y + (strum.height - s.height) / 2 + offsetY);

	function show(s:FlxSprite, anim:String, strum:FlxSprite, offsetY:Float)
	{
		s.animation.play(anim, true);
		s.updateHitbox();
		s.visible = true;
		place(s, strum, offsetY);
	}

	public function playerHit(event:NoteHitEvent, strum:FlxSprite)
	{
		if (strum == null) return;
		var d = event.direction % 4;

		if (event.note.isSustainNote)
		{
			if (covers.length < 4) return;
			var s = covers[d];
			strums[d] = strum;
			if (event.note.animation.curAnim != null && event.note.animation.curAnim.name == 'holdend')
			{
				show(s, 'end', strum, HOLD_Y);
				timers[d] = 0;
				return;
			}
			if (!s.visible || s.animation.curAnim.name == 'end') show(s, 'start', strum, HOLD_Y);
			timers[d] = Conductor.stepCrochet / 1000 * 1.8;
		}
		else if (splashes.length == 4 && event.showSplash)
		{
			event.showSplash = false; // matikan splash bawaan
			show(splashes[d], 'splash', strum, 0);
		}
	}

	override public function update(elapsed:Float)
	{
		for (s in splashes)
			if (s.visible && s.animation.curAnim != null && s.animation.curAnim.finished) s.visible = false;

		for (d in 0...covers.length)
		{
			var s = covers[d];
			if (!s.visible) continue;
			place(s, strums[d], HOLD_Y);
			var anim = s.animation.curAnim.name;
			if (anim == 'end')
			{
				if (s.animation.curAnim.finished) s.visible = false;
				continue;
			}
			if (anim == 'start' && s.animation.curAnim.finished) show(s, 'loop', strums[d], HOLD_Y);
			timers[d] -= elapsed;
			if (timers[d] <= 0) s.visible = false; // dilepas
		}
	}
}
