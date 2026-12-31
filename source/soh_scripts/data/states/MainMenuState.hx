import Sys;
import flixel.FlxObject;
import flixel.effects.FlxFlicker;
import funkin.editors.ui.UIState;
import funkin.options.OptionsMenu;
import funkin.editors.EditorPicker;
import funkin.menus.ModSwitchMenu;
import funkin.backend.MusicBeatState;
import funkin.menus.credits.CreditsMain;
import flixel.group.FlxTypedSpriteGroup;
import flixel.addons.display.FlxBackdrop;
import funkin.backend.utils.DiscordUtil;

var chars:Array<String> = ["exeller","amy", "knux", "eggman", "sally", "tails", "cream"];
var optionShit:Array<String> = ["story", "freeplay", "gallery", "credit", "discord", "option", "exit"];
static var charGroup:FlxTypedGroup;
static var butonGroup:FlxTypedGroup;
var curSelect:Int = 0;
var camFollow:FlxObject;
var oldTv:CustomShader = new CustomShader('cine');
var time:Float = 0.0;
var music:FlxSound = new FlxSound();
var canSelect:Bool = true;

function create() {
    DiscordUtil.call("onMenuLoaded", ["Main Menu"]);

    music = FlxG.sound.play(Paths.music("sohmainmenufinal"));
    music.looped = true;
    
    add(bg = new FlxBackdrop(Paths.image("menu/mainmenu/bg"), FlxAxes.XY, 0,0));
    bg.scale.set(1, 1); // bg.png sudah dikecilkan ke 20%
    bg.antialiasing = true;
    bg.velocity.x = 50;
    bg.velocity.y = 50;

    add(camFollow = new FlxObject(800, 0, 1, 1));
    camFollow.screenCenter();
    FlxG.camera.follow(camFollow, null, 0.06);
    if (Options.gameplayShaders) FlxG.camera.addShader(oldTv);

    camera.zoom = 5;
    FlxTween.num(camera.zoom, camera.zoom = 1, 0.3, {ease: FlxEase.sineOut}, function(idk) camera.zoom = defaultCamZoom = idk);
     addDPad("UP_DOWN");
    addButton("A_B");
    addDPadCamera();
    addButtonCamera();
}

function postCreate() {
    loadChar();
    loadButton();
    loadBG();
    changeSelection();
}

function update(elapsed:Float) {
    if (Options.gameplayShaders) {
        time += elapsed;
        oldTv.iTime = time;
    }

    if (canSelect == true) {
        // rahasia: sentuh pojok kiri atas untuk masuk ke toko
        if (FlxG.mouse.justPressed && FlxG.mouse.screenX < 200 && FlxG.mouse.screenY < 120) {
            canSelect = false;
            FlxG.switchState(new ModState('TokoState'));
            return;
        }
        if (controls.UP_P) changeSelection(-1);
        if (controls.DOWN_P) changeSelection(1);
        if (controls.ACCEPT) loadState();
        if (controls.BACK) {
            CoolUtil.playMenuSFX(2);
            music.fadeOut(0.35, 0);
            new FlxTimer().start(0.5, ()-> FlxG.switchState(new TitleState()));
        }
    }
}

function changeSelection(select:Int = 0) {
    var oldShit = charGroup.members[curSelect];

    curSelect = FlxMath.wrap(curSelect + select, 0, optionShit.length-1);

    if (select != null) FlxG.sound.play(Paths.sound("selectbasic"));

    var newSpr = charGroup.members[curSelect];

    FlxTween.cancelTweensOf(oldShit);
    FlxTween.tween(oldShit, {alpha: 0.001}, 0.35, {ease: FlxEase.quartInOut});
    FlxTween.tween(oldShit, {y: 900}, 0.5, {ease: FlxEase.quartInOut});

    FlxTween.cancelTweensOf(newSpr);
    FlxTween.tween(newSpr, {y: (FlxG.height / 2) - (newSpr.height / 2)+ 36, alpha:1}, 0.5, {ease: FlxEase.quartInOut});

    butonGroup.forEach(function(spr:FlxSprite) {
        spr.animation.play('idle');

        if (spr.ID == curSelect) {
            spr.animation.play('select');
            var mid = spr.getGraphicMidpoint();
            camFollow.setPosition(camFollow.x, mid.y +150);

            FlxTween.cancelTweensOf(spr);
            FlxTween.tween(spr, {x: 230}, 0.5, {ease: FlxEase.expoInOut});
        } else {
            FlxTween.cancelTweensOf(spr);
            FlxTween.tween(spr, {x: 200}, 0.5, {ease: FlxEase.expoInOut});
        }
    });
}

function loadState() {
    if (optionShit[curSelect] == 'discord') {
        CoolUtil.openURL("https://discord.gg/GJGxnGwqKR"); //change URL to discord link
        return;
    }
    canSelect = false;
    music.fadeOut(0.45, 0);
    FlxG.sound.play(Paths.sound("pressmain"));

    new FlxTimer().start(0.5, function() {
        FlxTween.tween(blueBar, {y: 1000}, 1.5, {ease: FlxEase.cubeInOut});
        FlxTween.tween(redBar, {y: -1000}, 1.5, {ease: FlxEase.cubeInOut});
        FlxTween.tween(midelBar, {x: 2000}, 1.5, {ease: FlxEase.cubeInOut});
        if (optionShit[curSelect] != 'freeplay') FlxTween.tween(bg, {alpha: 0}, 1.25);
    });

    charGroup.forEach(function(spr:FlxSprite) {
        if (curSelect != spr.ID) spr.visible = false;
        new FlxTimer().start(0.5, ()-> FlxTween.tween(spr, {y: 2000}, 1.75, {ease: FlxEase.cubeInOut}));
    });

    butonGroup.forEach(function(spr:FlxSprite) {
        new FlxTimer().start(0.5, ()-> FlxTween.tween(spr, {x: -1000}, 1.5, {ease: FlxEase.cubeInOut}));

        if (curSelect != spr.ID)
            FlxTween.tween(spr, {alpha: 0.5}, 1, {onComplete: ()-> spr.kill()});
        else
            FlxFlicker.flicker(spr, 1.5, 0.06, false, false, function(flick:FlxFlicker) {
                switch (optionShit[curSelect]) {
                    case 'story': FlxG.switchState(new StoryMenuState());
                    case 'freeplay':
                        MusicBeatState.skipTransOut = MusicBeatState.skipTransIn = true;
                        FlxG.switchState(new FreeplayState());
                    case 'gallery': FlxG.switchState(new ModState ('galeryState'));
                    case 'credit': FlxG.switchState(new ModState('newCreditsState'));
                    case 'code': FlxG.switchState(new UIState(true, "codeState"));
                    case 'option': FlxG.switchState(new OptionsMenu());
                    case 'exit': Sys.exit(0);
                    default: FlxG.resetState();
                }
            });
    });
}

function loadChar() {
    add(charGroup = new FlxTypedSpriteGroup());
    charGroup.scrollFactor.set();

    for (i in 0...chars.length) {
        var car = new FlxSprite(250, 900);
        car.frames = Paths.getSparrowAtlas("menu/mainmenu/char/" + chars[i]);
        car.animation.addByPrefix('accept', chars[i], 24);
        car.animation.play("accept");
        car.antialiasing = true;
        car.drawComplex(FlxG.camera);
        car.ID = i;
        car.origin.set(car.width / 2, car.height / 2);

        car.alpha = 0.001;
        charGroup.add(car);

        switch (car.ID) {
            case 0:
                car.x = 740;
                car.scale.set(2, 2);
            case 1:
                car.scale.set(1.05, 1.05);
                car.x = 600;
            case 2:
                car.x = 670;
                car.scale.set(1.05, 1.05);
            case 3:
                car.x = 450;
                //car.scale.set(1, 1);
            case 4:
                car.x = 655;
                car.scale.set(1.1, 1.1);
            case 5:
                car.x = 650;
                car.scale.set(1.1, 1.1);
            case 6:
                car.x = 580;
                //car.scale.set(.54, .54);
        }
    }
}

function loadBG() {
    add(midelBar = new FlxBackdrop(Paths.image("menu/mainmenu/whiteBar"), FlxAxes.Y, 0,0));
    midelBar.velocity.y = 200;
    midelBar.setPosition(1200,0);
    midelBar.antialiasing = true;
    midelBar.scale.set(1.8,1.8);

    add(blueBar = new FlxBackdrop(Paths.image("menu/mainmenu/blueBar"), 1, 0,0));
    blueBar.velocity.x = 100;
    blueBar.setPosition(0,570);
    blueBar.antialiasing = true;
    blueBar.scale.set(1.8,1.8);

    add(redBar = new FlxBackdrop(Paths.image("menu/mainmenu/redBar"), 1, 0,0));
    redBar.velocity.x = -100;
    redBar.setPosition(0,-50);
    redBar.antialiasing = true;
    redBar.scale.set(1.8,1.8);
    
    for (i in [redBar, blueBar, midelBar, bg]) i.scrollFactor.set(0,0);
}

function loadButton(){
    butonGroup = new FlxTypedSpriteGroup();
    add(butonGroup);

    for (i in 0...optionShit.length) {
        var buton = new FlxSprite(150, i*100+100).loadGraphic(Paths.image("menu/mainmenu/button/" + optionShit[i]), true, 169, 32);
        buton.animation.add("idle", [0], 0, true);
        buton.animation.add("select", [1], 0, true);
        buton.scale.set(2.5, 2.5);
        buton.scrollFactor.set(0, 0.8);
        buton.antialiasing = false;
        buton.ID = i;
        butonGroup.add(buton);
    }
}