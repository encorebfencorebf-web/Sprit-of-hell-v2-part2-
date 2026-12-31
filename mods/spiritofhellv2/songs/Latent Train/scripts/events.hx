importScript("data/scripts/hud");

var lightMechanic:Bool = false;
var shouldFadeOut:Bool = false;

function postCreate() {
    add(black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    black.scrollFactor.set();
    black.zoomFactor = 0;
    black.camera = camHUD;
    black.alpha = 0;

    stage.stageSprites["black"].alpha = 0;
}

function update() {
    if (curBeat >= 143) lightMechanic = true;

    if (lightMechanic && shouldFadeOut && black.alpha > 0) {
        black.alpha -= 0.001;
        black.alpha = FlxMath.clamp(black.alpha, 0, 1);
    }
}

function onPlayerMiss(e) {
    if (lightMechanic && !e.note.isSustainNote) {
        black.alpha += 0.1;
        black.alpha = FlxMath.clamp(black.alpha, 0, 1);
        shouldFadeOut = false;
    }
}

function onPlayerHit(note) {
    if (lightMechanic && !note.isSustainNote) {
        shouldFadeOut = true;
    }
}
function stepHit(curStep:Int) {
    switch(curStep){
        case 536:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 1}, (Conductor.crochet/1000)*3);
        case 560:
            for (oldBG in [stage.stageSprites["light"]])
                oldBG.kill();
            for (newBG in [stage.stageSprites["blacksonk"]])
                newBG.alpha = 1;
        case 574:
            stage.stageSprites["black"].alpha = 0;
    }
}