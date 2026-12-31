import funkin.game.PlayState;
import flixel.text.FlxTextBorderStyle;
import flixel.math.FlxRect;
import flixel.util.FlxStringUtil;

public var bf:FlxSprite;
public var dadbar:FlxSprite;
public var barBG:FlxSprite;
public var camHealth:FlxCamera;

function create() {
    add(songTime = new FlxText(0, 50, FlxG.width, null));
    songTime.setFormat(Paths.font("PIXEL.ttf"), 20, 0xFFF9FEB1, "center", FlxTextBorderStyle.OUTLINE, 0xFFF98862);
    songTime.borderSize = 2;
    songTime.camera = camHUD;
    songTime.alpha = 0;

    add(songTitleTxt = new FlxText(0, 20, FlxG.width, PlayState.instance.curSong));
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
    FlxG.cameras.add(camHealth = new FlxCamera(), false).bgColor = FlxColor.TRANSPARENT;

    for (obj in [scoreTxt, accuracyTxt, missesTxt, healthBarBG]) obj.kill();
    healthBar.visible = false;

    newIconP1 = new FunkinSprite();
    newIconP1.frames = Paths.getSparrowAtlas("hud/toohigh/icon-execun");
    newIconP1.animation.addByPrefix("win", "win", 6, true);
    newIconP1.animation.addByPrefix("lose", "lose", 6, true);
    insert(members.indexOf(healthBar), newIconP1);

    newIconP2 = new FunkinSprite();
    newIconP2.frames = Paths.getSparrowAtlas("hud/toohigh/icon-sally");
    newIconP2.animation.addByPrefix("win", "win", 6, true);
    newIconP2.animation.addByPrefix("lose", "lose", 6, true);
    insert(members.indexOf(healthBar), newIconP2);

    dadbar = new FlxSprite(0, 0, Paths.image("hud/toohigh/healthbarEmpty"));
    insert(members.indexOf(healthBar), dadbar);
    
    bf = new FlxSprite(0, 0, Paths.image("hud/toohigh/healthbarFiller"));
    insert(members.indexOf(healthBar), bf);

    barBG = new FlxSprite(0, 0, Paths.image("hud/toohigh/healthbar"));
    insert(members.indexOf(healthBar), barBG);

    for (i in [newIconP1, newIconP2, barBG, dadbar, bf]){
        i.antialiasing = false;
        i.camera = camHealth;
        i.scale.set(0.5, 0.5);
        i.updateHitbox();
    }

    for (e in [barBG, dadbar]) e.setPosition(10, (downscroll) ? FlxG.height-barBG.height : -40);
    bf.setPosition(barBG.x+41, barBG.y+177);
    newIconP1.setPosition(barBG.x+79, barBG.y+85);
    newIconP2.setPosition(barBG.x+187, barBG.y+85);

    for (e in [iconP1, iconP2]) e.kill();
}

var lastSec:Int = -1;
function update(elapsed:Float) {
    var sec = Std.int(inst.time / 1000);
    if (sec == lastSec) return;
    lastSec = sec;
    songTime.text = FlxStringUtil.formatTime(sec);
}

function postUpdate(elapsed) updateHealth();

function onSongStart() {
    FlxTween.tween(songTime, {alpha: 1}, 0.5);
    FlxTween.tween(songTitleTxt, {alpha: 1}, 0.5);
}

var clipBar = new FlxRect();
var lastHealth:Float = -1;

function updateHealth() {
    camHealth.zoom = camHUD.zoom;
    camHealth.alpha = camHUD.alpha;

    if (health == lastHealth) return;
    lastHealth = health;

    var h = FlxMath.bound(health, 0, 2);
    clipBar.set(0, 0, (h / 2) * (bf.width * 2), bf.height * 2);
    bf.clipRect = clipBar;

    if (health > 1.8) newIconP1.playAnim("lose");
    else newIconP1.playAnim("win");

    if (health < 0.2) newIconP2.playAnim("lose");
    else newIconP2.playAnim("win");
}

function onNoteCreation(event) event.noteSprite = 'notelol';
function onStrumCreation(event) event.sprite = 'notelol';