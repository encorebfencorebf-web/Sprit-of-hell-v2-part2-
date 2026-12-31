import flixel.util.FlxGradient;
import flixel.text.FlxTextBorderStyle;
var hud = importScript("data/scripts/hud");
var subtitleTxt:FlxText;

function postCreate() {




    camGame.scroll.set(-200, -1200);
    camGame.zoom=  0.7;
    defaultCamZoom=  0.7;
    FlxG.camera.followLerp = 0;
    remove(stage.stageSprites["black"]);
    insert(500, stage.stageSprites["black"]);
    stage.stageSprites["black"].camera = camHUD;
    grad = FlxGradient.createGradientFlxSprite(5000, 2000, [FlxColor.TRANSPARENT, 0xFF724846, 0xFF5F4E4D, FlxColor.TRANSPARENT], 1, 90, true);
    grad.x = -1850;
    grad.blend = 0;
    grad.alpha = 0;
    add(grad);
    //stage.stageSprites["black"].alpha = 0;
    //camHUD.alpha = 0;
    strumLines.members[0].characters[1].alpha = strumLines.members[1].characters[1].alpha = 0;
    //FlxTween.color(dadBar, 1.0, dadBar.color, strumLines.members[0].characters[char].iconColor);
    //FlxTween.color(bfBar, 1.0, bfBar.color, strumLines.members[1].characters[char].iconColor);

    FlxG.cameras.add(camSubtitle = new FlxCamera(), false).bgColor = FlxColor.TRANSPARENT;

    subtitleTxt = new FlxText(0, 500, FlxG.width, null).setFormat(Paths.font("HUD.ttf"), 20, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF5C5C5C);
    subtitleTxt.borderSize = 2;
    subtitleTxt.camera = camSubtitle;
    add(subtitleTxt);
}



function stepHit(curStep:Int) {
    switch(curStep){
        case 10:
            FlxTween.tween(stage.stageSprites["black"], {alpha: 0}, 7, {ease: FlxEase.linear});
            FlxTween.tween(FlxG.camera, {"zoom":0.43, "scroll.y":0}, 7, {type:  FlxTween.ONESHOOT, ease: FlxEase.quadInOut, onComplete:()->{
                defaultCamZoom=  0.7;
                FlxG.camera.follow(camFollow, null, 0.04);
                stage.stageSprites["black"].kill();
            }});

        case 1062:
            camGame.fade(FlxColor.BLACK, 0.1);
            trace("hi");
        case 1200:
            grad.alpha = 0.8;
            for (oldBG in [stage.stageSprites["gfirst"], stage.stageSprites["flowers"], stage.stageSprites["oground"], stage.stageSprites["oground"], stage.stageSprites["gwall"], stage.stageSprites["water"], stage.stageSprites["gback"]])
                oldBG.kill();
            for (newBG in [stage.stageSprites["skyEx"], stage.stageSprites["mountainsEx"], stage.stageSprites["loopEx"], stage.stageSprites["treeeEx"], stage.stageSprites["pilarEx"], stage.stageSprites["dead_gf"], stage.stageSprites["groundEx"], stage.stageSprites["eyeEx"], stage.stageSprites["totemEx"], stage.stageSprites["fistEx"], stage.stageSprites["brouillard"], stage.stageSprites["blacksonk"]])
                newBG.alpha = 1;

        case 1208:
            FlxG.camera.followLerp = 0;
        case 1296:
            FlxG.camera.follow(camFollow, false, 0.05);
        case 1264:
            camGame.fade(FlxColor.BLACK, 0.5, true);
        case 1696:
            iconP1.setIcon(strumLines.members[1].characters[1].icon);
            iconP2.setIcon(strumLines.members[0].characters[1].icon);
            defaultCamZoom = 0.4;
            for (oldBG in [stage.stageSprites["blacksonk"], stage.stageSprites["fistEx"], stage.stageSprites["brouillard"], grad])
                oldBG.alpha = 0;
            for (newBG in [stage.stageSprites["greenfloorPix"], stage.stageSprites["greenPix"]])
                newBG.alpha = 1;
            strumLines.members[0].characters[1].alpha = strumLines.members[1].characters[1].alpha = 1;
            reloadIcons(1);
            //boyfriend.cameraOffset.set(strumLines.members[1].characters[1].cameraOffset.y, strumLines.members[1].characters[1].cameraOffset.y);


        case 1952:
            reloadIcons(0);
            strumLines.members[0].characters[0].x = -2500;
            for (newBG in [stage.stageSprites["skyEx"], stage.stageSprites["mountainsEx"], stage.stageSprites["loopEx"], stage.stageSprites["treeeEx"], stage.stageSprites["pilarEx"], stage.stageSprites["dead_gf"], stage.stageSprites["groundEx"], stage.stageSprites["eyeEx"], stage.stageSprites["totemEx"], stage.stageSprites["fistEx"], stage.stageSprites["brouillard"], stage.stageSprites["blacksonk"]])
                newBG.alpha = 0;
            FlxTween.tween( strumLines.members[1].characters[1], { alpha: 0 }, 1, {ease: FlxEase.sineInOut});
            FlxTween.num(defaultCamZoom, 0.6, 1, {ease: FlxEase.sineInOut},(value)->{
                defaultCamZoom = value;
            });
            FlxTween.tween( strumLines.members[0].characters[1], { alpha: 0 }, 1, {ease: FlxEase.sineInOut});
            for (newBG in [stage.stageSprites["greenfloorPix"], stage.stageSprites["greenPix"]])
                FlxTween.tween(newBG, {alpha:0}, 1);
            case 2070:
                trace(strumLines.members[0].characters[0].x);
                FlxTween.tween( strumLines.members[0].characters[0], { x: -1390 }, 1, {ease: FlxEase.sineInOut});
            case 2208:
                grad.alpha = 0.8;
                for (newBG in [stage.stageSprites["skyEx"], stage.stageSprites["mountainsEx"], stage.stageSprites["loopEx"], stage.stageSprites["treeeEx"], stage.stageSprites["pilarEx"], stage.stageSprites["dead_gf"], stage.stageSprites["groundEx"], stage.stageSprites["eyeEx"], stage.stageSprites["totemEx"], stage.stageSprites["fistEx"], stage.stageSprites["brouillard"], stage.stageSprites["blacksonk"]])
                    newBG.alpha = 1;
                    defaultCamZoom = 0.43;
            case 2464:
                FlxG.camera.followLerp = 0;
                FlxTween.tween(FlxG.camera, {"zoom":0.7, "scroll.y": -1200}, 1, {type:  FlxTween.ONESHOOT, ease: FlxEase.quadInOut});
                camGame.fade(FlxColor.BLACK, 0.9);

        // Lyrics //
        case 363: subtitleTxt.text = "Let me see your true power!";
        case 384: subtitleTxt.text = null;
        case 750: subtitleTxt.text = "Eh!";
        case 756: subtitleTxt.text = "Show me what you got!";
        case 768: subtitleTxt.text = null;
        case 1107: subtitleTxt.text = "I see we have been already acquainted.";
        case 1146: subtitleTxt.text = "Me and your little friend have also been chatting...";
        case 1192:
            subtitleTxt.text = "Isn't that right";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1216:
            subtitleTxt.text = "GIRLFRIEND?";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1232: subtitleTxt.text = null;
        case 1408:
            subtitleTxt.text = "READY FOR ROUND 2 ?";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1424: subtitleTxt.text = null;
        case 1680:
            subtitleTxt.text = "HMHMHAHA";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 1694: subtitleTxt.text = null;
        case 2180:
            subtitleTxt.text = "Let's end this";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 2196:
            subtitleTxt.text = "BOYFRIEND!";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 2207: subtitleTxt.text = null;
        case 2646:
            subtitleTxt.text = "You are quite persistent.";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 2670:
            subtitleTxt.text = "You may reach your happy ending.";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 2691:
            subtitleTxt.text = "But i cannot say the same for your Girlfriend...";
            subtitleTxt.color = 0xFFFF0000;
            subtitleTxt.borderColor = 0xFF7E0000;
        case 2716: subtitleTxt.kill();
    }
}
//ugh  the fuking tween
function reloadIcons(char){
    iconP1.setIcon(strumLines.members[1].characters[char].icon);
    iconP2.setIcon(strumLines.members[0].characters[char].icon);
    hud.set("coloToTweenForBF", strumLines.members[1].characters[char].iconColor); 
    hud.set("coloToTweenForDAD", strumLines.members[0].characters[char].iconColor); 
}