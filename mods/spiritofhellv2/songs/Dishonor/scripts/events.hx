import flixel.util.FlxAxes;
import flixel.addons.display.FlxBackdrop;
import flixel.FlxSprite;

var sky:FlxSprite;

importScript("data/scripts/hud");

function postCreate() {

    stage.stageSprites["black"].alpha = 0;
}

function create(){

    clouds = new FlxBackdrop(Paths.image('stages/demonized city/clouds'), 1, -10, 0);
    clouds.velocity.x = 50;
    insert(members.indexOf(boyfriend), clouds);
    clouds.y = -600;
    clouds.alpha = 1;
    stage.stageSprites["clouds"] = clouds;
}

function stepHit(curStep) {
    switch (curStep) {
        case 784:
            FlxTween.tween(stage.stageSprites["clouds"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 800:
            FlxTween.tween(stage.stageSprites["sky"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 848:
            FlxTween.tween(stage.stageSprites["stage"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 912:
            FlxTween.tween(stage.stageSprites["red ground"], {alpha: 1}, (Conductor.crochet/1000)*4);
        case 930:
            FlxTween.tween(stage.stageSprites["characters"], {alpha: 1}, (Conductor.crochet/1000)*4);
        case 1432:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*8);
        case 1441:
            stage.stageSprites["black"].alpha = 1;

    }
}