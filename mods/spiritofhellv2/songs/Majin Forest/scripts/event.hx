import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxAxes;
import flixel.addons.display.FlxBackdrop;
import flixel.FlxSprite;
var hud = importScript("data/scripts/mazin");
var subtitleTxt:FlxText;

var d = new CustomShader('hi');

function postCreate() {

        if (Options.gameplayShaders) {
            camGame.addShader(d);
            camHUD.addShader(d);
        }

    FlxG.cameras.add(camSubtitle = new FlxCamera(), false).bgColor = FlxColor.TRANSPARENT;

    subtitleTxt = new FlxText(0, 500, FlxG.width, null).setFormat(Paths.font("HUD.ttf"), 20, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF5C5C5C);
    subtitleTxt.borderSize = 2;
    subtitleTxt.camera = camSubtitle;
    add(subtitleTxt);

    boyfriend.alpha = 1;
}


function stepHit(curStep:Int) {
    switch(curStep){
        case 0:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, (Conductor.crochet/1000)*4);
        case 272:
            for (newBG in [stage.stageSprites["majin"], stage.stageSprites["majin2"]])
                newBG.alpha = 1;
        case 1584:
            boyfriend.alpha = 0;
            for (oldBG in [stage.stageSprites["frontmajin"], stage.stageSprites["majin"], stage.stageSprites["bluetree"], stage.stageSprites["majin2"], stage.stageSprites["majinground"], stage.stageSprites["bluemajin"]])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["bluebg2"]])
                newBG.alpha = 1;
            stage.stageSprites["bluemajin2"].scale.set(1.7, 1.7);
            FlxG.camera.followLerp = 0;
        case 2125:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 1}, (Conductor.crochet/1000)*6);
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*4);

        // Lyrics //
        case 264: subtitleTxt.text = "GOTCHA!";
        case 271: subtitleTxt.text = null;
        case 1554:
            subtitleTxt.text = "What's wrong Exi ?";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1566:
            subtitleTxt.text = "Afraid to smile ?";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1580: subtitleTxt.text = "Bruh...";
        case 1583: subtitleTxt.kill();
    }
}