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

class SonicMenus
{
	public static var titleSeen:Bool = false;
	public static var splashSeen:Bool = false;
	public static var option:Int = 0;
	public static var song:Int = 0;

	public static function freeplay():flixel.FlxState
		return cast Type.createInstance(Type.resolveClass('funkin.menus.mod.SonicFreeplay'), []);

	public static function active():Bool
		return Assets.exists(Paths.image('menus/main/grid'));

	public static function sfx(name:String)
		FlxG.sound.play(Paths.sound(name));

	public static function flash()
		FlxG.camera.flash(Options.flashingMenu ? 0xE1FFFFFF : 0x1FFFFFFF, 0.6);

	public static function sprite(img:String, x:Float = 0, y:Float = 0):FlxSprite
		return new FlxSprite(x, y).loadGraphic(Paths.image(img));

	public static function text(x:Float, y:Float, w:Float, size:Int, value:String = ''):FlxText
	{
		var t = new FlxText(x, y, w, value);
		t.setFormat(Paths.font('vcr.ttf'), size, 0xFFFFFFFF, CENTER);
		return t;
	}

	public static function bar(img:String, speed:Float):FlxBackdrop
	{
		var b = new FlxBackdrop(Paths.image(img), FlxAxes.X);
		b.velocity.set(speed, 0);
		return b;
	}
}
