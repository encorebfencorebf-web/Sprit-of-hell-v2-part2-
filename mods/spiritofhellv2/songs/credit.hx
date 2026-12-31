import flixel.text.FlxTextBorderStyle;

// Credit di atas tengah layar, aktif di semua lagu
function postCreate() {
    var camCredit = new FlxCamera();
    camCredit.bgColor = FlxColor.TRANSPARENT;
    FlxG.cameras.add(camCredit, false);

    var credit = new FlxText(0, 2, FlxG.width, "Port Optimized By BF.EXE_OPT", 14);
    credit.alignment = "center";
    credit.borderStyle = FlxTextBorderStyle.OUTLINE;
    credit.borderColor = 0xFF000000;
    credit.borderSize = 1.5;
    credit.scrollFactor.set();
    credit.cameras = [camCredit];
    add(credit);
}
