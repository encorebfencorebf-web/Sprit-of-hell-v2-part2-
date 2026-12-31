import flixel.addons.display.FlxBackdrop;

importScript("data/scripts/hud int");

function postCreate() {
    insert(members.indexOf(boyfriend), smokey = new FlxBackdrop(Paths.image('stages/interstellar/0'), 1, -10, 0));
    smokey.velocity.x = -100;
    smokey.y = -500;
    smokey.scale.set(2.9, 2.9);

    insert(members.indexOf(boyfriend), clouds = new FlxBackdrop(Paths.image('stages/interstellar/1'), 1, -10, 0));
    clouds.velocity.x = -450;

    insert(members.indexOf(boyfriend), shitone = new FlxBackdrop(Paths.image('stages/interstellar/2'), 1, -10, 0));
    shitone.velocity.x = -800;

    insert(members.indexOf(boyfriend), sunstone = new FlxBackdrop(Paths.image('stages/interstellar/3'), 1, -10, 0));
    sunstone.velocity.x = -1500;

    insert(members.indexOf(boyfriend), alexandrite = new FlxBackdrop(Paths.image('stages/interstellar/4'), 1, -10, 0));
    alexandrite.velocity.x = -3000;

    insert(members.indexOf(boyfriend), sugulite = new FlxBackdrop(Paths.image('stages/interstellar/5'), 1, -10, 0));
    sugulite.velocity.x = -5500;

    for (e in [clouds, shitone, sunstone, alexandrite, sugulite]) {
        e.y = -300;
        e.scale.set(2.5, 2.5);
    }

    bfDefaultXandY = [boyfriend.x, boyfriend.y];
    dadDefaultXandY = [dad.x, dad.y];
    FlxG.camera.followLerp = 0;
    camGame.visible = false;
}

function update() {
    if (curBeat < 0) FlxG.camera.snapToTarget();
    stage.stageSprites["ship"].setPosition(boyfriend.x-250, boyfriend.y+400);
}

function stepHit(curStep) {
    switch (curStep) {
        case 4:
            boyfriend.setPosition(boyfriend.x-1500, boyfriend.y+500);
            dad.x += 2000;
            camGame.visible = true;
            FlxTween.tween(boyfriend, {x: bfDefaultXandY[0], y: bfDefaultXandY[1]}, (Conductor.stepCrochet/1000)*32, {ease: FlxEase.cubeOut});
        case 32:
            FlxG.camera.follow(camFollow, false, 0.05);
            FlxTween.tween(dad, {x: dadDefaultXandY[0]}, (Conductor.stepCrochet/1000)*32, {ease: FlxEase.cubeOut});
    }
}