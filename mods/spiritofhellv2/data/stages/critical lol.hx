import flixel.addons.display.FlxBackdrop;

importScript("data/scripts/hud");

public var oldBG:Array = [];

function postCreate() {
    insert(members.indexOf(stage.stageSprites["bg"]), snowhill = new FlxBackdrop(Paths.image('stages/critical soul/3')));
    snowhill.velocity.x = -2000;
    snowhill.scale.set(10,10);
    snowhill.y = 285;

    insert(members.indexOf(stage.stageSprites["bg"]), snowshit = new FlxBackdrop(Paths.image('stages/critical soul/2')));
    snowshit.velocity.x = -4000;
    snowshit.scale.set(15.5,15.5);
    snowshit.y = 395;

    insert(members.indexOf(stage.stageSprites["bg"]), uhh = new FlxBackdrop(Paths.image('stages/critical soul/1')));
    uhh.velocity.x = -6500;
    uhh.scale.set(10,10);
    uhh.y = -80;

    insert(members.indexOf(boyfriend), smokey = new FlxBackdrop(Paths.image('stages/critical soul/building1'), 1, -10, 0));
    smokey.velocity.x = -2000;
    smokey.y = -500;
    smokey.scale.set(2.9, 2.9);

    insert(members.indexOf(boyfriend), clouds = new FlxBackdrop(Paths.image('stages/critical soul/building2'), 1, -10, 0));
    clouds.velocity.x = -5900;

    insert(members.indexOf(boyfriend), shitone = new FlxBackdrop(Paths.image('stages/critical soul/building3'), 1, -10, 0));
    shitone.velocity.x = -10000;

    for (e in [clouds, shitone]) {
        e.y = -300;
        e.scale.set(2.5, 2.5);
    }

    oldBG = [stage.stageSprites["bg"], stage.stageSprites["sky"], stage.stageSprites["clouds"], smokey, clouds, shitone];
}