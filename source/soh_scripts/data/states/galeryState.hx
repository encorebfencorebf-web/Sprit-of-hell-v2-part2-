import haxe.Json;
import haxe.format.JsonParser;
import sys.io.File;
import sys.FileSystem;
import flixel.text.FlxText.FlxTextBorderStyle;
import funkin.backend.utils.CoolUtil;
import flixel.group.FlxTypedSpriteGroup;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import funkin.backend.utils.DiscordUtil;

var lo:String= Assets.getText(Paths.file("images/menu/gallery/list.json"));
var data:Array = Json.parse(lo);

var imgs:Array<FlxSprite>=[];
var imgGroup:FlxTypedSpriteGroup;
var scaleMult:Float = 1.3; // multiplyer for scale: + = more smaller, - = more bigger

var curSelected = 0;
var termuat = [];

function muat(i:Int, asal:Int) {
    if (termuat[i]) return;
    termuat[i] = true;

    var img = imgGroup.members[i];
    img.loadGraphic(Paths.image("menu/gallery/general/" + data.descGeneral[i].img));
    img.screenCenter();
    var scaling = Math.min((FlxG.width/scaleMult)/ img.width, (FlxG.height/scaleMult)/ img.height);
    img.scale.set(scaling,scaling);
    img.visible = true;

    if (i > asal) img.x = FlxG.width * 2;
    if (i < asal) img.x = (-FlxG.width * 2) - 500;
}


function create() {
    DiscordUtil.call("onMenuLoaded", ["Gallery"]);

    bg = new FlxBackdrop(Paths.image("menu/gallery/bg"), FlxAxes.X, 0,0);
    add(bg);
    bg.velocity.x = 50;
    bg.scale.set(3.0, 3.0);
    bg.setPosition(740, 250);
    // bg.shader = fisheye;

    music = FlxG.sound.play(Paths.music("sohgallery"));
    music.looped = true;

    imgGroup = new FlxTypedSpriteGroup();
    add(imgGroup);



    // gambar baru dimuat saat dibutuhkan, tidak sekaligus
    for (i in 0... data.descGeneral.length){
        var img = new FlxSprite();
        img.ID = i;
        img.visible = false;
        imgGroup.add(img);
        termuat.push(false);
    }

    arrowLeft = new FunkinSprite(FlxG.width * 0.1).loadGraphic(Paths.image('menu/gallery/arrow'));
    
    arrowRight = new FunkinSprite(FlxG.width * 0.9).loadGraphic(Paths.image('menu/gallery/arrow'));
    arrowRight.flipX = true;

    for (arrow in [arrowLeft, arrowRight])
    {
        arrow.screenCenter(FlxAxes.Y);
        arrow.antialiasing = false;
        arrow.scale.set(3, 3);
        add(arrow);
    }

    textN = new FlxText(-120,640, 1530, data.descGeneral[curSelected].name, 30);
    add(textN);
    textN.color = FlxColor.WHITE;
    textN.font = (Paths.font("ZONE.ttf"));
    textN.alignment = "center";

    textA = new FlxText(-120,20, 1530, data.descGeneral[curSelected].name, 30);
    add(textA);
    textA.color = FlxColor.WHITE;
    textA.font = (Paths.font("ZONE.ttf"));
    textA.alignment = "center";
    changeSelec(0);
    addDPad("LEFT_RIGHT");
    addButton("B");
    addDPadCamera();
    addButtonCamera();
}

function update(elapsed:Float)
{
    if (controls.BACK){
        FlxG.switchState(new MainMenuState());
    }

    if (controls.LEFT_P) changeSelec(-1);
    if (controls.RIGHT_P) changeSelec(1);

    for (arrow in [arrowLeft, arrowRight])
    {
        arrow.scale.set(
            CoolUtil.fpsLerp(arrow.scale.x, 3, 0.1),
            CoolUtil.fpsLerp(arrow.scale.y, 3, 0.1)
        );
    }
}
    

function changeSelec(change:Int)
{
    var asal = curSelected;
    curSelected += change;
	if (curSelected < 0)
		curSelected = data.descGeneral.length - 1;
	if (curSelected >= data.descGeneral.length)
		curSelected = 0;

    if (change == -1) arrowLeft.scale.set(3.5, 3.5);
    if (change == 1) arrowRight.scale.set(3.5, 3.5);

    // muat gambar yang dipilih dan tetangganya saja
    var jumlah = data.descGeneral.length;
    muat(curSelected, asal);
    muat((curSelected + 1) % jumlah, asal);
    muat((curSelected - 1 + jumlah) % jumlah, asal);

    imgGroup.forEach(function(spr:FlxSprite){
        if (!termuat[spr.ID]) return;
        FlxTween.cancelTweensOf(spr);
        if (curSelected == spr.ID){
            FlxTween.tween(spr, {x: (FlxG.width / 2) - (spr.width / 2)}, 0.5, {ease: FlxEase.quartInOut});
        } 
        else if(curSelected < spr.ID){
            FlxTween.tween(spr, {x: (FlxG.width * 2)}, 0.5, {ease: FlxEase.quartInOut});
        } 
        else if(curSelected > spr.ID){
            FlxTween.tween(spr, {x: (-FlxG.width * 2) - 500}, 0.5, {ease: FlxEase.quartInOut});
        } 
    });
        textN.text = data.descGeneral[curSelected].name;
        textA.text = "" + data.descGeneral[curSelected].artist;
}