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

class SonicCredits extends MusicBeatState
{
	static final GROUPS:Array<Array<Dynamic>> =
	[
	    ["Sonic.EXE Mania Team",
	        [
	            ["Reverienova", "rev", "Co-Director, Lead Artist, Musician, Animator, Voice of MANIA X, TYRANT", "im so hungry i could eat a burger. maybe. two burgers", "c3598c", "https://x.com/reverienova"],
	            ["Nova", "nova", "Lead Director, Concept Artist, Chart", "Thank you so much for playing! Im grateful to my team for their amazing work and look forward to the future!", "ec9faf", "https://x.com/Nova_Doggy64"],
	            ["MattLikeFNF", "matt", "Helped on Party Time (Art) Voice of Sunk", "hey guys, i'm the guy who gave sunky a voicebox and shit. yeah, also he's going to the dentist tommorow to get his cavity removed after the mod.", "3a5da0", "https://x.com/MattlikeFNF"],
	            ["Mr. Polo", "pol", "Lead Coder", "Ho ho ho! Thank you for playing our mod!", "81403f", "https://x.com/MrpoloOfficial"],
	            ["NEXUSVGM", "nexus", "Helped on Infinity (Music)", "", "6a6a6a", "https://x.com/NexusNOTVGM"]
	        ]
	    ],
	    ["Special Thanks",
	        [
	            ["Colussiam", "coll", "Made the Trailer!", "(Thank you!!!)", "45628d", "https://x.com/smalburgereater"],
	            ["NightmareVision Team", "nightmare", "Made the Engine", "", "7b548d", "https://github.com/NMVTeam/NightmareVision"],
	            ["FUNKIN' CREW INC.", "fnf", "Creators of Friday Night Funkin'", "", "28ace7", "https://x.com/FNF_Developers"],
	            ["SONIC LEGACY", "legacy", "Huge inspiration for the mod!", "", "222a6d", "https://gamebanana.com/mods/496733"],
	            ["SEGA", "sega", "Creators of Sonic the Hedgehog", "", "002aff", "https://x.com/sega"]
	        ]
	    ]
	];

	var groups:Array<Array<Dynamic>>;
	var page:Int = 0;
	var icons:Array<FlxSprite> = [];
	var people:Array<Array<String>> = [];
	var title:FlxText;
	var desc:FlxText;
	var back:FlxText;
	var link:String = '';

	override function create()
	{
		super.create();
		FlxG.mouse.visible = true;
		var port:Array<Dynamic> = ['Port Optimized', [['BF.EXE_OPT', 'bfexe', 'Port Optimized', 'Port Optimized By BF.EXE_OPT', 'FFFF00', '']]];
		groups = GROUPS.concat([port]);

		add(new FlxSprite().makeSolid(FlxG.width, FlxG.height, 0xFF1B2440));
		for (area in [[0, 90], [500, FlxG.height - 500]])
		{
			var box = new FlxSprite(0, area[0]).makeSolid(FlxG.width, area[1], 0xFF000000);
			box.alpha = 0.7;
			add(box);
		}
		add(title = SonicMenus.text(230, 24, FlxG.width - 460, 40));
		add(desc = SonicMenus.text(60, 515, FlxG.width - 120, 22));
		add(back = SonicMenus.text(20, 24, 200, 40, '< BACK'));
		back.color = 0xFFFFFF00;
		show(0);
	}

	function show(n:Int)
	{
		page = (page + n + groups.length) % groups.length;
		for (s in icons)
		{
			remove(s, true);
			s.destroy();
		}
		icons = [];
		people = cast groups[page][1];
		title.text = groups[page][0] + '  >';
		desc.text = 'Ketuk ikon untuk info. Ketuk judul untuk halaman berikutnya.';
		link = '';

		var cols = Std.int(Math.min(people.length, 5));
		var rows = Math.ceil(people.length / 5);
		var cell = Math.min(180, 390 / rows);
		var size = Std.int(cell - 20);
		var startY = 100 + (390 - rows * cell) / 2;
		for (i in 0...people.length)
		{
			var file = 'menus/main/credits/' + people[i][1];
			var s = new FlxSprite();
			if (Assets.exists(Paths.image(file))) s.loadGraphic(Paths.image(file));
			else s.makeSolid(150, 150, 0xFF4B64C8);
			s.setGraphicSize(size, size);
			s.updateHitbox();
			s.x = (FlxG.width - cols * 200) / 2 + (i % 5) * 200 + (200 - size) / 2;
			s.y = startY + Std.int(i / 5) * cell;
			add(s);
			icons.push(s);
		}
		if (people.length == 1) info(0);
	}

	function info(i:Int)
	{
		var p = people[i];
		desc.text = p[0] + '\n' + p[2] + '\n\n' + p[3];
		link = p[5];
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		var tap = FlxG.mouse.justPressed;
		if (controls.BACK || (tap && FlxG.mouse.overlaps(back)))
		{
			FlxG.switchState(new SonicMainMenu());
			return;
		}
		if (controls.LEFT_P) show(-1);
		if (controls.RIGHT_P) show(1);
		if (!tap) return;
		if (FlxG.mouse.y < 90) show(1);
		else if (link != '' && FlxG.mouse.overlaps(desc)) CoolUtil.openURL(link);
		else for (i in 0...icons.length)
			if (FlxG.mouse.overlaps(icons[i])) info(i);
	}
}
