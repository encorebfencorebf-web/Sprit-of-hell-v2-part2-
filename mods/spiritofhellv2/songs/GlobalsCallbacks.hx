import funkin.backend.scripting.GlobalScript;

function onSongEnd() GlobalScript.call("onSongEnd", []);

function update(elapsed) {
    if (FlxG.keys.justPressed.B) endSong();
}

function onGamePause(e) {
    e.cancel();

    persistentUpdate = false;
    persistentDraw = true;
    paused = true;
	openSubState(new ModSubState('Pause'));
}

function onGameOver(e) {
	e.cancel();
	persistentUpdate = false;
	persistentDraw = true;

    paused = true;
    vocals.stop();
	if (FlxG.sound.music != null) FlxG.sound.music.stop();
	for (strumLine in strumLines.members) strumLine.vocals.stop();
	openSubState(new ModSubState('GameOverSubState'));
}