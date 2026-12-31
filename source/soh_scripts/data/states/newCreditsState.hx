import flixel.addons.display.FlxBackdrop;
import flixel.FlxObject;
import flixel.text.FlxTextBorderStyle;
import funkin.backend.utils.DiscordUtil;

final data:Array = Json.parse(Assets.getText(Paths.json('credits')));
static var textGroup:FlxTypedGroup;
static var iconGroup:FlxTypedGroup;
static var charGroup:FlxTypedGroup;
var curSelected:Bool;
var rolesArray:Array = ["director", "artist", "musician", "coder", "charter", "misc"];
var music:FlxSound = new FlxSound();

function create() {
    DiscordUtil.call("onMenuLoaded", ["Credits"]);

    // credit port, masuk ke daftar paling bawah (tidak perlu edit credits.json)
    data.credits.push({name: "BF.EXE_OPT", icon: "cbf", role: "coder", desc: "Port Optimized By BF.EXE_OPT", link: null});
    
    music = FlxG.sound.play(Paths.music("sohcredit"));
    music.looped = true;

    add(sky = new FlxSprite(-500, -200, Paths.image("menu/credits/sky")));
    sky.scrollFactor.set(0, 0.03);

    add(sea = new FlxSprite(-100, 300, Paths.image("menu/credits/sea")));
    sea.scrollFactor.set(0, 0.010);

    add(mountains = new FlxSprite(-300, 150, Paths.image("menu/credits/mountains")));
    mountains.scrollFactor.set(0, 0.010);

    add(clouds = new FlxBackdrop(Paths.image("menu/credits/clouds"), FlxAxes.X));
    clouds.y = 500;
    clouds.velocity.x = 25;
    clouds.scrollFactor.set(0, 0.040);
    clouds.scale.set(3, 3);

    add(blackObj = new FlxSprite().makeSolid(FlxG.width, FlxG.height, 0x66000000));
    blackObj.scrollFactor.set();

    add(charGroup = new FlxTypedGroup());

    for (i in 0...rolesArray.length) {
        var char = new FlxSprite(0, 0, Paths.image("menu/credits/" + rolesArray[i]));
        char.scrollFactor.set();
        char.scale.set(0.8, 0.8);
        char.updateHitbox();
        char.antialiasing = true;
        char.ID = i;
        charGroup.add(char);
    }

    add(textGroup = new FlxTypedGroup());
    add(iconGroup = new FlxTypedGroup());
    
    for (i in 0...data.credits.length) {
        var text = new FlxText(50, -500 + (i*100), FlxG.width - 100, data.credits[i].name);
        text.setFormat(Paths.font("Fnf-Regular.ttf"), 70, FlxColor.WHITE, "right", FlxTextBorderStyle.OUTLINE, 0xFF777777);
        text.borderSize = 5;
        text.borderQuality = 0; // garis tepi jauh lebih ringan digambar
        text.ID = i;
        textGroup.add(text);

        var icon = new HealthIcon();
        icon.scrollFactor.set(1, 1);

        iconGroup.add(icon);
        icon.ID = i;

        icon.setIcon(data.credits[i].icon);
        icon.setPosition(FlxG.width + 10, text.y-40);
    }

    add(descBG = new FlxSprite().makeSolid(50, 50, 0xAA000000));
    descBG.scrollFactor.set();

    add(descTxt = new FlxText(0, 0, 0, null));
    descTxt.setFormat(Paths.font("HUD.ttf"), 20, FlxColor.WHITE, "left");
    descTxt.scrollFactor.set();
    descTxt.setPosition(40, FlxG.height-descTxt.height-35);

    descBG.setPosition(25, FlxG.height-descBG.height-25);

    camFollowPos = new FlxObject(FlxG.width/2, 0, 1, 1);
	FlxG.camera.follow(camFollowPos);
    
    selectPeep();

    addDPad("UP_DOWN");
    addButton("A_B");
    addDPadCamera();
    addButtonCamera();
}

function update(elapsed:Float) {
    if (controls.BACK) FlxG.switchState(new MainMenuState());
    if (controls.DOWN_P) selectPeep(1);
    if (controls.UP_P) selectPeep(-1);
    if (controls.ACCEPT && data.credits[curSelected].link != null) CoolUtil.openURL(data.credits[curSelected].link); 

    
    var lerpValue = 0.2;
    textGroup.forEach(function(text:FlxText) {
        var pos = (text.ID == curSelected) ? -80 : 50;
        text.x = lerp(text.x, pos, lerpValue);
    });
    iconGroup.forEach(function(icon) {
        var pos = (icon.ID == curSelected) ? FlxG.width - 180 : FlxG.width;
        icon.x = lerp(icon.x, pos, lerpValue);
    });

    camFollowPos.y = lerp(camFollowPos.y, camY, 0.1);
}

var lastRole = 0;
var camY = 0;
function selectPeep(change:Int = 0) {
    curSelected = FlxMath.wrap(curSelected + change, 0, data.credits.length-1);

    if (change != null) FlxG.sound.play(Paths.sound("selectbasic"));
    
    camY = textGroup.members[curSelected].y+15;

    descTxt.text = data.credits[curSelected].desc;
    descBG.setGraphicSize(descTxt.width+26, 50);
    descBG.updateHitbox();

    textGroup.forEach(function(text:FlxText) {
        text.alpha = (text.ID == curSelected) ? 1 : 0.25;
        text.color = (text.ID == curSelected) ? FlxColor.YELLOW : FlxColor.WHITE;
        text.borderColor = (text.ID == curSelected) ? 0xFF6D6D06 : 0xFF777777;
    });

    charGroup.forEach(function(spr:FlxSprite) {
        //i would use an array for that but im lazy
        switch (spr.ID) {
            case 0:
                spr.setPosition(0, 115);
                spr.scale.set(1.1, 1.1);
            case 1:
                spr.setPosition(50, 85);
                spr.scale.set(1.0, 1.0);
            case 2:
                spr.setPosition(0, 100);
                spr.scale.set(1.0, 1.0);
            case 3:
                spr.setPosition(50, 100);
                spr.scale.set(1.0, 1.0);
            case 4:
                spr.setPosition(-25, 112);
                spr.scale.set(1.0, 1.0);
            case 5:
                spr.setPosition(100, 90);
                spr.scale.set(1.05, 1.05);
        }
        
        

        if (rolesArray[spr.ID] == data.credits[curSelected].role) {
            spr.alpha = 1;
            
            if (lastRole != spr.ID) {
                lastRole = spr.ID;
                FlxTween.cancelTweensOf(spr);
                spr.y += 50;
                FlxTween.tween(spr, {y: spr.y-50}, 0.5, {ease: FlxEase.expoOut});
            }

        } else spr.alpha = 0.001;

    });
}