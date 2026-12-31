import flixel.util.FlxGradient;
var hud = importScript("data/scripts/hud illusion");

var d = new CustomShader('ntsc');

function postCreate() {

        if (Options.gameplayShaders) {
            camGame.addShader(d);
            camHUD.addShader(d);
        }

    dad.alpha = 0;
    iconP2.alpha = 0;
    stage.stageSprites["black"].alpha = 0;
}

function stepHit(curStep) {
    switch (curStep) {
        case 763:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 1}, (Conductor.crochet/1000)*4);
        case 1024:
            stage.stageSprites["black"].alpha = 0;
            dad.alpha = 1;
            iconP2.alpha = 1;
            for (oldBG in [stage.stageSprites["mountain"], stage.stageSprites["sohbg2"], stage.stageSprites["ground"], stage.stageSprites["brouillard"], stage.stageSprites["vent"]])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["mountainEx"], stage.stageSprites["waterEx"], stage.stageSprites["groundEx"]])
                newBG.alpha = 1;
        case 1792:
            stage.stageSprites["black"].alpha = 1;
        case 1823:
            stage.stageSprites["black"].alpha = 0;
        case 2200:
            stage.stageSprites["black"].alpha = 1;
        case 2208:
            stage.stageSprites["black"].alpha = 0;
        case 2464:
            stage.stageSprites["black"].alpha = 1;
        case 2472:
            stage.stageSprites["black"].alpha = 0;
        case 2600:
            stage.stageSprites["black"].alpha = 1;
        case 2608:
            stage.stageSprites["black"].alpha = 0;
        case 2735:
            stage.stageSprites["black"].alpha = 1;
            dad.alpha = 0;
            iconP2.alpha = 0;
        case 2768:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 3024:
            dad.alpha = 1;
            iconP2.alpha = 1;
            iconP1.alpha = 1;
        case 3536:
            for (oldBG in [stage.stageSprites["mountainEx"], stage.stageSprites["waterEx"], stage.stageSprites["groundEx"]])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["deadwaterxd"], stage.stageSprites["deadfloor"]])
                newBG.alpha = 1;
        case 4048:
            for (oldBG in [stage.stageSprites["deadwaterxd"], stage.stageSprites["deadfloor"]])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["bgg"]])
                newBG.alpha = 1;
        case 4788:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 1}, (Conductor.crochet/1000)*9);
        case 4839:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*4);
    }
}