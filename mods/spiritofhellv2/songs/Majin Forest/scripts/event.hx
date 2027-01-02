import flixel.text.FlxTextBorderStyle;
var hud = importScript("data/scripts/mazin");
var subtitleTxt:FlxText;


function postCreate() {
    // layar hitam dibuat pas layar, menempel di kamera (tidak ikut gerak/zoom)
    var blk = stage.stageSprites["black"];
    blk.scale.set(FlxG.width + 200, FlxG.height + 200);
    blk.updateHitbox();
    blk.setPosition(-100, -100);
    blk.scrollFactor.set();
    blk.zoomFactor = 0;

    // shader hanya di camGame, dan hanya dibuat kalau shader aktif
    if (Options.gameplayShaders)
        camGame.addShader(new CustomShader('hi'));

    subtitleTxt = new FlxText(0, 500, FlxG.width, null).setFormat(Paths.font("HUD.ttf"), 20, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF5C5C5C);
    subtitleTxt.borderSize = 2;
    subtitleTxt.camera = camHUD; // tanpa kamera tambahan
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
                oldBG.kill(); // tidak dipakai lagi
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