import flixel.util.FlxGradient;
import funkin.options.TreeMenu;
import funkin.options.OptionsMenu;
import funkin.editors.charter.Charter;
import funkin.backend.MusicBeatState;
import flixel.addons.display.FlxBackdrop;

var curSelected = 0;
var funnyBreak:FlxSprite;
function create() {
    camera = new FlxCamera();
    camera.bgColor = 0;
    FlxG.cameras.add(camera, false);

    
    funnyBreak = new FlxSprite(0, 0).loadGraphic(Paths.image("pause/break"));
    funnyBreak.x = FlxG.width - funnyBreak.width;
    funnyBreak.alpha = 0;
    funnyBreak.setGraphicSize(funnyBreak.width, FlxG.height);
    funnyBreak.updateHitbox();

    var gradient = FlxGradient.createGradientFlxSprite(FlxG.width - funnyBreak.width, FlxG.height, [FlxColor.BLACK,FlxColor.BLACK, FlxColor.fromRGB(75, 0, 14), FlxColor.fromRGB(168, 0, 30)], 1, 90, true);
    add(gradient);
    gradient.x -= FlxG.width - funnyBreak.width;
    FlxTween.tween(gradient, {x: 0}, 0.2, {ease: FlxEase.cubeOut});

    var gradient = FlxGradient.createGradientFlxSprite(FlxG.width - gradient.width, FlxG.height, [FlxColor.fromRGB(75, 0, 14), FlxColor.fromRGB(168, 0, 30)], 1, -90, true);
    gradient.alpha = 0;
    gradient.x = FlxG.width - funnyBreak.width;
    FlxTween.tween(gradient, {alpha: 0.7}, 0.3, {ease: FlxEase.cubeOut});
    add(gradient);

    var peak = new FlxSprite(FlxG.width).loadGraphic(Paths.image("pause/sonic"));
    peak.scale.set(0.85, 0.85);
    peak.screenCenter(FlxAxes.Y);
    peak.y += 20;
    add(peak);
    FlxTween.tween(peak, {x: (FlxG.width - funnyBreak.width) - 40}, 1.5, {ease: FlxEase.expoOut, startDelay: 0.3});

    add(funnyBreak);

    var gradient = FlxGradient.createGradientFlxSprite(FlxG.width - gradient.width, FlxG.height, [FlxColor.fromRGB(75, 0, 14), FlxColor.fromRGB(168, 0, 30)], 1, 90, true);
    gradient.alpha = 0;
    gradient.x = FlxG.width - funnyBreak.width;
    FlxTween.tween(gradient, {alpha: 0.3}, 0.3, {ease: FlxEase.cubeOut, startDelay: 0.2});
    add(gradient);

    var blackBorder = new FlxSprite((FlxG.width - gradient.width) + 25, -50).makeGraphic(FlxG.width - gradient.width, 50, 0xFF000000);
    add(blackBorder);
    FlxTween.tween(blackBorder, {y: 0}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.4});

    var blackBorder = new FlxSprite((FlxG.width - gradient.width) + 25, FlxG.height).makeGraphic(FlxG.width - gradient.width, 50, 0xFF000000);
    add(blackBorder);
    FlxTween.tween(blackBorder, {y: FlxG.height - 50}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.4});

    var spikeTop = new FlxBackdrop(Paths.image("pause/spike"), FlxAxes.X, -10,0);
    spikeTop.scale.set(0.5, 0.5);
    spikeTop.updateHitbox();
    spikeTop.y = -50;
    spikeTop.x = (FlxG.width - gradient.width) + 25;
    spikeTop.velocity.x = 70;
    add(spikeTop);

    var spikeBot = new FlxBackdrop(Paths.image("pause/spike"), FlxAxes.X, -10,0);
    spikeBot.flipY = true;
    spikeBot.scale.set(0.5, 0.5);
    spikeBot.updateHitbox();
    spikeBot.y = FlxG.height;
    spikeBot.x = (FlxG.width - gradient.width) + 25;
    spikeBot.velocity.x = 70;
    add(spikeBot);

    FlxTween.tween(spikeTop, {y: 50}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.5});
    FlxTween.tween(spikeBot, {y: FlxG.height - 100}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.5});

    var cool = new FlxSprite((FlxG.width - funnyBreak.width) - 5, -FlxG.height).makeGraphic(10, FlxG.height, 0xFFFFFFFF);
    add(cool);
    FlxTween.tween(cool, {y: 0}, 0.1, {ease: FlxEase.cubeOut, startDelay: 0.1});

    var cool = new FlxSprite((FlxG.width - funnyBreak.width) - 2.5, -FlxG.height).makeGraphic(5, FlxG.height, 0xFF000000);
    FlxTween.tween(cool, {y: 0}, 0.1, {ease: FlxEase.cubeOut, startDelay: 0.2});
    add(cool);

    FlxTween.tween(funnyBreak, {alpha: 1}, 1, {ease: FlxEase.cubeOut, startDelay: 0.2});
      addDPad("UP_DOWN");
    addButton("A");
    addDPadCamera();
    addButtonCamera();
}

var music:FlxSound = new FlxSound();
var resume:FlxSprite;
var restart:FlxSprite;
var options:FlxSprite;
var exit:FlxSprite;

function postCreate() {
    var gradient = FlxGradient.createGradientFlxSprite(FlxG.width - funnyBreak.width - 5, FlxG.height, [FlxColor.BLACK,FlxColor.BLACK, FlxColor.fromRGB(75, 0, 14), FlxColor.fromRGB(168, 0, 30)], 1, 90, true);
    gradient.x -= FlxG.width - funnyBreak.width - 5;
    
    add(gradient);

    resume = new FlxSprite();
    resume.frames = Paths.getSparrowAtlas("pause/resume");
    resume.animation.addByPrefix("sel", "resume sel", 1, false, false, false);
    resume.animation.addByPrefix("unsel", "resume unsel", 1, false, false, false);
    resume.animation.play("sel");
    resume.scale.set(0.45, 0.45);
    resume.updateHitbox();
    resume.x = 90;
    resume.y = 20;
    add(resume);
    
    restart = new FlxSprite();
    restart.frames = Paths.getSparrowAtlas("pause/restart");
    restart.animation.addByPrefix("sel", "restart sel", 1, false, false, false);
    restart.animation.addByPrefix("unsel", "restart unsel", 1, false, false, false);
    restart.animation.play("unsel");
    restart.scale.set(0.45, 0.45);
    restart.updateHitbox();
    restart.x = 90;
    restart.y = 190;
    add(restart);
    
    options = new FlxSprite();
    options.frames = Paths.getSparrowAtlas("pause/options");
    options.animation.addByPrefix("sel", "options sel", 1, false, false, false);
    options.animation.addByPrefix("unsel", "options unsel", 1, false, false, false);
    options.animation.play("unsel");
    options.scale.set(0.45, 0.45);
    options.updateHitbox();
    options.x = 90;
    options.y = 370;
    add(options);
    
    exit = new FlxSprite();
    exit.frames = Paths.getSparrowAtlas("pause/exit");
    exit.animation.addByPrefix("sel", "exit sel", 1, false, false, false);
    exit.animation.addByPrefix("unsel", "exit unsel", 1, false, false, false);
    exit.animation.play("unsel");
    exit.scale.set(0.4, 0.4);
    exit.updateHitbox();
    exit.x = 120;
    exit.y = 530;
    add(exit);

    resume.x = restart.x = options.x = exit.x = -500;

    FlxTween.tween(gradient, {x: 0}, 0.2, {ease: FlxEase.cubeOut});
    new FlxTimer().start(0.1, function(_) {
        FlxTween.tween(resume, {x: 90}, 0.5, {ease: FlxEase.cubeOut});
        FlxTween.tween(restart, {x: 90}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.05});
        FlxTween.tween(options, {x: 90}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.1});
        FlxTween.tween(exit, {x: 120}, 0.5, {ease: FlxEase.cubeOut, startDelay: 0.15});
    });

    
    music = FlxG.sound.play(Paths.music("soh-pause"));
    music.looped = true;
    music.volume = 0;
    music.fadeIn(1);
    if (Options.gameplayShaders) camera.addShader(oldTv);
}
var oldTv = new CustomShader('cine');

function update(elapsed) {
    if (controls.UP_P){
        changeSelection(-1);
    }
    if (controls.DOWN_P){
        changeSelection(1);
    }

    if (controls.ACCEPT)
    {
        switch(curSelected)
        {
            case 0:
                music.kill();
                close();
            case 1:
                music.fadeOut(1, 0);
                FlxG.cameras.fade(1);
                new FlxTimer().start(1, function(_) {
                    state.registerSmoothTransition();
                    FlxG.resetState();
                });
            case 2:
                music.fadeOut(0.35, 0);
                TreeMenu.lastState = PlayState;
                FlxG.switchState(new OptionsMenu());
            case 3:
                if (PlayState.chartingMode && Charter.undos.unsaved)
                    state.saveWarn(false);
                else {
                    //PlayState.resetSongInfos();
                    if (Charter.instance != null) Charter.instance.__clearStatics();
    
                    // prevents certain notes to disappear early when exiting  - Nex
                    state.strumLines.forEachAlive(function(grp) grp.notes.__forcedSongPos = Conductor.songPosition);

                    if (PlayState.isStoryMode)
                    {
                        FlxG.switchState(new StoryMenuState());
                    } else {
                        music.fadeOut(1, 0);
                        MusicBeatState.skipTransOut = MusicBeatState.skipTransIn = true;
                        var bg = new FlxBackdrop(Paths.image("menu/mainmenu/bg"), FlxAxes.XY, 0,0);
                        bg.scale.set(1, 1); // bg.png sudah dikecilkan ke 20%
                        add(bg);
                        bg.alpha = 0;
                        bg.velocity.x = 50;
                        bg.velocity.y = 50;
                        FlxTween.tween(bg, {alpha: 1}, 1, {ease: FlxEase.cubeOut, startDelay: 0, onComplete: function(_)
                        {
                            FlxG.switchState(new FreeplayState());
                        }});
                    }
                }
        }
    }
}

function changeSelection(select:Int)
{
    FlxG.sound.play(Paths.sound("selectbasic"));
    curSelected += select;

    if (curSelected > 3)
        curSelected = 0;
    else if (curSelected < 0)
        curSelected = 3;

    var options = [resume, restart, options, exit];
    for (i in 0...options.length)
    {
        var spr = options[i];
        spr.animation.play(i == curSelected ? "sel" : "unsel");
    }
}

/*function destroy() {
    if(FlxG.cameras.list.contains(camera))
        FlxG.cameras.remove(camera, false);
}*/