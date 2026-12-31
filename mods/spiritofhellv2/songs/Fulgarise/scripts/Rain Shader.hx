if (!Options.gameplayShaders) {
    disableScript();
    return;
}

var rainShader:CustomShader = new CustomShader("rain");
var localTime:Float = 0;

function create() camGame.addShader(rainShader);

function update(elapsed:Float) {
	localTime += elapsed;
	rainShader.iTime = localTime;
	rainShader.iIntensity = 0.05;
	rainShader.iTimescale = 0.7;
}