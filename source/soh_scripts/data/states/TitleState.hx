import flixel.addons.display.FlxBackdrop;
import flixel.effects.FlxFlicker;
import funkin.backend.utils.DiscordUtil;

var canPress:Bool = false;
var oldTv:CustomShader = new CustomShader('cine');
var music:FlxSound = new FlxSound();

function create() {
	DiscordUtil.call("onMenuLoaded", ["Title"]);

	music = FlxG.sound.play(Paths.music("sohintro"));

	FlxTween.num(camera.zoom, camera.zoom - 0.15, 3, {ease: FlxEase.cubeOut}, function(idk) camera.zoom = defaultCamZoom = idk);

	add(bg = new FlxBackdrop(Paths.image("menu/titleScreen/bg"), FlxAxes.X, 0,0));
	bg.velocity.x = 50;
	bg.scale.set(6.0, 6.0);
	bg.antialiasing = true;
	bg.alpha = 0;
	FlxTween.tween(bg, {alpha: 1}, 2);

	add(ringBack = new FlxSprite().loadGraphic(Paths.image("menu/titleScreen/thingexe")));
	ringBack.screenCenter();
	ringBack.antialiasing = true;

	add(sonic = new FlxSprite(515, 80));
	sonic.frames = Paths.getSparrowAtlas("menu/titleScreen/exeller-title");
	sonic.animation.addByPrefix("idle", "SÃ­mbolo", 24);
	sonic.animation.play("idle");
	sonic.scale.set(1.2, 1.2);
	sonic.antialiasing = true;

	add(ringFront = new FlxSprite().loadGraphic(Paths.image("menu/titleScreen/thinglogo")));
	ringFront.screenCenter();
	ringFront.antialiasing = true;

	add(logo = new FlxSprite(330, 260));
	logo.frames = Paths.getSparrowAtlas("menu/titleScreen/bump");
	logo.animation.addByPrefix("idle", "bump", 24);
	logo.scale.set(1.2, 1.2);
	logo.animation.play("idle");
	logo.antialiasing = true;

	add(start = new FlxText(0, 850, FlxG.width, "- Press Enter -", 30));
	start.alignment = "center";
	start.font = Paths.font("HUD.ttf");
	start.screenCenter(FlxAxes.X);

	FlxG.camera.fade(FlxColor.BLACK, 1.7, true, ()-> {
		FlxTween.tween(start, {y: 650}, 1.2, {ease: FlxEase.sineOut});
		canPress = true;
	});
	FlxG.camera.addShader(oldTv);
	addButton("A");
    addDPadCamera();
    addButtonCamera();
}

function update() {
	if(FlxG.keys.justPressed.R) FlxG.save.data.firstOpen = true;
	if(FlxG.keys.justPressed.T) trace(FlxG.save.data.firstOpen);
	if(FlxG.keys.justPressed.Y) Reflect.deleteField(FlxG.save.data.firstOpen);
	if(controls.ACCEPT && canPress) pressEnter();
}

function pressEnter() {
	canPress = false;
	FlxG.sound.play(Paths.sound("titlepress"));
	music.fadeOut(.8, 0);
	start.color = FlxColor.YELLOW;
	FlxTween.tween(sonic, {alpha: 0}, 1);
	FlxTween.tween(sonic, {y: sonic.y + 50}, 1, {ease: FlxEase.quartIn});
	FlxFlicker.flicker(start, 1.25, 0.06, false, false, function(flick:FlxFlicker) {
		if (FlxG.save.data.firstOpen == true) {
			PlayState.loadSong("Kind And Fair", "hard", false, false);
			PlayState.isStoryMode = false;
			FlxG.switchState(new PlayState());
		} else FlxG.switchState(new MainMenuState());
	});
}