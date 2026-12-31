var music:FlxSound = new FlxSound();
var musicEnd:FlxSound = new FlxSound();
var timer:FlxTimer = new FlxTimer();
var canPress:Bool = true;
var sudahTekan:Bool = false;
var detikTerakhir = -1;
Conductor.changeBPM(120, 4, 4);
var songRedirect:Bool = true;
var canDecide:Bool = false;

function postCreate() {
    camera = new FlxCamera();
    camera.bgColor = 0xFF000000;
    FlxG.cameras.add(camera, false);
    
    music = FlxG.sound.play(Paths.music("gameOver"), true);
    music.looped = true;

    musicEnd = FlxG.sound.load(Paths.music("gameOverEnd"));

    add(giveUp = new FunkinSprite());
    add(subTxt = new FunkinText(0, 60, FlxG.width, "Continue?").setFormat(Paths.font("HUD.ttf"), 25, FlxColor.WHITE, "center"));
    add(timerTxt = new FunkinText(0, 100, FlxG.width, null).setFormat(Paths.font("HUD.ttf"), 50, 0xFFFF0000, "center"));

    timer.start(10, ()-> { notPressed(); });

    camera.zoom = 0.9;
    FlxTween.tween(camera, {zoom: 1}, 1, {ease: FlxEase.cubeOut});
    camera.fade(FlxColor.RED, 1, true);
    Conductor.reset();
    Conductor.changeBPM(120, 4, 4); // cukup sekali, bukan setiap frame

    add(textPeak = new FunkinText(0, 150, FlxG.width, "Eggman has been defeated, thus killed. Of the original three, only two survivors remain. Which one will you give a chance?").setFormat(Paths.font("HUD.ttf"), 25, FlxColor.WHITE, "center"));
    textPeak.alpha = 0;
    
    add(tailsIcon = new HealthIcon("tails"));
    tailsIcon.screenCenter();
    tailsIcon.x -= 300;
    tailsIcon.alpha = 0;

    add(knuxIcon = new HealthIcon("knuckles"));
    knuxIcon.screenCenter();
    knuxIcon.x += 300;
    knuxIcon.alpha = 0;

    // asset "give up" sudah dikecilkan ke 40%, di sini dibesarkan lagi
    var SKALA_ASSET = 0.4;
    var ko = 1.0;
    if (Reflect.field(giveUp, "frameOffset") != null) ko = SKALA_ASSET;

    switch (PlayState.instance.curSong) {
        case "festival parade" | "foggy volcano" | "god killer" | "kind and fair" | "sewer hall" | "glacivault" | "unwarp" | "volcano valley":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up exe bf");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", -18 * ko, -5 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.8, 0.8);
            giveUp.setPosition(65, 100);
            giveUp.antialiasing = true;
        case "bingo forest" | "critical soul" | "latent train" | "sibericum":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up cream exe");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", -1 * ko, 10 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.8, 0.8);
            giveUp.setPosition(167, 90);
            giveUp.antialiasing = true;
        case "illusion hill":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up touls");
            giveUp.addAnim("give up", "lol", 24, true);
            giveUp.addAnim("escape", "lal", 24, false);
            giveUp.addOffset("escape", 40 * ko, 0 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.8, 0.8);
            giveUp.setPosition(410, 100);
            giveUp.antialiasing = true;
        case "majin forest":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up exeller");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 3 * ko, 0 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(1.2, 1.2);
            giveUp.setPosition(355, 200);
            giveUp.antialiasing = true;
        case "mountain peak":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up eggman exe");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 0 * ko, 5 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.7, 0.7);
            giveUp.setPosition(-105, 65);
            giveUp.antialiasing = true;
        case "night valley" | "interstellar" | "eruption alley" | "polytheism" | "unless spirit":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up sonic");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 0 * ko, 192 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.4, 0.4);
            giveUp.setPosition(-195, 100);
            giveUp.antialiasing = true;
        case "poor girl" | "fulgarise" | "dishonor":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up tails");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 15 * ko, 0 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.7, 0.7);
            giveUp.setPosition(-30, 100);
            giveUp.antialiasing = true;
        case "south tropics" | "too high":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up sally exe");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 0 * ko, 0 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.47, 0.47);
            giveUp.setPosition(300, -155);
            giveUp.antialiasing = true;
        case "harsh wraith":
            giveUp.frames = Paths.getSparrowAtlas("characters/give up knux");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 4 * ko, 0 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.7, 0.7);
            giveUp.setPosition(-175, 55);
            giveUp.antialiasing = true;
        default:
            giveUp.frames = Paths.getSparrowAtlas("characters/give up bf");
            giveUp.addAnim("give up", "give up", 24, true);
            giveUp.addAnim("escape", "escape", 24, false);
            giveUp.addOffset("escape", 0 * ko, 106 * ko);
            giveUp.playAnim("give up");
            giveUp.scale.set(0.8, 0.8);
            giveUp.setPosition(40, 200);
            giveUp.antialiasing = true;
    }
    // ukuran dan posisi di layar jadi sama seperti asset asli
    giveUp.scale.x /= SKALA_ASSET;
    giveUp.scale.y /= SKALA_ASSET;
    giveUp.x += giveUp.origin.x * (1 / SKALA_ASSET - 1);
    giveUp.y += giveUp.origin.y * (1 / SKALA_ASSET - 1);

     addDPad("NONE");
    addButton("A_B");
    addDPadCamera();
    addButtonCamera();
}

function update() {
    var detik = CoolUtil.quantize(timer.timeLeft, 1);
    if (detik != detikTerakhir) {
        detikTerakhir = detik;
        timerTxt.text = "" + detik;
    }
    Conductor.songPosition = (!sudahTekan) ? music.time : musicEnd.time;

    if (canPress) {
        if (controls.BACK) FlxG.switchState((PlayState.isStoryMode) ? new StoryMenuState() : new FreeplayState());
        if (controls.ACCEPT) pressed();
    }

    if (canDecide) {
        for (e in [tailsIcon, knuxIcon]) {
            if (mouseOverlaps(e, camera)) {
                e.scale.set(1.1, 1.1);
                if (FlxG.mouse.justPressed) {
                    canDecide = false;
                    FlxTween.tween(camera, {zoom: 0.75}, 0.5, {ease: FlxEase.cubeIn});
                    camera.fade(FlxColor.BLACK, 0.5);

                    new FlxTimer().start(1, ()->{
                        var songs:Array;
                    
                        switch (e) {
                            case tailsIcon: songs = ["poor girl", "fulgarise", "illusion hill"];
                            case knuxIcon: songs = ["harsh wraith"];
                        }

                        launchWeek(songs);
                    });
                }
            } else e.scale.set(1, 1);
        }
    }
}

function notPressed() {
    canPress = false;
    for (e in [timerTxt, subTxt]) e.kill();
    FlxTween.tween(music, {pitch: 0}, 0.5);
    FlxTween.tween(camera, {zoom: 0.75}, 0.5, {ease: FlxEase.cubeIn});
    camera.fade(FlxColor.BLACK, 0.5);

    new FlxTimer().start(1, ()-> {
        if (PlayState.instance.curSong == "mountain peak") {
            giveUp.kill();
            music = FlxG.sound.play(Paths.music("path"), true);
            camera.zoom = 1;
            camera.fade(FlxColor.BLACK, 0.001, true);

            FlxTween.tween(textPeak, {alpha: 1}, 1.5);

            new FlxTimer().start(3, () -> {
                for (e in [tailsIcon, knuxIcon]) {
                    FlxTween.tween(e, {alpha: 1}, 1.5, {onComplete: ()-> {
                        canDecide = true;
                    }});
                }
            });
        } else {
            var songs:Array;
    
            switch (PlayState.instance.curSong) {
                case "south tropics": songs = ["sewer hall", "dishonor"];
                case "festival parade": songs = ["critical soul"];
                case "foggy volcano": songs = ["latent train"];
                case "god killer": songs = ["unwarp"];
                case "kind and fair": songs = ["unwarp"];
                case "glacivault": songs = ["too high"];
                case "volcano valley": songs = ["interstellar"];
                default: FlxG.switchState((PlayState.isStoryMode) ? new StoryMenuState() : new FreeplayState());
            }
    
            launchWeek(songs);
        }
    });
}

function pressed() {
    timer.cancel();
    canPress = false;
    music.stop();
    musicEnd.play();
    sudahTekan = true;
    for (e in [timerTxt, subTxt]) e.kill();

    giveUp.playAnim("escape");

    new FlxTimer().start((Conductor.crochet/1000)*3, ()-> {
        giveUp.kill();
        camera.flash(FlxColor.WHITE, (Conductor.crochet/1000)*2);
    });

    new FlxTimer().start(musicEnd.length/1000, ()-> {
        FlxG.switchState(new PlayState());
    });
}

function launchWeek(songs:Array) {
    var songsData = songs.map(songName -> { name: songName, hide: false });
    
    var weekData = {
        name: PlayState.instance.curSong + " afterdeathweek",
        id: PlayState.instance.curSong + " afterdeathweek",
        sprite: null,
        chars: [null, null, null],
        songs: songsData,
        difficulties: ["hard"]
    };

    PlayState.loadWeek(weekData, weekData.difficulties[0]);
    PlayState.isStoryMode = false;
    FlxG.switchState(new PlayState());
}

function mouseOverlaps(object:FlxObject, ?Camera:FlxCamera):Bool{
    var result:Bool = true;
    if (Camera == null) Camera = FlxG.camera;
    if (object != null) result = object.overlapsPoint(FlxG.mouse.getPositionInCameraView(Camera), true, Camera);
    else return false;
    return result;
}