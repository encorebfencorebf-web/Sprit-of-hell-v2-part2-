function create(){
	FlxTween.tween(this, {y: this.y +330}, 2, {type:FlxTween.PINGPONG, ease: FlxEase.sineInOut});
}