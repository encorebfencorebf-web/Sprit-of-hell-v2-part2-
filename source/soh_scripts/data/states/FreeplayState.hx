import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.addons.display.FlxBackdrop;
import flixel.math.FlxMath;
import flixel.util.FlxSpriteUtil;
import flixel.math.FlxMath;
import sys.io.File;
import sys.FileSystem;
import funkin.savedata.FunkinSave;
import funkin.backend.utils.DiscordUtil;

var sprites:Array<FlxSprite> = [];
var texts:Array<FlxText> = [];
var endings:Array<FlxText> = [];
var chaoses:Array<FlxSprite> = [];
var girls:Array<FlxSprite> = ["amy", "cream", "sally"];
var boys:Array<FlxSprite> = ["tails", "knux", "eggman"];
var girlicons:Array<FlxSprite> = [];
var boyicons:Array<FlxSprite> = [];

//sorry but its hardcoded limits, fuck you
var topLimit = 0;
var bottomLimit = 0;
var camFollow:FlxSprite;
var camFollowPos:FlxObject;
var canScroll = false;

var oldTv = new CustomShader('cine');
var time:Float =0;

// track width for resize
var lastWidth:Float = FlxG.width;

function create() {

    FlxG.mouse.visible = true;

    DiscordUtil.call("onMenuLoaded", ["Freeplay"]);
    music = FlxG.sound.play(Paths.music("sohfreeplay"));
    music.looped = true;
    if (Options.gameplayShaders) FlxG.camera.addShader(oldTv);
    var mainMenuBG = new FlxBackdrop(Paths.image("menu/mainmenu/bg"), FlxAxes.XY, 0,0);
    mainMenuBG.scale.set(1, 1); // bg.png sudah dikecilkan ke 20%
    add(mainMenuBG);
    mainMenuBG.velocity.x = 50;
    mainMenuBG.velocity.y = 50;
    mainMenuBG.scrollFactor.set();

    camFollow = new FlxSprite(0, -50).makeGraphic(50, 50);
    camFollow.screenCenter(FlxAxes.X);

    camFollowPos = new FlxObject(0, 0, 1, 1);

    var bg = new FlxSprite().loadGraphic(Paths.image("menu/freeplay/bgfp"));
    add(bg);
    bg.scale.set(1.5, 1.5);
    bg.updateHitbox();
    bg.y = FlxG.height / 2 - 250;
    bg.screenCenter(FlxAxes.X);
    bg.scrollFactor.set(0, 0.05);
    bg.alpha = 0;

    var coolAssScale = 1;
    bordure = new FlxBackdrop(Paths.image("menu/freeplay/bordure"), FlxAxes.Y, 0, 0);
    bordure.setGraphicSize(FlxG.width);
    coolAssScale = bordure.scale.x;
    bordure.setGraphicSize(FlxG.width + 500);
    bordure.updateHitbox();
    bordure.screenCenter(FlxAxes.X);
    add(bordure);
    bordure.scrollFactor.set(0, 0.3);
    bordure.velocity.y = 100;

    var spr = new FlxSprite().makeSolid(10, 6300, 0xFFFFFFFF);
    add(spr);
    spr.color = 0xBDBDBD;
    spr.screenCenter(FlxAxes.X);
    spr.y = FlxG.height / 2 + 100;
    spr.alpha = 0;

    new FlxTimer().start(0.3, function(_) {
        FlxTween.tween(mainMenuBG, {alpha: 0}, 0.7, {ease: FlxEase.expoOut, onComplete: function(_) {
            mainMenuBG.destroy();
        }});
        FlxTween.tween(bg, {alpha: 1}, 1, {ease: FlxEase.expoOut, startDelay: 0.2});
        FlxTween.tween(bordure, {"scale.x": coolAssScale, "scale.y": coolAssScale}, 0.8, {ease: FlxEase.expoOut, startDelay: 0.1});
        FlxTween.tween(camFollow, {y: topLimit}, 1, {ease: FlxEase.expoOut, startDelay: 0.3, onComplete: function(_) {
            canScroll = true;
        }});
        FlxTween.tween(spr, {alpha: 1}, 1, {ease: FlxEase.expoOut, startDelay: 0.3});
    });
    camFollowPos.setPosition(camFollow.x, camFollow.y);
    FlxG.camera.follow(camFollowPos);
    for (i in girls) {
        icong = new FlxSprite();
        icong.frames = Paths.getSparrowAtlas("menu/freeplay/" + i);
        icong.animation.addByPrefix("alive", "alive", 24, true);
        icong.animation.addByPrefix("dead", "dead", 24, true);
        icong.animation.play("alive");
        icong.scale.set(0.1,0.1);
        icong.updateHitbox();
        icong.screenCenter();
        icong.x = 0 - icong.width;
        icong.scrollFactor.set(0,0);
        girlicons.push(add(icong));
    }
    for (i in boys) {
        iconb = new FlxSprite();
        iconb.frames = Paths.getSparrowAtlas("menu/freeplay/" + i);
        iconb.animation.addByPrefix("alive", "alive", 24, true);
        iconb.animation.addByPrefix("dead", "dead", 24, true);
        iconb.animation.play("alive");
        iconb.scale.set(0.1,0.1);
        iconb.updateHitbox();
        iconb.screenCenter();
        iconb.x = FlxG.width; // use FlxG.width instead of window.width
        iconb.scrollFactor.set(0,0);
        boyicons.push(add(iconb));
    }
    addDPad("UP_DOWN");
    addButton("A_B");
    addDPadCamera();
    addButtonCamera();
}

var freeplayData:Array<String> = [];

// lagu ke-2 dan seterusnya dalam satu baris (misalnya Fulgarise)
// dibuatkan baris sendiri di paling bawah, supaya bisa dipilih langsung
function tambahLaguRahasia() {
    var tambahan = [];
    for (baris in freeplayData) {
        var data = baris.split("::");
        var daftar = data[0].split("||");
        for (i in 1...daftar.length)
            tambahan.push(daftar[i] + "::" + data[1] + "::" + daftar[i] + "::" + data[3]);
    }
    for (baris in tambahan)
        freeplayData.push(baris);
}

function postCreate() {
    freeplayData = CoolUtil.coolTextFile(Paths.txt('freeplayData'));
    tambahLaguRahasia();
    for (i in 0...freeplayData.length)
    {
        var data:Array<String> = freeplayData[i].split("::");
        var songs = data[0].split("||");
        var image = data[1];
        var ending = data[2];
        var isExe = Std.string(data[3]) == "true";

        var spr = new FlxSprite();
        if (FileSystem.exists(Assets.getPath(Paths.image("menu/freeplay/" + image))))
            spr.loadGraphic(Paths.image("menu/freeplay/" + image));
        else {
            spr.loadGraphic(Paths.image("menu/freeplay/Bad Ending"));
            spr.alpha = 0.75;
        }
        spr.scale.set(4, 4);
        spr.alpha = 0;
        spr.updateHitbox();
        spr.screenCenter(FlxAxes.X);
        spr.y = FlxG.height / 2;
        spr.y += i * (spr.height + 50);
        spr.ID = i;
        sprites.push(spr);

        new FlxTimer().start(0.3, function(_) {
            FlxTween.tween(spr, {alpha: 1}, 1, {ease: FlxEase.expoOut, startDelay: 0.3});
        });

        var freeplayData = FunkinSave.getWeekHighscore("FreeplayWeek" + spr.ID, "hard");
        var isFC = freeplayData.score > 0 && freeplayData.misses == 0;
        var textString = songs.join("\n") + "\n\nScore: " + freeplayData.score + "\nRating: " + Math.floor(freeplayData.accuracy * 100) + "%";

        var text = new FlxText(0, 0, spr.width - 20, textString, 24);
        text.alignment = "left";

        var endingString = ending+ (isFC ? "\n\n\n\n\n\n" : "");
        var ending = new FlxText(0, 0, spr.width - 20, endingString, 24);
        ending.alignment = "right";

        text.y = (spr.y + spr.height / 2) - (text.height / 2);
        ending.y = (spr.y + spr.height / 2) - (ending.height / 2);
        text.x = ending.x = spr.x + 10;
        text.alpha = ending.alpha = 0;
        text.font = ending.font = Paths.font("HUD.ttf");

        add(text);
        add(ending);

        texts.push(text);
        endings.push(ending);
        
        var image = "good";
        if (isExe)
            image = "bad";

        var chaos = new FlxSprite().loadGraphic(Paths.image("menu/freeplay/" + image));
        chaos.alpha = 0;
        chaos.x = spr.x + 10;
        chaos.y = spr.y + (spr.height / 6);
        add(chaos);
        chaoses.push(chaos);
        add(spr);
        chaos.visible = isFC;
    }
    for(i=> icong in girlicons){
        FlxTween.tween(girlicons[i], {x: 0}, 0.5*(i+1), {ease: FlxEase.smootherStepInOut});
    }
    for(i=> iconb in boyicons){
        // use FlxG.width here too
        var targetX = FlxG.width - boyicons[i].width + (i == 2 ? 25 : 0);
        FlxTween.tween(boyicons[i], {x: targetX}, 0.5*(i+1), {ease: FlxEase.smootherStepInOut});
    }

    topLimit = sprites[0].y + (sprites[0].height / 2);
    bottomLimit = sprites[sprites.length - 1].y + (sprites[sprites.length - 1].height / 2);
}

// 0 = keyboard; 1 = mouse;
var inputMode = 1;
var ikonTerakhir = -1;
function update(elapsed) {
    if (canScroll)
    {
        var mult = FlxG.keys.pressed.SHIFT ? 3 : 1;
        if (FlxG.mouse.wheel != 0 || FlxG.mouse.moved)
            inputMode = 1;

        camFollow.y += (-FlxG.mouse.wheel * 40) * mult;
    
        if (controls.DOWN){
            inputMode = 0;
            camFollow.y += (400 * elapsed) * mult;
        }
        if (controls.UP){
            inputMode = 0;
            camFollow.y -= (400 * elapsed) * mult;
        }

        camFollow.y = Math.max(topLimit, Math.min(bottomLimit, camFollow.y));
    }

    if (canScroll) {
        var lerpVal:Float = FlxMath.bound(elapsed * 24, 0, 1);
        camFollowPos.setPosition(FlxG.width / 2, FlxMath.lerp(camFollowPos.y, camFollow.y, lerpVal));
    } else {
        camFollowPos.setPosition(FlxG.width / 2, camFollow.y);
    }
    diff = 150;
    girlicons[0].y = girlicons[1].y - diff;
    girlicons[2].y = girlicons[1].y + diff;
    boyicons[0].y = boyicons[1].y - diff;
    boyicons[2].y = boyicons[1].y + diff;

    // handle resize for right icons
    if (FlxG.width != lastWidth) {
        repositionRightIcons();
        ikonTerakhir = -1;
        lastWidth = FlxG.width;
    }
}

function postUpdate(elapsed) {
    if (Options.gameplayShaders) {
        time += elapsed;
        oldTv.iTime = time;
    }

    if (!canScroll) return;

    for (i in 0...sprites.length)
    {
        var spr = sprites[i];
        var ending = endings[i];
        var chaos = chaoses[i];
        var text = texts[i];

        // baris yang jauh di luar layar tidak perlu dihitung
        if (Math.abs(spr.y + spr.height / 2 - camFollowPos.y) > FlxG.height) continue;

        var freakyscale = 4;
        var textPos = spr.x + 10;
        var chaosPos = textPos;
        var endingPos = textPos;
        var textAlph = 0;
        var overlaps = inputMode == 0 ? camFollow.overlaps(spr) : FlxG.mouse.overlaps(spr);

        if (overlaps) {
            freakyscale = 4.5;
            textPos = spr.x + (spr.width + 30);
            endingPos = spr.x - (spr.width + 10);
            chaosPos = spr.x - (spr.width - 110);
            textAlph = 1;

            if (controls.ACCEPT)
            {
                playWeek(i);
            }
            if (spr.ID != ikonTerakhir) {
                ikonTerakhir = spr.ID;
                updateIconAnims(spr.ID);
            }
        }

        var lerpVal = FlxMath.bound(elapsed * 9, 0, 1);
        spr.scale.x = spr.scale.y = FlxMath.lerp(spr.scale.x, freakyscale, lerpVal);
        text.x = FlxMath.lerp(text.x, textPos, lerpVal);
        chaos.x = FlxMath.lerp(chaos.x, chaosPos, lerpVal);
        ending.x = FlxMath.lerp(ending.x, endingPos, lerpVal);
        chaos.alpha = ending.alpha = text.alpha = FlxMath.lerp(text.alpha, textAlph, lerpVal);
    }

    if (controls.BACK) {
        canScroll = false;
        FlxG.switchState(new MainMenuState());
    }
}

function playWeek(index:Int)
{
    if (index == 6)
    {
        trace("You can't play this song yet!");
        return;
    }

    if (index == 17)
    {
        trace("You can't play this song yet!");
        return;
    }

    if (index == 23)
    {
        trace("You can't play this song yet!");
        return;
    }

    if (index == 27)
    {
        trace("You can't play this song yet!");
        return;
    }

    var songs = freeplayData[index].split("::")[0].split("||");
    var songsData = songs.map(songName -> { name: songName, hide: false });

    var weekData = {
        name: "Freeplay Ending",
        id: "FreeplayWeek" + sprites[index].ID,
        sprite: null,
        chars: [null, null, null],
        songs: songsData,
        difficulties: ["hard"]
    };

    PlayState.loadWeek(weekData, weekData.difficulties[0]);
    PlayState.isStoryMode = false;
    FlxG.switchState(new PlayState());
}

//THANK YOU SO MUCH SYRUP
function updateIconAnims(id:Int)
{
    var animStates = [
        null,
        null,
        null,
        [[1, 1, 0], [0, 0, 0]],
        [[1, 0, 0], [0, 0, 0]],
        null,
        [[1, 1, 0], [1, 1, 1]],
        null,
        [[0, 1, 1], [0, 0, 0]],
        [[0, 1, 0], [0, 0, 0]],
        null,
        null,
        [[0, 0, 1], [0, 0, 0]],
        null,
        [[0, 0, 0], [1, 0, 0]],
        [[0, 0, 1], [1, 0, 0]],
        [[0, 0, 0], [0, 1, 0]],
        [[0, 0, 0], [0, 1, 0]],
        null,
        [[0, 0, 0], [0, 0, 0]],
        [[0, 0, 0], [0, 0, 0]],
        null,
        [[0, 0, 0], [0, 0, 0]],
        null,
        null,
        null,
        null,
        [[0, 0, 0], [0, 0, 0]],
        [[0, 0, 0], [0, 0, 0]]
    ];

    var state = animStates[id] ?? [[1, 1, 1], [1, 1, 1]];

    for (i in 0...3)
    {
        girlicons[i].animation.play(state[0][i] == 1 ? "alive" : "dead");
        boyicons[i].animation.play(state[1][i] == 1 ? "alive" : "dead");
    }

    FlxTween.cancelTweensOf(boyicons[1]);
    FlxTween.cancelTweensOf(boyicons[2]);

    if (state[1][1] == 1) {
        boyicons[1].x = FlxG.width - boyicons[1].width;
    } else {
        boyicons[1].x = FlxG.width - boyicons[1].width + 8;
    }
    if (state[1][2] == 1) {
        boyicons[2].x = FlxG.width - boyicons[2].width + 25;
    } else {
        boyicons[2].x = FlxG.width - boyicons[2].width + 37;
    }
}

function repositionRightIcons():Void {
    for (i in 0...boyicons.length) {
        var offset = (i == 2) ? 25 : 0;
        boyicons[i].x = FlxG.width - boyicons[i].width + offset;
    }
}