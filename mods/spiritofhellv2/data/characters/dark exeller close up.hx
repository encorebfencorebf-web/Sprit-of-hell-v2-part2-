import flixel.addons.effects.FlxTrail;

var self = this;
var trail:FlxTrail;

function create(){
	FlxTween.tween(this, {y: this.y +330}, 2, {type:FlxTween.PINGPONG, ease: FlxEase.sineInOut});
}

function postCreate() {
	trail = new FlxTrail(self, null, 4, 24, 0.3, 0.069);
}

var toAdd:Bool = true;  // Using this just to make sure
function update(elpased) {
	if(toAdd) {
		toAdd = false;
		PlayState.instance.insert(PlayState.instance.members.indexOf(self), trail);
		disableScript();
	}
}