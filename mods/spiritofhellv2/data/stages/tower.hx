import flixel.addons.display.FlxBackdrop;

public var oldBG:Array = [];
public var newBG:Array = [];

function postCreate() {
    insert(members.indexOf(boyfriend), pixelBg = new FlxBackdrop(Paths.image('stages/freedom tower/p2/background')));
    pixelBg.scrollFactor.set(0.6, 0.6);
    pixelBg.x = 1295;
    pixelBg.alpha = 0.75;
    pixelBg.velocity.y = 2500;
    pixelBg.scale.set(11, 11);
    pixelBg.updateHitbox();
    newBG.push(pixelBg);

    insert(members.indexOf(boyfriend), pixelLight = new FlxBackdrop(Paths.image('stages/freedom tower/p2/thing'), FlxAxes.Y));
    pixelLight.scrollFactor.set(0.8, 0.8);
    pixelLight.x = -450;
    pixelLight.velocity.y = 3000;
    pixelLight.scale.set(9, 9);
    pixelLight.updateHitbox();
    newBG.push(pixelLight);

    insert(members.indexOf(boyfriend), bg = new FlxBackdrop(Paths.image('stages/freedom tower/bg')));
    bg.scrollFactor.set(0.6, 0.6);
    bg.x = -1900;
    bg.velocity.y = 3075;
    bg.scale.set(8, 8);
    bg.updateHitbox();
    oldBG.push(bg);

    insert(members.indexOf(boyfriend), light = new FlxBackdrop(Paths.image('stages/freedom tower/electric'), FlxAxes.Y));
    light.scrollFactor.set(0.8, 0.8);
    light.x = -300;
    light.velocity.y = 2050;
    light.scale.set(8, 8);
    light.updateHitbox();
    oldBG.push(light);
}