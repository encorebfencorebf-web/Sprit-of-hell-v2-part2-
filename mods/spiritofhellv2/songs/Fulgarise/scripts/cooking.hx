import openfl.geom.ColorTransform;
var menu:Bool;
var hud = importScript("data/scripts/hud");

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
}