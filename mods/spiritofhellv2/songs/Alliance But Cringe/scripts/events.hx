import openfl.geom.ColorTransform;
var menu:Bool;
var hud = importScript("data/scripts/hud");
function postCreate() {
    for (strumline in strumLines.members)
    {
        strumline.onHit.add(function(e) {
            var note = e.note;
            if (note.noteType == "Broken Note")
            {
                var maxAngle = strumline.cpu ? 45 : 10;
                camHUD.angle = FlxG.random.float(-maxAngle, maxAngle);
                for (char in e.characters) {
                    char.angle = FlxG.random.float(-360, 360);
                    var transform = new ColorTransform();
                    transform.redMultiplier = FlxG.random.float(-1, 1);
                    transform.greenMultiplier = FlxG.random.float(-1, 1);
                    transform.blueMultiplier = FlxG.random.float(-1, 1);
                    char.colorTransform = transform;
                }
            } else {
                for (char in e.characters) {
                    char.angle = 0;
                    char.colorTransform = null;
                }
            }
        });
    }
    if (Options.gameplayShaders) {
        camGame.addShader(rainbow);
        camHUD.addShader(rainbow);
    }
    rainbow.daHue = 0;
    camGame.scroll.set(700, -75);
}

function onSongStart() {
    inst.onComplete = () -> {FlxG.switchState(new MainMenuState());};
}

function stepHit() {
    if (curStep == 1426)
        window.opacity = 0;
}

//put this in the actual song when its added
function onSongEnd() {
    trace(FlxG.save.data.firstOpen);
    FlxG.save.data.firstOpen == true ? FlxG.switchState(new MainMenuState()): FlxG.switchState(new FreeplayState());
}
function destroy() {
    FlxG.save.data.firstOpen = false;
    FlxG.save.flush();  
    window.opacity = 1;
}
var funny = 3;
var rainbowMove:Bool = false;
function postUpdate(elapsed) {
    if (rainbowMove)
        funny += elapsed;
    else
		funny = FlxMath.lerp(funny, 3, FlxMath.bound(elapsed * 2.4, 0, 1));

    rainbow.daHue = funny;

    camHUD.angle = FlxMath.lerp(camHUD.angle, 0, FlxMath.bound(elapsed * 2.4, 0, 1));
    for (strumline in strumLines.members)
    {
        for (char in strumline.characters)
            char.angle = FlxMath.lerp(char.angle, 0, FlxMath.bound(elapsed * 2.4, 0, 1));
    }
}

var soRetro = new CustomShader("80s");
var rainbow = new CustomShader("rainbow");
function onShader(shader, status) {
    if (shader == "80s")
    {
        if (status == "true" && Options.gameplayShaders)
        {
            camGame.addShader(soRetro);
            camHUD.addShader(soRetro);
        } else
        {
            camGame.removeShader(soRetro);
            camHUD.removeShader(soRetro);
        }
    }
    if (shader == "rainbow")
    {
        if (status == "true")
            rainbowMove = true;
        else
            rainbowMove = false;
    }
}