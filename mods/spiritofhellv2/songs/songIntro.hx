introLength = 1;
function onCountdown(e) e.cancel();

if (!Assets.exists(Paths.image("titles/" + PlayState.instance.curSong))) return;

var camTitle;
var songTitle;

function create() {
    camTitle = new FlxCamera();
    camTitle.bgColor = FlxColor.TRANSPARENT;
    FlxG.cameras.add(camTitle, false);

    songTitle = new FunkinSprite(0, 0);
    songTitle.frames = Paths.getSparrowAtlas("titles/" + PlayState.instance.curSong);
    songTitle.animation.addByPrefix("bop", "anim", 24, true);
    songTitle.playAnim("bop");
    songTitle.screenCenter(FlxAxes.X);
    songTitle.antialiasing = true;
    songTitle.camera = camTitle;
    add(songTitle);
}

function postCreate() {
    songTitle.y = FlxG.height;
    songTitle.scale.set(0.25, 0.25);
}

function onSongStart() {
    FlxTween.tween(songTitle, {y: 280, "scale.y": 1, "scale.x": 1}, 2, {ease: FlxEase.cubeOut, onComplete: ()->{
        new FlxTimer().start(2, function(){
            FlxTween.tween(songTitle, {y: -songTitle.width, "scale.x": 1.75, "scale.y": 1.75}, 2, {ease: FlxEase.cubeIn, onComplete: ()->{
                remove(songTitle);
                songTitle.destroy();
                FlxG.cameras.remove(camTitle);
            }});
        });
    }});
}