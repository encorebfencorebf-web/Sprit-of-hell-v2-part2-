import funkin.game.PlayState;
import flixel.text.FlxTextBorderStyle;
import flixel.math.FlxRect;
import flixel.ui.FlxBar;
import flixel.ui.FlxBarFillDirection;
import flixel.util.FlxStringUtil;

public var bf:FlxSprite;
public var dadbar:FlxSprite;
public var barBG:FlxSprite;

var offset:Int = 400;
var timerMissIcons:Int = 0;
var timerColorBar:Int = 0;
var coloToTweenForDAD = 0;
var coloToTweenForBF = 0;

doIconBop = false;

function create() {
    var curSong = PlayState.instance.curSong;

    add(songTime = new FlxText(0, 50, FlxG.width, null));
    songTime.setFormat(Paths.font("Fnf-Regular.ttf"), 50, 0xFFF9FEB1, "center", FlxTextBorderStyle.OUTLINE, 0xFFF98862);
    songTime.borderSize = 2;
    songTime.camera = camHUD;
    songTime.alpha = 0;

    add(songTitleTxt = new FlxText(0, 20, FlxG.width, curSong));
    songTitleTxt.setFormat(Paths.font("Fnf-Regular.ttf"), 30, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF878787);
    songTitleTxt.borderSize = 2;
    songTitleTxt.camera = camHUD;
    songTitleTxt.alpha = 0;

    if (dad.extra["colorText"] != null && dad.extra["bords"] != null) {
        songTitleTxt.color = Std.int(dad.extra["colorText"]);
        songTitleTxt.borderColor = Std.int(dad.extra["bords"]);
    }
}

function postCreate() {
    coloToTweenForBF = boyfriend.iconColor;
    coloToTweenForDAD = dad.iconColor;

    for (obj in [scoreTxt, accuracyTxt, missesTxt, healthBarBG]) obj.kill();
    healthBar.visible = false;

    bf = new FlxSprite(500, 600, Paths.image("hud/healthBarBf"));
    bf.color = boyfriend.iconColor;
    insert(members.indexOf(healthBar), bf);

    dadbar = new FlxSprite(500, 600, Paths.image("hud/healthBarBf"));
    dadbar.color = dad.iconColor;
    insert(members.indexOf(healthBar), dadbar);

    barBG = new FlxSprite(-240, 470, Paths.image("hud/healthBarOV"));
    insert(members.indexOf(healthBar), barBG);

    for (i in [barBG, dadbar, bf]){
        i.antialiasing = true;
        i.camera = camHUD;
        i.scale.set(0.4, 0.4);
        i.setPosition(-600,460);
    }
}

var lastSec:Int = -1;
function update(elapsed:Float) {
    var sec = Std.int(inst.time / 1000);
    if (sec == lastSec) return;
    lastSec = sec;
    songTime.text = FlxStringUtil.formatTime(sec);
}

function postUpdate(elapsed) {
    iconP1.x = 750;
    iconP2.x = 40;
    iconP1.y = 550;
    iconP2.y = 550;

    for (i in [iconP1, iconP2]) i.scale.set(FlxMath.lerp(i.scale.x, 1, elapsed*5), FlxMath.lerp(i.scale.y, 1, elapsed*5));

    timerColorBar -= 1;
	if (timerColorBar == 0) {
		FlxTween.color(dadbar, 0.0001, dadbar.color, coloToTweenForDAD);
		FlxTween.color(bf, 0.0001, bf.color, coloToTweenForBF);
	}
	iconP1.animation.curAnim.curFrame = (timerMissIcons > 0) ? 1 : 0;
	timerMissIcons --;
    updateHealth();
}

function onSongStart() {
    FlxTween.tween(songTime, {alpha: 1}, 0.5);
    FlxTween.tween(songTitleTxt, {alpha: 1}, 0.5);
}

function beatHit(curBeat) for (i in [iconP1, iconP2]) i.scale.set(1.25, 1.25);

var clipBar = new FlxRect();
var lastHealth:Float = -1;

function updateHealth() {
    if (health == lastHealth) return;
    lastHealth = health;
    clipBar.set(offset, 0, (2 - health) / 2 * (dadbar.width - (offset * 2)), dadbar.height);
    dadbar.clipRect = clipBar;
}

function onPlayerMiss(daChar:String = 'bf') timerMissIcons = 80;

function onEvent(e) {
    if (e.event.name == "Change Character") {
        timerColorBar = 20;
        coloToTweenForBF = boyfriend.iconColor;
        coloToTweenForDAD = dad.iconColor;
    }
}

function tweenCustom(colo) FlxTween.color(dadbar, 1.0, dadbar.color, colo);

function onNoteCreation(event) event.noteSprite = 'bloodyNOTE_assets';
function onStrumCreation(event) event.sprite = 'bloodyNOTE_assets';