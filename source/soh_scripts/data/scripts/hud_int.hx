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
var timerColorBar:Int = 0;
var coloToTweenForDAD = 0;
var coloToTweenForBF = 0;

function create() {
    var curSong = PlayState.instance.curSong;

    add(songTime = new FlxText(0, 50, FlxG.width, null));
    songTime.setFormat(Paths.font("PIXEL.ttf"), 20, 0xFFF9FEB1, "center", FlxTextBorderStyle.OUTLINE, 0xFFF98862);
    songTime.borderSize = 2;
    songTime.camera = camHUD;
    songTime.alpha = 0;

    add(songTitleTxt = new FlxText(0, 20, FlxG.width, curSong));
    songTitleTxt.setFormat(Paths.font("PIXEL.ttf"), 15, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF878787);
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

    bf = new FlxSprite(0, 0, Paths.image("hud/interstellar lol/health barBF"));
    bf.color = boyfriend.iconColor;
    insert(members.indexOf(healthBar), bf);

    dadbar = new FlxSprite(0, 0, Paths.image("hud/interstellar lol/health barBF"));
    dadbar.color = dad.iconColor;
    dadbar.flipX = true;
    insert(members.indexOf(healthBar), dadbar);

    barBG = new FlxSprite(0, 0, Paths.image("hud/interstellar lol/health bar"));
    insert(members.indexOf(healthBar), barBG);

    newIconP1 = new FunkinSprite(10, FlxG.height-175);
    newIconP1.frames = Paths.getSparrowAtlas("hud/interstellar lol/icons");
    newIconP1.animation.addByPrefix("idle", "icons amy idle", 9, true);
    newIconP1.animation.addByPrefix("lose", "icons amy lose", 9, false);
    newIconP1.animation.addByPrefix("trans", "icons amy tran", 9, false);
    newIconP1.playAnim("idle");
    newIconP1.camera = camHUD;
    newIconP1.scale.set(0.2, 0.2);
    newIconP1.updateHitbox();
    newIconP1.antialiasing = false;
    insert(members.indexOf(healthBar), newIconP1);

    newIconP2 = new FunkinSprite(669, FlxG.height-175);
    newIconP2.frames = Paths.getSparrowAtlas("hud/interstellar lol/icons");
    newIconP2.animation.addByPrefix("idle", "icons execun idle", 9, true);
    newIconP2.animation.addByPrefix("lose", "icons execun lose", 9, false);
    newIconP2.animation.addByPrefix("trans", "icons execun tran", 9, false);
    newIconP2.playAnim("idle");
    newIconP2.camera = camHUD;
    newIconP2.scale.set(0.2, 0.2);
    newIconP2.updateHitbox();
    newIconP2.antialiasing = false;
    insert(members.indexOf(healthBar), newIconP2);

    for (i in [barBG, dadbar, bf]){
        i.antialiasing = false;
        i.camera = camHUD;
        i.setPosition(215, FlxG.height-150);
    }

    iconP1.visible = iconP2.visible = false;
}

var lastSec:Int = -1;
var clipBar = new FlxRect();
var lastHealth:Float = -1;

function update(elapsed:Float) {
    var sec = Std.int(inst.time / 1000);
    if (sec != lastSec) {
        lastSec = sec;
        songTime.text = FlxStringUtil.formatTime(sec);
    }
    updateIconState();
    updateHealth();
}

function postUpdate(elapsed) {
    timerColorBar -= 1;
	if (timerColorBar == 0) {
		FlxTween.color(dadbar, 0.0001, dadbar.color, coloToTweenForDAD);
		FlxTween.color(bf, 0.0001, bf.color, coloToTweenForBF);
	}
}

function onSongStart() {
    FlxTween.tween(songTime, {alpha: 1}, 0.5);
    FlxTween.tween(songTitleTxt, {alpha: 1}, 0.5);
}

function updateHealth() {
    var h = FlxMath.bound(health, 0, 2);
    if (h == lastHealth) return;
    lastHealth = h;
    clipBar.set(0, 0, (2 - h) / 2 * dadbar.width, dadbar.height);
    dadbar.clipRect = clipBar;
}

function onEvent(e) {
    if (e.event.name == "Change Character") {
        timerColorBar = 20;
        coloToTweenForBF = boyfriend.iconColor;
        coloToTweenForDAD = dad.iconColor;
    }
}

function tweenCustom(colo) FlxTween.color(dadbar, 1.0, dadbar.color, colo);

function onNoteCreation(event) event.noteSprite = 'notelol';
function onStrumCreation(event) event.sprite = 'notelol';

function updateIconState() {
    if (health < 0.2) {
        if (newIconP1.animation.name == "idle") {
            newIconP1.playAnim("trans", false, "NONE", false);
            newIconP1.animation.finishCallback = function() newIconP1.playAnim("lose");
        }
    } else {
        if (newIconP1.animation.name == "lose") {
            newIconP1.playAnim("trans", false, "NONE", true);
            newIconP1.animation.finishCallback = function() newIconP1.playAnim("idle");
        }
    }

    if (health > 1.8) {
        if (newIconP2.animation.name == "idle") {
            newIconP2.playAnim("trans", false, "NONE", false);
            newIconP2.animation.finishCallback = function() newIconP2.playAnim("lose");
        }
    } else {
        if (newIconP2.animation.name == "lose") {
            newIconP2.playAnim("trans", false, "NONE", true);
            newIconP2.animation.finishCallback = function() newIconP2.playAnim("idle");
        }
    }
}
