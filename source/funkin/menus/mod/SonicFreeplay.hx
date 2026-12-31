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

import funkin.game.PlayState;
import funkin.savedata.FunkinSave;

class SonicFreeplay extends MusicBeatState
{
	static final PATH = 'menus/main/';
	static inline var DOWN:Float = 100;
	static inline var NORMAL:Float = 25;

	// nama folder lagu (juga nama gambar) dan warnanya
	static final SONGS = ['bloodmoon', 'infinity', 'tyrant', 'party-time'];
	static final COLORS = [0xFF4B64C8, 0xFF6D50B5, 0xFFCE393B, 0xFF0000FF];

	var portrait:FlxSprite;
	var tint:FlxSprite;
	var left:FlxSprite;
	var right:FlxSprite;
	var info:FlxText;
	var back:FlxText;
	var barBottom:FlxBackdrop = null;
	var busy:Bool = false;

	override function create()
	{
		super.create();
		FlxG.mouse.visible = true;
		CoolUtil.playMenuSong();

		var grid = new FlxBackdrop(Paths.image(PATH + 'grid'));
		grid.velocity.set(0, 16);
		add(grid);
		tint = new FlxSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF);
		tint.alpha = 0.25;
		add(tint);

		var side = SonicMenus.sprite(PATH + 'side');
		side.x = FlxG.width - side.width;
		add(side);

		add(portrait = new FlxSprite());
		if (Assets.exists(Paths.image('menus/bar_top'))) add(SonicMenus.bar('menus/bar_top', -32));
		if (Assets.exists(Paths.image('menus/bar_bottom_long')))
		{
			add(barBottom = SonicMenus.bar('menus/bar_bottom_long', 32));
			barBottom.y = FlxG.height - barBottom.height + DOWN;
		}

		left = SonicMenus.sprite(PATH + 'arrow', 100);
		left.flipX = true;
		left.y = (FlxG.height - left.height) / 2;
		add(left);
		right = SonicMenus.sprite(PATH + 'arrow');
		right.setPosition(FlxG.width - right.width - 100, left.y);
		add(right);

		add(info = SonicMenus.text(0, FlxG.height - 60, FlxG.width, 32));
		add(SonicMenus.sprite(PATH + 'outline'));
		add(back = SonicMenus.text(20, 20, 220, 48, '< BACK'));
		back.color = 0xFFFFFF00;
		change(0);
	}

	function moveBar(offset:Float, time:Float, ?done:Void->Void)
	{
		if (barBottom == null) return;
		FlxTween.cancelTweensOf(barBottom);
		FlxTween.tween(barBottom, {y: FlxG.height - barBottom.height + offset}, time,
			{ease: FlxEase.quartOut, onComplete: function(_) { if (done != null) done(); }});
	}

	function change(n:Int)
	{
		moveBar(DOWN, 0.15, function() moveBar(NORMAL, 0.4));
		SonicMenus.song = (SonicMenus.song + n + SONGS.length) % SONGS.length;
		var name = SONGS[SonicMenus.song];
		tint.color = COLORS[SonicMenus.song];
		portrait.loadGraphic(Paths.image(PATH + 'freeplay/' + name));
		portrait.scale.set(0.775, 0.775);
		portrait.updateHitbox();
		portrait.screenCenter();
		var score = FunkinSave.getSongHighscore(name, 'normal');
		info.text = 'SCORE: ' + score.score + '  |  ACCURACY: ' + Math.floor(Math.max(0, score.accuracy) * 10000) / 100 + '%';
		if (n != 0) SonicMenus.sfx('scrollMenu');
	}

	function play()
	{
		var name = SONGS[SonicMenus.song];
		if (!Assets.exists(Paths.chart(name, 'normal')))
		{
			SonicMenus.sfx('cancelMenu');
			FlxG.camera.shake(0.002, 0.35);
			return;
		}
		busy = true;
		SonicMenus.sfx('confirmMenu');
		if (FlxG.sound.music != null) FlxG.sound.music.stop();

		SonicMenus.flash();
		FlxG.camera.zoom = 1.25;
		FlxTween.tween(FlxG.camera, {zoom: 1}, 0.6, {ease: FlxEase.expoOut});
		FlxTween.tween(left, {x: -left.width}, 0.4, {ease: FlxEase.quartIn});
		FlxTween.tween(right, {x: FlxG.width}, 0.4, {ease: FlxEase.quartIn});
		moveBar(DOWN, 0.4);
		FlxFlicker.flicker(portrait, 0.8, Options.flashingMenu ? 0.06 : 0.12, true);

		var dark = new FlxSprite(-FlxG.width / 2, -FlxG.height / 2).makeSolid(FlxG.width * 2, FlxG.height * 2, 0xFF000000);
		dark.alpha = 0;
		add(dark);

		new FlxTimer().start(0.6, function(_) {
			FlxTween.tween(dark, {alpha: 1}, 1.1, {ease: FlxEase.quartInOut, startDelay: 0.2});
			FlxTween.tween(FlxG.camera, {zoom: 1.3}, 1.4, {ease: FlxEase.quartInOut, onComplete: function(_) {
				PlayState.loadSong(name, 'normal');
				FlxG.switchState(new PlayState());
			}});
		});
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (busy) return;
		var tap = FlxG.mouse.justPressed;
		if (controls.LEFT_P || (tap && FlxG.mouse.overlaps(left))) change(-1);
		else if (controls.RIGHT_P || (tap && FlxG.mouse.overlaps(right))) change(1);
		else if (controls.BACK || (tap && FlxG.mouse.overlaps(back))) FlxG.switchState(new SonicMainMenu());
		else if (controls.ACCEPT || (tap && FlxG.mouse.overlaps(portrait))) play();
	}
}
