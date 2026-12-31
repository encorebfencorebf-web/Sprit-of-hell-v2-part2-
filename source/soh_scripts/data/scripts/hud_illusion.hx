import funkin.game.PlayState;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxTextFormatMarkerPair;
import flixel.text.FlxTextFormat;
import flixel.math.FlxRect;
import flixel.ui.FlxBar;
import flixel.ui.FlxBarFillDirection;

public var bf:FlxSprite;
public var dadbar:FlxSprite;
public var barBG:FlxSprite;

var offset = 400;
var timerMissIcons = 0;
var timerColorBar = 0;

function postCreate(){
    scoreTxt.visible = accuracyTxt.visible = missesTxt.visible =  healthBar.visible = healthBarBG.visible = false;
    bf = new FlxSprite(500,600).loadGraphic(Paths.image("hud/healthBarBf"));
    bf.antialiasing = true;
    insert(members.indexOf(healthBar),bf);
    bf.cameras = [camHUD];
    bf.color = boyfriend.iconColor;

    dadbar = new FlxSprite(500,600).loadGraphic(Paths.image("hud/healthBarBf"));
    dadbar.antialiasing = true;
    insert(members.indexOf(healthBar),dadbar);
    dadbar.cameras = [camHUD];
    dadbar.color = dad.iconColor;

    barBG = new FlxSprite(-240,470).loadGraphic(Paths.image("hud/healthBarOV"));
    barBG.antialiasing = true;
    insert(members.indexOf(healthBar),barBG);
    barBG.cameras = [camHUD];

    for (i in [barBG, dadbar, bf]){
        i.scale.set(0.4, 0.4);
        i.setPosition(-500,460);
    }
}

var clipBar = new FlxRect();
var lastHealth:Float = -1;

function postUpdate() {
    iconP1.x = 850;
    iconP2.x = 140;
    iconP1.y = 550;
    iconP2.y = 550;

    // warna bar diganti sekali saja setelah ganti karakter
    if (timerColorBar > 0) {
        timerColorBar -= 1;
        if (timerColorBar == 0) {
            FlxTween.color(dadbar, 1.0, dadbar.color, dad.iconColor);
            FlxTween.color(bf, 1.0, bf.color, boyfriend.iconColor);
        }
    }

    iconP1.animation.curAnim.curFrame = (timerMissIcons > 0) ? 1 : 0;
    timerMissIcons--;
    updateHealth();
}

function updateHealth() {
    if (health == lastHealth) return;
    lastHealth = health;
    clipBar.set(offset, 0, (2 - health) / 2 * (dadbar.width - (offset * 2)), dadbar.height);
    dadbar.clipRect = clipBar;
}

function onPlayerMiss(daChar:String = 'bf'){
	timerMissIcons = 80;
}

function onEvent(e){
    if (e.event.name == "Change Character") {
        timerColorBar = 20;
    }
}

function tweenCustom(colo){
    FlxTween.color(dadbar, 1.0, dadbar.color, colo);
}

function onNoteCreation(event) event.noteSprite = 'notelol';
function onStrumCreation(event) event.sprite = 'notelol';