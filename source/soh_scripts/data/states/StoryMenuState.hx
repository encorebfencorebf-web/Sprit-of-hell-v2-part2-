import flixel.FlxObject;
import flixel.addons.display.FlxBackdrop;
import flixel.effects.FlxFlicker;
import flixel.text.FlxTextBorderStyle;
import funkin.savedata.FunkinSave;
import funkin.backend.utils.DiscordUtil;

var music:FlxSound = new FlxSound();
var curDif = 0;
var curSelected = 0;
var dif:Array<String>= ["hard"];
var chars:Array<String>= ["week1", "week2", "week3", "week4", "week5"];
var difButton:FlxSpriteGroup = new FlxSpriteGroup();
var oldTv = new CustomShader('cine');
var tableaux:FlxSpriteGroup = new FlxSpriteGroup();

var canPress = true;
var randomExellerTexts = ["NOT ME BASTARD", "Ugh...Leave Me Alone", "Can't you just do,\nanything else???", "...", "No.", "I'm busy", "You've unlocked.... Nothing."];
var pissedOff = false;
var annoyedPer = 0;
var weeks: Array<WeekData> = [
    {
        name: "Week 1",
        id:"0",
        sprite:  null,
        chars: [null,null, null],
        songs: [{name: "Night Valley", hide: false}, {name: "Volcano Valley", hide: false}],
        difficulties: ["normal", "hard"]
    },
    {
        name: "Week 2",
        id:"1",
        sprite:  null,
        chars: [null,null, null],
        songs: [{name: "Festival Parade", hide: false}, {name: "Bingo Forest", hide: false}, {name: "Foggy Volcano", hide: false}],
        difficulties: ["normal", "hard"]
    },
    {
        name: "Week 3",
        id:"2",
        sprite:  null,
        chars: [null,null, null],
        songs: [{name: "South Tropics", hide: false}, {name: "Glacivault", hide: false}],
        difficulties: ["normal", "hard"]
    },    
    {
        name: "Week 4",
        id:"3",
        sprite:  null,
        chars: [null,null, null],
        songs: [{name: "Mountain Peak", hide: false}, {name: "Lethal Prevails", hide: false}],
        difficulties: ["normal", "hard"]
    },    
    {
        name: "Week 5",
        id:"4",
        sprite:  null,
        chars: [null,null, null],
        songs: [{name: "Fraud Killer", hide: false}, {name: "Blood Temple", hide: false}, {name: "Unless Spirit", hide: false}, {name: "Majin Forest", hide: false}],
        difficulties: ["normal", "hard"]
    }

];

var sPaths = "menu/storymenu/";
var itemCam = null;
var bgCam = null;
var camParra = null;
function create(){

    FlxG.mouse.visible = true;

    DiscordUtil.call("onMenuLoaded", ["StoryMenuState"]);
    //parralax fix
    camFollow = new FlxObject(0, 0, 0, 0);
	camFollowPos = new FlxObject(0, 0, 0, 0);
	add(camFollow);
	add(camFollowPos);
    //trace(FunkinSave.getSongHighscore("Volcano Valley", "hard").score);
    music = FlxG.sound.play(Paths.music("sohstorymode"));
    music.looped = true;
    
    sky = new FlxSprite().loadGraphic(Paths.image(sPaths+"2"));
    sky2 = new FlxSprite().loadGraphic(Paths.image(sPaths+"1"));
    ground = new FlxSprite().loadGraphic(Paths.image(sPaths+"3"));
    cloud = new FlxBackdrop(Paths.image(sPaths+"4"), FlxAxes.X, -100,0);

    //3d cuz fuck you
    sky.scrollFactor.set(0.25, 0.25);
    sky2.scrollFactor.set(0.5, 0.5);
    cloud.scrollFactor.set(0.75, 0.75);

    bgCam = new FlxCamera();
    itemCam = new FlxCamera();
    camParra = new FlxCamera();
    FlxG.cameras.reset(bgCam);
    FlxG.cameras.add(itemCam);
    FlxG.cameras.add(camParra);
    itemCam.bgColor = 0x00000000;
    camParra.bgColor = 0x00000000;
    bgCam.addShader(oldTv);
    
    bgCam.follow(camFollowPos, null, 1);
    itemCam.follow(camFollowPos, null, 1);

    for (i in [sky, sky2,ground, cloud]){
        add(i);
        i.screenCenter();
        i.cameras = [bgCam];
        i.scale.set(1.33, 1.33);
    }
    ground.scale.set(1.63, 1.63);
    cloud.velocity.x = 50;

    desc = new FlxText(0, 200, 600, "", 20);
    desc.setFormat(Paths.font("HUD.ttf"), 25, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, true);

    icon = new HealthIcon("");

    for (i in [icon, desc]){
        add(i);
        i.cameras = [itemCam];
        i.scrollFactor.set(0.1,0.1);
        icon.scale.set(0.5,0.5);
    }

    for (i in[tableaux, difButton]){
        add(i);
        i.cameras = [itemCam];
    }

    for (i in 0...dif.length){
        difi = new FlxSprite(1000, 550).loadGraphic(Paths.image(sPaths+"dif/"+dif[i]));
        difButton.add(difi);
        difButton.scrollFactor.set(0.4,0.4);
        difi.ID = i;
        difi.scale.set(2, 2);
        difi.cameras = [itemCam];
    }

    for (i in 0...2){
            change = new FlxSprite(280*i+900, 550).loadGraphic(Paths.image(sPaths+"dif/arrow"));
            add(change);
            change.scrollFactor.set(0.4,0.4);
            change.ID = i;
            change.scale.set(2, 2);
            change.cameras = [itemCam];
            switch (change.ID){
                case 1 :
                    change.flipX = true;
            }
    }

    tableaux.cameras = [itemCam];

    for (i in 0...chars.length){
        char = new FlxSprite(360*i + 160, 50).loadGraphic(Paths.image(sPaths+"portait/"+chars[i]));
        tableaux.add(char);
        char.ID = i;
        char.scale.set(3, 3);
        char.scrollFactor.set(0.8,0.8);
        switch(char.ID){
            case 3:
                char.setPosition(520,280);
            case 4:
                char.setPosition(520,500);
                char.shader = new CustomShader("80s");
        }
        char.updateHitbox();
    }

    chose = new FlxText(300,-20, 600, "Choose your victim.", 20);
    chose.setFormat(Paths.font("ZONE.ttf"), 25, FlxColor.WHITE, "center");
    chose.screenCenter(FlxAxes.X);
    add(chose);
    FlxTween.tween(chose, {y: 20}, 0.5);
    chose.scrollFactor.set();

    track = new FlxText(-200,450, 600, "Tracks:", 20);
    track.setFormat(Paths.font("ZONE.ttf"), 25, FlxColor.WHITE, "center");
    FlxTween.tween(track, {x:-4}, 0.5, {ease: FlxEase.sineInOut});
    
    songName = new FlxText(-15, track.y + track.height + 20, 600, "", 20);
    songName.setFormat(Paths.font("HUD.ttf"), 25, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, true);

    var lastShit = tableaux.members[tableaux.members.length - 1];
    insult = new FlxText(0, 0, 600, "", 20);
    insult.x = lastShit.x + (lastShit.width / 2) - (insult.width / 2);
    insult.y = lastShit.y + (lastShit.height / 2) - (insult.height / 2);
    insult.setFormat(Paths.font("HUD.ttf"), 25, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, true);

    FlxFlicker.flicker(chose,  10, 0.5, true, false, function(tmr){
        FlxTween.tween(chose, {y: -200, alpha: 0}, 0.5);
    });
    changeDif(0);

    for (i in [track, songName,insult])
    {
        add(i);
        i.cameras = [itemCam];
    }
    addButton("A_B");
    addDPadCamera();
    addButtonCamera();
}

// ===== KONTROL SENTUH =====
// posisi "kursor" terakhir (awalnya di tengah layar)
var pointerX:Float = FlxG.width / 2;
var pointerY:Float = FlxG.height / 2;
var lastShown = -1;
var keluar = false;

// area pojok kanan bawah tempat tombol A dan B, sentuhan di sini diabaikan
var tombolLebar = 330;
var tombolTinggi = 210;

function diAreaTombol() {
    return FlxG.mouse.screenX > FlxG.width - tombolLebar && FlxG.mouse.screenY > FlxG.height - tombolTinggi;
}

function postUpdate(elapsed) {
    // geser jari = gerakkan kursor dan pilih lukisan
    if (canPress && FlxG.mouse.pressed && !diAreaTombol()) {
        pointerX = FlxG.mouse.screenX;
        pointerY = FlxG.mouse.screenY;
        pilihDiSentuhan();
    }

    camFollow.setPosition(FlxG.width + ((pointerX / 8) - FlxG.width / 1.775), FlxG.height + ((pointerY / 8) - FlxG.height / 1.775));
    var lerpVal:Float = FlxMath.bound(elapsed * 9, 0, 1);
    camFollowPos.setPosition(FlxMath.lerp(camFollowPos.x, camFollow.x, lerpVal), FlxMath.lerp(camFollowPos.y, camFollow.y, lerpVal));

    if (canPress) {
        changeText();
        changePaintings();
        animasiDesc(elapsed);
    }

    if (controls.RIGHT_P) changeDif(1);
    if (controls.LEFT_P) changeDif(-1);

    // tombol A = masuk
    if (canPress && !keluar && controls.ACCEPT) tekanA();

    // tombol B = kembali
    if (canPress && !keluar && controls.BACK) {
        keluar = true;
        music.fadeOut(0.35, 0);
        new FlxTimer().start(0.4, function(tmr:FlxTimer){
            FlxG.switchState(new MainMenuState());
        });
    }
}

// lukisan yang paling atas (paling akhir digambar) yang menang
function pilihDiSentuhan() {
    var kena = -1;
    tableaux.forEach(function(paint){
        if (FlxG.mouse.overlaps(paint, itemCam)) kena = paint.ID;
    });
    if (kena != -1) curSelected = kena;

    // sekali tiap sentuhan baru di lukisan Sonic.exe yang masih terkunci
    if (kena == 4 && !ulockFinalWeek && FlxG.mouse.justPressed) ejek();
}

function tekanA() {
    if (curSelected != 4 || ulockFinalWeek) {
        loadWeek();
        return;
    }

    ejek();
}

var timerEjek:FlxTimer = new FlxTimer();

// teks Sonic.exe muncul di atas lukisannya
function ejek() {
    var lukisan = tableaux.members[tableaux.members.length - 1];
    insult.text = randomExellerTexts[FlxG.random.int(0, randomExellerTexts.length - 1)];
    insult.scrollFactor.set(0.8, 0.8);
    insult.x = lukisan.x + (lukisan.width / 2) - (insult.width / 2);
    insult.y = lukisan.y + (lukisan.height / 2) - (insult.height / 2);
    insult.visible = true;

    timerEjek.cancel();
    timerEjek.start(1.5, function(tmr){
        insult.visible = false;
    });
}

function changeDif(selec:Int){
    curDif += selec;
    if (curDif >= dif.length)
            curDif = 0;
    if (curDif < 0)
            curDif = dif.length - 1;
    difButton.forEach(function(btn:FlxSprite){
        btn.visible = (btn.ID == curDif);
    });
}

var ulockFinalWeek = false;
var pos = 700;
var oGpos = 100;

var camFollow:FlxObject;
var camFollowPos:FlxObject;
function changePaintings(){
    tableaux.forEach(function(paint){
        var terbuka = paint.ID != 4 || ulockFinalWeek;
        if (paint.ID == curSelected && terbuka) paint.alpha = 1;
        else paint.alpha = 0.5;
    });
    songName.visible = curSelected != 4 || ulockFinalWeek;
}

// teks dan ikon hanya diganti saat pilihan berubah
function changeText(){
    if (curSelected == lastShown) return;
    lastShown = curSelected;

    var text = "";
    if (curSelected != 4) {
        for (freakyData in weeks[curSelected].songs)
            if (!freakyData.hide) text += freakyData.name + "\n";
    } else {
        text = "???";
    }
    songName.text = text;

    var nama = ["Amy", "Cream", "Sally", "Boys Trio"];

    icon.visible = desc.visible = (curSelected != 4);
    if (curSelected != 4) {
        desc.text = nama[curSelected];
        icon.setIcon(desc.text, 150, 150);
        icon.scale.set(0.55, 0.55);
        // ikut gerak kamera sama persis dengan lukisan
        desc.scrollFactor.set(0.8, 0.8);
        icon.scrollFactor.set(0.8, 0.8);
        desc.alpha = 0;
        geserNama = -20;
    }
}

var geserNama:Float = 0;

// nama dan ikon selalu tepat di bawah lukisan yang dipilih
function animasiDesc(elapsed) {
    if (curSelected == 4) return;

    var k = FlxMath.bound(elapsed * 9, 0, 1);
    geserNama = FlxMath.lerp(geserNama, 0, k);
    desc.alpha = FlxMath.lerp(desc.alpha, 1, k);
    icon.alpha = desc.alpha;

    var paint = tableaux.members[curSelected];
    var tengah = paint.x + paint.width / 2;
    desc.x = tengah - desc.width / 2;
    desc.y = paint.y + paint.height + 22 + geserNama;

    var kiriTeks = tengah - desc.textField.textWidth / 2;
    icon.setPosition(kiriTeks - 124, desc.y + desc.height / 2 - 75);
}

function loadWeek() {
    var week = weeks[curSelected];
    music.fadeOut(0.8, 0);
    canPress = false;
    for (i in [desc, icon, songName]){
        FlxFlicker.flicker(i,  1, 0.04, true, false, function(tmr){     
        i.visible = false;
        });
    }
    tableaux.forEach(function(paint) {
        var targetAlpha = (paint.ID == curSelected) ? 1 : 0;
        FlxTween.tween(paint, {alpha: targetAlpha}, 0.5);
    });
    FlxFlicker.flicker(tableaux.members[curSelected], 1, 0.04, true, false, function(tmr) {
        PlayState.loadWeek(week, "hard");
        FlxG.switchState(new PlayState());
    });
}