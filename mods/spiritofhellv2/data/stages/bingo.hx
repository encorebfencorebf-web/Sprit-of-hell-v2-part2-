import flixel.util.FlxGradient;

importScript("data/scripts/hud");
importScript('data/scripts/dropshadow-effect');

var ncm:Bool = true;
var t:CustomShader = new CustomShader('bingo');
var gradient:FlxSprite;

function create() camGame.addShader(t);

function postCreate() {
    gradient = FlxGradient.createGradientFlxSprite(1, 500, [FlxColor.TRANSPARENT, 0xFFFF9D2D], 1, 90, true);
    gradient.scale.set(3000, 1);
    gradient.updateHitbox();
    gradient.x -= -10;
    gradient.alpha = 0;
    gradient.blend = 0;
    insert(members.indexOf(stage.stageSprites["bingoground"]), gradient);

    insert(members.indexOf(dad), vanillaAnim = new FunkinSprite(boyfriend.x-200, boyfriend.y));
    vanillaAnim.frames = Paths.getSparrowAtlas("stages/bingo/vanilla");
    vanillaAnim.animation.addByPrefix("bop", "chao", 24, false);
    vanillaAnim.scale.set(0.6, 0.6);
    vanillaAnim.updateHitbox();
    vanillaAnim.antialiasing = true;
    vanillaAnim.visible = false;

    insert(members.indexOf(boyfriend), whiteFocus = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF));
    whiteFocus.scrollFactor.set();
    whiteFocus.zoomFactor = 0;
    whiteFocus.alpha = 0;

    add(black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000));
    black.scrollFactor.set();
    black.zoomFactor = 0;
    black.alpha = 0;

    stage.stageSprites["balls"].y = 200;
}

function postUpdate() {
    if (curBeat < 0) FlxG.camera.snapToTarget();

    if (gf.animation.name == "chock") gf.animation.finishCallback = function() gf.kill();
    if (vanillaAnim.animation.name == "bop") vanillaAnim.animation.finishCallback = function() vanillaAnim.kill();
}

function measureHit(curMeasure) {
    if (ncm) {
        stage.stageSprites["balls"].y = 225;
        FlxTween.tween(stage.stageSprites["balls"], {y: 200}, (Conductor.crochet/1000)*3, {type: FlxTween.ONESHOOT, ease: FlxEase.cubeOut});
        gradient.y = 250;
        gradient.alpha = 0.8;
        FlxTween.tween(gradient, {y: 400, alpha: 0}, 1);
    }
}

function stepHit(curStep) {
    switch(curStep) {
        case 1536:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*4);
        case 1560:
            vanillaAnim.visible = true;
            vanillaAnim.playAnim("bop");
            for (a in [barBG, dadbar, bf, iconP1, iconP2]) a.visible = false;
            for (i in 0...strumLines.members[1].members.length) strumLines.members[1].members[i].x = 736 + i * 110;
            new FlxTimer().start(0.01, ()-> { boyfriend.flipX = false; });
        case 1632:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet/1000)*8);
            FlxTween.tween(black, {alpha: 1}, (Conductor.crochet/1000)*8-0.5);
        case 1664:
            black.alpha = 0;
            boyfriend.color = 0xFF000000;
            whiteFocus.alpha = 1;
            camHUD.flash(FlxColor.WHITE, 0.5);
            FlxG.camera.followLerp = 0;
            camGame.scroll.set(825, 225);
            camGameZoomLerp = 0;
            camGame.zoom = 5;
            FlxTween.tween(camGame, {zoom: defaultCamZoom}, (Conductor.crochet/1000)*64, {ease: FlxEase.cubeOut});
        case 1920:
            for (e in [stage.stageSprites["bingobg"], stage.stageSprites["bingoground"], stage.stageSprites["balls"]]) e.kill();
            stage.stageSprites["house"].alpha = 1;
            boyfriend.color = 0xFFFFFFFF;
            whiteFocus.alpha = 0;
            ncm = false;
            FlxG.camera.follow(camFollow, false, 0.05);
            camGameZoomLerp = 0.05;
            new FlxTimer().start(0.01, ()-> {
                dad.x = 1850;
                boyfriend.x = 1000;
                applyDropShadow(dad);
                applyDropShadow(boyfriend);
            });
        case 3968:
            camGameZoomLerp = 0;
            FlxTween.tween(camGame, {zoom: defaultCamZoom-0.3}, (Conductor.crochet/1000)*4, {ease: FlxEase.cubeIn});
            camGame.fade(FlxColor.BLACK, (Conductor.crochet/1000)*4, false);
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.crochet/1000)*8);
    }
}

function applyDropShadow(char:FlxSprite) {
    var shadow = getDropShadow(char);
    shadow.setAdjustColor(-75, 0, 0, 0);
    shadow.color = 0xFF9CA2FF;
    shadow.angle = (char == dad) ? 0 : 180;
    shadow.distance = 15;
    shadow.curZoom = 1;
    shadow.threshold = 0.1;
    shadow.antialiasAmt = 2;
    shadow.pixelPerfect = false;
    shadow.flipX = false;
    shadow.flipY = false;
}
