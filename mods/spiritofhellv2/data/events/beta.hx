/*
    made by Laztrix#5670 
    please credit if you gonna use this as a mod that will be public

    Ported to CNE by: AlanHX
    Edited to make it like updog by: Mrpolo
*/

import funkin.backend.MusicBeatGroup;
import funkin.game.Character;

var timeEffect = 0.5;

var passDirectionBF;
var passDirectionDAD;
var passDirectionGF;

var bfframed:FlxTimer = new FlxTimer();
var gfframed:FlxTimer = new FlxTimer();
var dadframed:FlxTimer = new FlxTimer();

var charsGrpGhost:MusicBeatGroup<Character>;

var gfSection:Bool = false;

function create()
{
    charsGrpGhost = new MusicBeatGroup();
    add(charsGrpGhost);
}

function onEvent(event)
{
    if (event.event.name == "Change Character")
    {

    }
}

function onPlayerHit(event)
{
        if (passDirectionBF != null)
        {
            var twnedWay:Bool = false;
            var trailBF;
            trailBF = new Character(PlayState.instance.boyfriend.x, PlayState.instance.boyfriend.y, strumLines.members[1].characters[0].curCharacter, true);
            insert(members.indexOf(boyfriend),trailBF);
            trailBF.playSingAnim(passDirectionBF,event.animSuffix, PlayState.SING, event.forceAnim);
            trailBF.holdTime = 100;
            trailBF.alpha = 0.6;
            trailBF.color = PlayState.instance.boyfriend.iconColor;
            FlxTween.tween(trailBF, {alpha: 0.00001}, timeEffect, {ease:FlxEase.linear, startDelay: 0.6, onComplete: function(_) {
                remove(trailBF);
                trailBF.kill();
            }});

            var getTrailBFx = trailBF.x;
            var getTrailBFy = trailBF.y;
            if(!twnedWay) {
                switch(trailBF.animation.curAnim.name) {
                    case "singLEFT": FlxTween.tween(trailBF, {x: getTrailBFx - 100}, 2, {ease:FlxEase.linear});
                    case "singDOWN": FlxTween.tween(trailBF, {y: getTrailBFy + 100}, 2, {ease:FlxEase.linear});
                    case "singUP": FlxTween.tween(trailBF, {y: getTrailBFy - 100}, 2, {ease:FlxEase.linear});                   
                    case "singRIGHT": FlxTween.tween(trailBF, {x: getTrailBFx + 100}, 2, {ease:FlxEase.linear});  
                    default: twnedWay = true;                 
                }
            }
            
            twnedWay = true;
            bfframed.cancel();
        }

        passDirectionBF = event.direction;
        bfframed.start(0.03, function() {
            passDirectionBF = null;
        });
    }

function onDadHit(event)
{
    if (!gfSection)
    {
        if (passDirectionDAD != null)
        {
            var twnedWay:Bool = false;
            var trailDad;
            trailDad = new Character(PlayState.instance.dad.x, PlayState.instance.dad.y, strumLines.members[0].characters[0].curCharacter, false);
            insert(members.indexOf(dad),trailDad);
            trailDad.playSingAnim(passDirectionDAD, event.animSuffix, PlayState.SING, event.forceAnim);
            trailDad.holdTime = 100;
            trailDad.alpha = 0.6;
            trailDad.color = PlayState.instance.dad.iconColor;
            FlxTween.tween(trailDad, {alpha: 0.00001}, timeEffect, {ease: FlxEase.linear, startDelay: 0.6, onComplete: function(_) {
                remove(trailDad);
                trailDad.kill();
            }});

            var gettrailDadx = trailDad.x;
            var gettrailDady = trailDad.y;
            if(!twnedWay) {
                switch(trailDad.animation.curAnim.name) {
                    case "singLEFT": FlxTween.tween(trailDad, {x: gettrailDadx - 100}, 2, {ease:FlxEase.linear});
                    case "singDOWN": FlxTween.tween(trailDad, {y: gettrailDady + 100}, 2, {ease:FlxEase.linear});
                    case "singUP": FlxTween.tween(trailDad, {y: gettrailDady - 100}, 2, {ease:FlxEase.linear});                   
                    case "singRIGHT": FlxTween.tween(trailDad, {x: gettrailDadx + 100}, 2, {ease:FlxEase.linear});   
                    default: twnedWay = true;                                     
                }
            }

            twnedWay = true;
            dadframed.cancel();
        }
    
        passDirectionDAD = event.direction;
        dadframed.start(0.03, function() {
            passDirectionDAD = null;
        });
    } else {
        if (gf != null) 
        {
            if (passDirectionGF != null)
            {
                var twnedWay:Bool = false;
                var trailGF;
                trailGF = new Character(gf.x, gf.y, strumLines.members[2].characters[0].curCharacter, false);
                insert(members.indexOf(dad),trailGF);
                trailGF.playSingAnim(passDirectionGF,event.animSuffix, PlayState.SING, event.forceAnim);
                trailGF.holdTime = 100;
                trailGF.alpha = 0.6;
                trailGF.color = PlayState.instance.gf.iconColor;
                FlxTween.tween(trailGF, {alpha: 0}, timeEffect, {ease: FlxEase.linear, startDelay: 0.6, onComplete: function(_) {
                remove(trailGF);
                    trailGF.kill();
                }});

                var gettrailGFx = trailGF.x;
                var gettrailGFy = trailGF.y;
                if(!twnedWay) {
                    switch(trailGF.animation.curAnim.name) {
                        case "singLEFT": FlxTween.tween(trailGF, {x: gettrailGFx - 100}, 2, {ease:FlxEase.linear});
                        case "singDOWN": FlxTween.tween(trailGF, {y: gettrailGFy + 100}, 2, {ease:FlxEase.linear});
                        case "singUP": FlxTween.tween(trailGF, {y: gettrailGFy - 100}, 2, {ease:FlxEase.linear});                   
                        case "singRIGHT": FlxTween.tween(trailGF, {x: gettrailGFx + 100}, 2, {ease:FlxEase.linear});    
                        default: twnedWay = true;                                    
                    }
                }

                twnedWay = true;
                gfframed.cancel();
            }
                
            passDirectionGF = event.direction;
            gfframed.start(0.03, function() {
                passDirectionGF = null;
            });
        }
          
    }
}

function onCameraMove(camMoveEvent)
{
    if (PlayState.SONG.strumLines.type == 2) gfSection = true;
    else gfSection = false;
}