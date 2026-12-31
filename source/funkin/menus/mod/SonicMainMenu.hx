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

import funkin.options.OptionsMenu;

class SonicMainMenu extends MusicBeatState
{
	static final PATH = 'menus/main/';
	static final NAMES = ['play', 'options', 'credits'];

	var buttons:Array<FlxSprite> = [];
	var grid:FlxBackdrop;
	var sonic:FlxBackdrop;
	var side:FlxSprite;
	var outline:FlxSprite;
	var portrait:FlxSprite;
	var logo:FlxSprite = null;
	var press:FlxSprite = null;
	var barTop:FlxBackdrop = null;
	var barBottom:FlxBackdrop = null;
	var bumpTimer:FlxTimer = null;
	var title:Bool = false;
	var busy:Bool = false;

	override function create()
	{
		super.create();
		FlxG.mouse.visible = true;
		title = !SonicMenus.titleSeen;
		CoolUtil.playMenuSong();

		grid = new FlxBackdrop(Paths.image(PATH + 'grid'));
		grid.velocity.set(0, 16);
		add(grid);
		sonic = new FlxBackdrop(Paths.image(PATH + 'sonic'), FlxAxes.XY, -25, -25);
		sonic.velocity.set(15, -15);
		add(sonic);

		add(portrait = SonicMenus.sprite(PATH + 'portraits/play'));
		add(side = SonicMenus.sprite(PATH + 'side'));

		for (i in 0...NAMES.length)
		{
			var b = new FlxSprite(75 + i * 30, 75);
			b.frames = Paths.getSparrowAtlas(PATH + 'buttons/' + NAMES[i]);
			b.animation.addByPrefix('idle', 'BASIC', 24, true);
			b.animation.addByPrefix('selected', 'WHITE', 24, true);
			b.animation.play('idle');
			b.updateHitbox();
			b.y += i * (b.height + 10) - (i == 2 ? 35 : 0);
			add(b);
			buttons.push(b);
		}

		if (title && Assets.exists(Paths.image('menus/logobump')))
		{
			logo = new FlxSprite();
			logo.frames = Paths.getSparrowAtlas('menus/logobump');
			logo.animation.addByPrefix('bump', 'IDLE', 24, false);
			logo.animation.play('bump');
			logo.scale.set(1.25, 1.25);
			logo.updateHitbox();
			logo.screenCenter();
			add(logo);
		}

		if (Assets.exists(Paths.image('menus/bar_top'))) add(barTop = SonicMenus.bar('menus/bar_top', -32));
		if (Assets.exists(Paths.image('menus/bar_bottom')))
		{
			add(barBottom = SonicMenus.bar('menus/bar_bottom', 32));
			barBottom.y = FlxG.height - barBottom.height;
		}
		add(outline = SonicMenus.sprite(PATH + 'outline'));
		change(0);
		if (title) showTitle();
	}

	function showTitle()
	{
		FlxTween.cancelTweensOf(portrait);
		portrait.x = FlxG.width + 25;
		side.x = FlxG.width - side.width;
		for (b in buttons) b.x -= 600;

		if (Assets.exists(Paths.image(PATH + 'text')))
		{
			press = new FlxSprite();
			press.frames = Paths.getSparrowAtlas(PATH + 'text');
			press.animation.addByPrefix('idle', 'idle', 24, true);
			press.animation.addByPrefix('select', 'select', Options.flashingMenu ? 30 : 12, true);
			press.animation.play('idle');
			press.scale.set(0.5, 0.5);
			press.updateHitbox();
			press.x = (FlxG.width - press.width) / 2;
			press.y = FlxG.height;
			add(press);
			FlxTween.tween(press, {y: FlxG.height - press.height - 75}, 0.9, {ease: FlxEase.quartOut, startDelay: 0.4});
		}

		bumpTimer = new FlxTimer().start(60 / 220 * 2, function(_) {
			if (logo != null) logo.animation.play('bump', true);
		}, 0);
	}

	function startMenu()
	{
		busy = true;
		SonicMenus.titleSeen = true;
		SonicMenus.sfx('confirmMenu');
		SonicMenus.flash();
		FlxG.camera.zoom = 1.25;
		FlxTween.tween(FlxG.camera, {zoom: 1}, 0.7, {ease: FlxEase.expoOut});

		if (logo != null) FlxTween.tween(logo, {y: -logo.height - 25}, 0.8, {ease: FlxEase.expoIn});
		if (press != null)
		{
			FlxTween.cancelTweensOf(press);
			press.y = FlxG.height - press.height - 75;
			press.animation.play('select', true);
			FlxTween.tween(press, {y: FlxG.height + 25}, 0.8, {ease: FlxEase.expoIn, startDelay: 0.05});
		}

		FlxTween.tween(grid.offset, {x: -200}, 1.1, {ease: FlxEase.quartInOut, startDelay: 0.2});
		FlxTween.tween(sonic.offset, {x: -250}, 1.1, {ease: FlxEase.quartInOut, startDelay: 0.2});
		FlxTween.tween(side, {x: 0}, 1.1, {ease: FlxEase.quartInOut, startDelay: 0.2});
		for (i in 0...buttons.length)
			FlxTween.tween(buttons[i], {x: buttons[i].x + 600}, 1.1, {ease: FlxEase.quartInOut, startDelay: 0.2 + 0.04 * i});

		portrait.x = FlxG.width - portrait.width;
		portrait.y = FlxG.height;
		FlxTween.tween(portrait, {y: FlxG.height - portrait.height}, 1.2, {ease: FlxEase.quartInOut, startDelay: 0.2});

		new FlxTimer().start(1.45, function(_) {
			title = false;
			busy = false;
			if (bumpTimer != null) bumpTimer.cancel();
		});
	}

	function change(n:Int)
	{
		SonicMenus.option = (SonicMenus.option + n + NAMES.length) % NAMES.length;
		for (i in 0...buttons.length)
			buttons[i].animation.play(i == SonicMenus.option ? 'selected' : 'idle');
		FlxTween.cancelTweensOf(portrait);
		portrait.loadGraphic(Paths.image(PATH + 'portraits/' + NAMES[SonicMenus.option]));
		portrait.setPosition(FlxG.width - portrait.width + 50, FlxG.height - portrait.height);
		FlxTween.tween(portrait, {x: FlxG.width - portrait.width}, 0.4, {ease: FlxEase.expoOut});
	}

	function choose()
	{
		busy = true;
		SonicMenus.sfx('confirmMenu');
		SonicMenus.flash();
		FlxG.camera.zoom = 1.15;
		FlxTween.tween(FlxG.camera, {zoom: 1}, 0.6, {ease: FlxEase.quadOut});

		for (s in buttons.concat([side, outline]))
			FlxTween.tween(s, {x: s.x - 800}, 0.7, {ease: FlxEase.quartIn});
		FlxTween.cancelTweensOf(portrait);
		FlxTween.tween(portrait, {x: FlxG.width + 25}, 0.7, {ease: FlxEase.quartIn});
		if (barTop != null) FlxTween.tween(barTop.velocity, {x: -900}, 0.8, {ease: FlxEase.quartIn});
		if (barBottom != null) FlxTween.tween(barBottom.velocity, {x: 900}, 0.8, {ease: FlxEase.quartIn});

		FlxFlicker.flicker(buttons[SonicMenus.option], 0.4, Options.flashingMenu ? 0.06 : 0.12, false);
		new FlxTimer().start(0.8, function(_) {
			switch (SonicMenus.option)
			{
				case 0: FlxG.switchState(new SonicFreeplay());
				case 1: FlxG.switchState(new OptionsMenu());
				default: FlxG.switchState(new SonicCredits());
			}
		});
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (busy) return;
		if (title)
		{
			if (controls.ACCEPT || FlxG.mouse.justPressed) startMenu();
			return;
		}
		if (controls.UP_P) { change(-1); SonicMenus.sfx('scrollMenu'); }
		if (controls.DOWN_P) { change(1); SonicMenus.sfx('scrollMenu'); }
		if (controls.ACCEPT) choose();
		else if (FlxG.mouse.justPressed)
			for (i in 0...buttons.length)
				if (FlxG.mouse.overlaps(buttons[i]))
				{
					if (i == SonicMenus.option) choose();
					else change(i - SonicMenus.option);
					break;
				}
	}
}
