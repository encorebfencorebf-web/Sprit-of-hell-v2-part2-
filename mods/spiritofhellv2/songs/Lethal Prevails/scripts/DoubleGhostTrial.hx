/*
    made by Laztrix#5670 
    please credit if you gonna use this as a mod that will be public

    Ported to CNE by: AlanHX
    Edited to make it like updog by: Mrpolo
*/

import funkin.game.Character;

// Versi ringan: bayangan dibuat SEKALI lalu dipakai ulang,
// tidak membuat Character baru setiap ada double note.
var timeEffect = 0.5;
var ghosts = [null, null];  // 0 = dad, 1 = boyfriend
var lastDir = [null, null];
var timers = [new FlxTimer(), new FlxTimer()];

function postCreate() {
    buatGhost(0, dad, false);
    buatGhost(1, boyfriend, true);
}

function buatGhost(i, char, isPlayer) {
    if (ghosts[i] != null) {
        FlxTween.cancelTweensOf(ghosts[i]);
        remove(ghosts[i]);
        ghosts[i].destroy();
    }
    var g = new Character(char.x, char.y, char.curCharacter, isPlayer);
    g.visible = false;
    g.active = false;
    insert(members.indexOf(char), g);
    ghosts[i] = g;
}

function tampilGhost(i, char, isPlayer, event) {
    if (ghosts[i] == null || ghosts[i].curCharacter != char.curCharacter) buatGhost(i, char, isPlayer);

    var g = ghosts[i];
    FlxTween.cancelTweensOf(g);
    g.setPosition(char.x, char.y);
    g.visible = true;
    g.active = true;
    g.alpha = 0.6;
    g.color = char.iconColor;
    g.playSingAnim(lastDir[i], event.animSuffix, PlayState.SING, true);
    g.holdTime = 100;

    FlxTween.tween(g, {alpha: 0}, timeEffect, {startDelay: 0.6, onComplete: function(_) {
        g.visible = false;
        g.active = false;
    }});

    switch (g.animation.curAnim.name) {
        case "singLEFT": FlxTween.tween(g, {x: g.x - 100}, 2);
        case "singDOWN": FlxTween.tween(g, {y: g.y + 100}, 2);
        case "singUP": FlxTween.tween(g, {y: g.y - 100}, 2);
        case "singRIGHT": FlxTween.tween(g, {x: g.x + 100}, 2);
    }
}

function cekDouble(i, char, isPlayer, event) {
    if (event.note.isSustainNote || player.cpu) return;

    if (lastDir[i] != null) {
        tampilGhost(i, char, isPlayer, event);
        timers[i].cancel();
    }

    lastDir[i] = event.direction;
    timers[i].start(0.03, function(_) {
        lastDir[i] = null;
    });
}

function onPlayerHit(event) cekDouble(1, boyfriend, true, event);
function onDadHit(event) cekDouble(0, dad, false, event);
