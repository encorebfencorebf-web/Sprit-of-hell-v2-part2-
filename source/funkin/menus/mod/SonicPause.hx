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

import flixel.FlxCamera;
import funkin.game.PlayState;
import funkin.options.OptionsMenu;

class SonicPause extends MusicBeatSubstate
{
	var items = ['Continue', 'Restart Song', 'Toggle Practice Mode', 'Exit to Options', 'Exit to Menu'];
	var texts:Array<FlxText> = [];
	var cur:Int = 0;
	var held:Int = -1;
	var wait:Float = 0.25;
	var done:Bool = false;
	var cam:FlxCamera;

	override function create()
	{
		super.create();
		cam = new FlxCamera();
		cam.bgColor = 0x99000000;
		FlxG.cameras.add(cam, false);
		cameras = [cam];
		FlxG.mouse.visible = true;

		if (Assets.exists(Paths.image('menus/pause')))
		{
			var art = SonicMenus.sprite('menus/pause');
			art.screenCenter();
			add(art);
		}
		for (i in 0...items.length)
		{
			var t = SonicMenus.text(0, 150 + i * 90, FlxG.width, 48, items[i]);
			t.setBorderStyle(OUTLINE, 0xFF000000, 3);
			add(t);
			texts.push(t);
		}
		change(0);
	}

	function change(n:Int)
	{
		cur = (cur + n + items.length) % items.length;
		for (i in 0...texts.length) texts[i].color = i == cur ? 0xFFFFFF00 : 0xFFFFFFFF;
	}

	function choose()
	{
		done = cur != 2;
		switch (cur)
		{
			case 0: close();
			case 1: FlxG.resetState();
			case 2:
				PlayState.instance.canDie = !PlayState.instance.canDie;
				texts[2].text = 'Practice: ' + (PlayState.instance.canDie ? 'OFF' : 'ON');
			case 3: FlxG.switchState(new OptionsMenu());
			default:
				CoolUtil.playMenuSong();
				FlxG.switchState(new SonicFreeplay());
		}
	}

	function rowAt():Int
	{
		var p = FlxG.mouse.getScreenPosition(cam);
		if (p.x < FlxG.width * 0.2 || p.x > FlxG.width * 0.8) return -1;
		for (i in 0...texts.length)
			if (Math.abs(p.y - (texts[i].y + texts[i].height / 2)) < 45) return i;
		return -1;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		if (done) return;
		if (wait > 0)
		{
			wait -= elapsed;
			return;
		}
		if (controls.UP_P) change(-1);
		if (controls.DOWN_P) change(1);
		if (controls.BACK) { done = true; close(); return; }
		if (controls.ACCEPT) { choose(); return; }

		if (FlxG.mouse.justPressed)
		{
			held = rowAt();
			if (held >= 0) change(held - cur);
		}
		if (FlxG.mouse.justReleased)
		{
			var i = rowAt();
			if (i >= 0 && i == held) choose();
			held = -1;
		}
	}

	override function destroy()
	{
		FlxG.mouse.visible = false;
		if (cam != null && FlxG.cameras.list.contains(cam)) FlxG.cameras.remove(cam);
		super.destroy();
	}
}
