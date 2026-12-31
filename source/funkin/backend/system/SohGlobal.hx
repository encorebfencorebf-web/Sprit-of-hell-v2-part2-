package funkin.backend.system;

import flixel.FlxG;
import openfl.utils.Assets;
import funkin.backend.assets.Paths;
import funkin.backend.scripting.ModState;
import funkin.backend.scripting.Script;
import funkin.backend.system.framerate.Framerate;
import funkin.game.PlayState;
import funkin.menus.FreeplayState;
import funkin.menus.MainMenuState;
import funkin.menus.StoryMenuState;
import funkin.menus.TitleState;
import funkin.savedata.FunkinSave;

/**
 * Isi global.hx mod Spirit of Hell, ditulis ulang supaya ikut di-compile.
 */
class SohGlobal
{
	public static var fromFreeplay:Bool = true;

	public static function init()
	{
		setStatics();
		FlxG.signals.preStateSwitch.add(preStateSwitch);
		FlxG.signals.postStateSwitch.add(postStateSwitch);
	}

	// codeState.hx masih memakai variabel softLock
	static function setStatics()
	{
		if (!Script.staticVariables.exists("softLock"))
			Script.staticVariables.set("softLock", false);
	}

	static function preStateSwitch()
	{
		setStatics();

		#if SHOW_BUILD_ON_FPS
		if (Framerate.codenameBuildField != null)
			Framerate.codenameBuildField.text = "";
		#end

		if (FlxG.save.data.firstOpen == null)
		{
			FlxG.save.data.firstOpen = true;
			FlxG.save.flush();
		}

		var next:Dynamic = @:privateAccess FlxG.game._requestedState;

		var current = Type.getClassName(Type.getClass(FlxG.state));
		if (Std.isOfType(FlxG.state, ModState))
			current = ModState.lastName;
		current = current.substr(current.lastIndexOf(".") + 1);

		if (Std.isOfType(next, PlayState))
		{
			if (current == "FreeplayState")
				fromFreeplay = true;
			else if (current == "StoryMenuState")
				fromFreeplay = false;
		}

		var redirect:String = null;
		if (Std.isOfType(next, TitleState)) redirect = "TitleState";
		else if (Std.isOfType(next, StoryMenuState)) redirect = "StoryMenuState";
		else if (Std.isOfType(next, MainMenuState)) redirect = "MainMenuState";
		else if (Std.isOfType(next, FreeplayState)) redirect = "FreeplayState";

		if (redirect != null)
			@:privateAccess FlxG.game._requestedState = new ModState(redirect);
	}

	static function postStateSwitch()
	{
		PlayState.isStoryMode = !fromFreeplay;

		if (Assets.exists(Paths.image("cursorSelect")))
		{
			FlxG.mouse.useSystemCursor = false;
			FlxG.mouse.load(Paths.image("cursorSelect"), 1 / 3, -15, -1);
			FlxG.mouse.visible = true;
		}
	}

	/** Dipanggil dari PlayState.endSong(). */
	public static function onSongEnd(game:PlayState)
	{
		var sisaLagu = PlayState.storyPlaylist.length - 1;

		if (!fromFreeplay || sisaLagu > 0)
		{
			PlayState.isStoryMode = true;
			return;
		}

		PlayState.isStoryMode = false;
		if (!game.validScore || PlayState.storyWeek == null)
			return;

		FunkinSave.setWeekHighscore(PlayState.storyWeek.id, PlayState.difficulty, {
			score: PlayState.campaignScore + game.songScore,
			misses: PlayState.campaignMisses + game.misses,
			accuracy: PlayState.campaignAccuracy + game.accuracy,
			hits: [],
			date: Date.now().toString()
		});
		FlxG.save.flush();
	}
}
