import funkin.game.PlayState;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxTextFormatMarkerPair;
import flixel.text.FlxTextFormat;
import flixel.math.FlxRect;
import flixel.ui.FlxBar;
import flixel.ui.FlxBarFillDirection;

var txt:Array<String> = ["MISS: ", "TIME: ", "SCORE: ", "ACCURACY: "];
static var screamerCounter:Int = 0;

var missNum:FlxText;
var timeNum:FlxText;
var scoreNum:FlxText;
var accNum:FlxText;

var lastMiss = null;
var lastTime = null;
var lastScore = null;
var lastAcc = null;

// lebar 0 = ukuran otomatis (jauh lebih ringan daripada 5000)
function buatTeks(x, baris, isi) {
    var t = new FlxText(x, baris * 45 + 530, 0, isi, 45);
    t.font = Paths.font("sonic-1-hud-font.ttf");
    t.borderStyle = FlxTextBorderStyle.OUTLINE;
    t.borderSize = 1.5;
    t.cameras = [camHUD];
    add(t);
    return t;
}

function postCreate() {
    healthBar.visible = healthBarBG.visible = accuracyTxt.visible = missesTxt.visible = scoreTxt.visible = false;

    for (i in 0...txt.length) buatTeks(50, i, txt[i]).color = FlxColor.YELLOW;

    missNum = buatTeks(170, 0, "0");
    timeNum = buatTeks(170, 1, "0:00");
    scoreNum = buatTeks(190, 2, "0");
    accNum = buatTeks(260, 3, "0");
}

function postUpdate() {
    iconP1.x = 1100;
    iconP2.x = 400;

    if (misses != lastMiss) {
        lastMiss = misses;
        missNum.text = "" + misses;
    }

    var allTime = Std.int((inst.length - Conductor.songPosition) / 1000);
    if (allTime != lastTime) {
        lastTime = allTime;
        timeNum.text = Std.int(allTime / 60) + ":" + CoolUtil.addZeros((allTime % 60), 2);
    }

    if (songScore != lastScore) {
        lastScore = songScore;
        scoreNum.text = "" + songScore;
    }

    if (accuracy != lastAcc) {
        lastAcc = accuracy;
        if (accuracy >= 0) accNum.text = CoolUtil.quantize(accuracy * 100, 100) + "%";
        else accNum.text = "0";
    }
}

function onGameOver(e){
    screamerCounter += 1;
    trace(screamerCounter);
}